/// Settings › Data sources.
library;

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/secret_text.dart';
import 'package:quakeneko_pocket/core/engine/model/sources.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/engine/session/config_state.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/features/settings/domain/engine_text.dart';
import 'package:quakeneko_pocket/features/settings/domain/source_draft.dart';
import 'package:quakeneko_pocket/features/settings/presentation/sections/source_editor.dart';
import 'package:quakeneko_pocket/features/settings/presentation/widgets/setting_parts.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// The sources in the order the engine asks them, and an editor over the list.
/// Only the editor's draft and a drop on its way are local.
class SourcesSection extends StatefulWidget {
  /// The section. While its editor is open, [back] closes that.
  const SourcesSection({required this.back, super.key});

  /// The page's way back.
  final SectionBack back;

  @override
  State<SourcesSection> createState() => _SourcesSectionState();
}

class _SourcesSectionState extends State<SourcesSection> {
  DataSourceConfig? _editing;
  bool _isNew = false;
  List<String>? _dropped;
  bool _applying = false;
  String? _error;

  ConfigMirror get _config => context.read<ConfigMirror>();

  void _open(DataSourceConfig source, {required bool isNew}) {
    setState(() {
      _editing = source;
      _isNew = isNew;
      _error = null;
    });
    widget.back.value = _close;
  }

  void _close() {
    setState(() => _editing = null);
    widget.back.value = null;
  }

  Future<void> _run(String what, Future<Object?> command) async {
    setState(() => _error = null);
    try {
      await command;
    } on Object catch (error) {
      final text = engineText(error);
      Log.warning('$what: $text');
      if (mounted) setState(() => _error = text);
    }
  }

  void _save(DataSourceConfig source) =>
      unawaited(_run('source_upsert', _config.upsertSource(source)));

  Future<void> _apply() async {
    setState(() => _applying = true);
    await _run('sources_apply', _config.applySources());
    if (mounted) setState(() => _applying = false);
  }

  Future<void> _drop(List<DataSourceConfig> shown, int from, int to) async {
    final order = [for (final source in shown) source.id];
    final id = order.removeAt(from);
    order.insert(to, id);
    final move = dropMove(_config.view.sources, order, id);
    if (move == null) return;
    // Until the engine has answered, the row stays where it was dropped.
    setState(() => _dropped = order);
    await _run('source_move', _config.moveSource(move.id, before: move.before));
    if (mounted) setState(() => _dropped = null);
  }

  @override
  Widget build(BuildContext context) {
    if (_editing case final source?) {
      return SourceEditor(source: source, isNew: _isNew, onClose: _close);
    }
    final l10n = AppLocalizations.of(context);
    final rows = context.select<ConfigMirror, List<SourceRow>>(
      (config) => config.sourceRows.value,
    );
    final needsApply = context.select<ConfigMirror, bool>(
      (config) => config.needsApply.value,
    );
    final builtin = context.select<ConfigMirror, List<String>>(
      (config) => config.view.builtinIds,
    );
    final sources = [for (final row in rows) ?row.config];
    final statuses = {for (final row in rows) row.id: row.status};
    final enabled = enabledInOrder(sources, _dropped);
    final disabled = [
      for (final source in sources)
        if (!source.enabled) source,
    ];

    Widget row(DataSourceConfig source, {int? rank}) => _SourceRow(
      key: ValueKey(source.id),
      source: source,
      status: statuses[source.id],
      builtin: builtin.contains(source.id),
      rank: rank,
      onSave: _save,
      onEdit: () => _open(source, isNew: false),
      onDelete: () =>
          unawaited(_run('source_remove', _config.removeSource(source.id))),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 10,
      children: [
        Row(
          spacing: 8,
          children: [
            Expanded(child: SettingHint(l10n.sourcesIntro)),
            QnButton(
              label: l10n.sourcesAdd,
              icon: Icons.add,
              onPressed: () => _open(emptyDraft(), isNew: true),
            ),
          ],
        ),
        if (_error case final error?)
          QnFieldNote(message: l10n.eventError(text: error)),
        _Heading(
          title: l10n.sourcesSectionEnabled,
          hint: enabled.length > 1 ? l10n.sourcesDragPriorityHint : null,
          count: enabled.length,
        ),
        if (enabled.isEmpty)
          QnEmptyState(message: l10n.sourcesNoneEnabled)
        else
          ReorderableListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            buildDefaultDragHandles: false,
            proxyDecorator: (child, _, _) => Material(
              color: context.qnColors.raised,
              borderRadius: QnRadius.all,
              child: child,
            ),
            itemCount: enabled.length,
            itemBuilder: (context, index) =>
                row(enabled[index], rank: enabled.length > 1 ? index : null),
            onReorderItem: (from, to) => unawaited(_drop(enabled, from, to)),
          ),
        if (disabled.isNotEmpty) ...[
          _Heading(title: l10n.sourcesSectionDisabled, count: disabled.length),
          for (final source in disabled) row(source),
        ],
        SettingLabel(l10n.sourcesPresets),
        Wrap(
          spacing: 4,
          children: [
            for (final preset in sourcePresets)
              QnButton(
                label: preset.name,
                icon: Icons.add,
                onPressed: () => _save(presetSource(preset)),
              ),
          ],
        ),
        const QnDivider(),
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 8,
          children: [
            SettingHint(
              l10n.sourcesEnabledCount(
                n: '${sources.length - disabled.length}',
              ),
            ),
            QnButton(
              label: l10n.sourcesApply,
              icon: Icons.refresh,
              variant: needsApply
                  ? QnButtonVariant.primary
                  : QnButtonVariant.outline,
              busy: _applying,
              reason: l10n.sourceConnecting,
              onPressed: _applying ? null : () => unawaited(_apply()),
            ),
          ],
        ),
      ],
    );
  }
}

class _Heading extends StatelessWidget {
  const _Heading({required this.title, required this.count, this.hint});

  final String title;
  final String? hint;
  final int count;

  @override
  Widget build(BuildContext context) => Row(
    spacing: 8,
    children: [
      Expanded(
        child: Wrap(
          spacing: 6,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            SettingLabel(title),
            if (hint case final hint?) SettingHint(hint),
          ],
        ),
      ),
      QnCount('$count'),
    ],
  );
}

/// One source, with what can be done to it.
class _SourceRow extends StatelessWidget {
  const _SourceRow({
    required this.source,
    required this.status,
    required this.builtin,
    required this.rank,
    required this.onSave,
    required this.onEdit,
    required this.onDelete,
    super.key,
  });

  final DataSourceConfig source;
  final SourceStatusView? status;
  final bool builtin;

  /// Its place among the enabled ones; null when there is no order to change.
  final int? rank;
  final ValueChanged<DataSourceConfig> onSave;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.qnColors;
    final text = context.qnText;
    final status = this.status;
    final on = source.enabled;
    final address = maskSecrets(
      source.useSeedlink || source.protocol != SourceProtocol.seedlink || !on
          ? source.endpoint
          : source.fdsn,
    );
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      decoration: BoxDecoration(
        color: on ? colors.raised.withValues(alpha: 0.45) : null,
        borderRadius: QnRadius.all,
        border: Border.all(color: colors.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 4,
        children: [
          if (rank case final rank?)
            ReorderableDragStartListener(
              index: rank,
              child: MouseRegion(
                cursor: SystemMouseCursors.grab,
                child: Semantics(
                  label: l10n.sourcesDragHandle,
                  child: SizedBox(
                    width: QnDensity.minTouch,
                    height: QnDensity.minTouch,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.drag_indicator,
                          size: context.qnDensity.icon,
                          color: colors.mutedForeground,
                        ),
                        Text('${rank + 1}', style: text.monoMicroMuted),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          QnButton.icon(
            icon: on ? Icons.remove : Icons.add,
            variant: QnButtonVariant.outline,
            tooltip: on ? l10n.sourcesDisable : l10n.sourcesEnable,
            onPressed: () => onSave(source.copyWith(enabled: !on)),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 3,
              children: [
                Wrap(
                  spacing: 6,
                  runSpacing: 2,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    if (on)
                      QnDot(
                        color: _phaseColor(status?.phase, colors),
                        semanticLabel: _phaseText(status, l10n),
                      ),
                    Text(
                      maskSecrets(source.name),
                      style: text.ui.copyWith(
                        color: on ? null : colors.mutedForeground,
                      ),
                    ),
                    if (!on || !source.hasDualTransports)
                      QnChip(label: source.protocol.label, mono: true),
                    if (builtin) QnChip(label: l10n.sourcesBuiltin),
                    if (status != null && status.channels > 0)
                      Text(
                        _subscribed(subscribedOf(status), l10n),
                        style: text.monoMicroMuted,
                      ),
                  ],
                ),
                Text(
                  source.filter.isEmpty
                      ? address
                      : '$address · ${source.filter}',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: text.monoMicroMuted,
                ),
                if (on && status?.phase == LinkPhase.error)
                  if (status!.detail case final detail when detail.isNotEmpty)
                    Text(
                      maskSecrets(detail),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: text.micro.copyWith(color: colors.danger),
                    ),
                if (on) _switches(l10n),
              ],
            ),
          ),
          QnButton.icon(
            icon: Icons.edit_outlined,
            tooltip: l10n.sourcesEditTitle,
            onPressed: onEdit,
          ),
          if (!builtin)
            QnButton.icon(
              icon: Icons.delete_outline,
              tooltip: l10n.sourcesDelete,
              onPressed: onDelete,
            ),
        ],
      ),
    );
  }

  Widget _switches(AppLocalizations l10n) {
    final auto = SettingToggle(
      label: l10n.sourcesAutoConnect,
      value: source.autoConnect,
      tooltip: l10n.sourcesAutoConnectHint,
      onChanged: (auto) => onSave(source.copyWith(autoConnect: auto)),
    );
    if (!source.hasDualTransports) return auto;
    return TransportToggles(source: source, onChanged: onSave, others: [auto]);
  }
}

Color _phaseColor(LinkPhase? phase, QnColors colors) => switch (phase) {
  LinkPhase.connected => colors.live,
  LinkPhase.connecting || LinkPhase.reconnecting => colors.accent,
  LinkPhase.error => colors.danger,
  LinkPhase.starting || LinkPhase.disconnected || null => colors.dim,
};

String _phaseText(SourceStatusView? status, AppLocalizations l10n) =>
    switch (status?.phase) {
      LinkPhase.connected => l10n.sourceConnected,
      LinkPhase.starting || LinkPhase.connecting => l10n.sourceConnecting,
      LinkPhase.reconnecting => l10n.sourceReconnecting,
      LinkPhase.error => l10n.sourceError(detail: maskSecrets(status!.detail)),
      LinkPhase.disconnected || null => l10n.sourceDisconnected,
    };

String _subscribed(
  ({int stations, int channels, int? total}) counts,
  AppLocalizations l10n,
) {
  final (:stations, :channels, :total) = counts;
  if (stations == 0) return l10n.sourcesChannelCount(n: '$channels');
  return total == null
      ? l10n.sourcesSubscribedSummary(
          stations: '$stations',
          channels: '$channels',
        )
      : l10n.sourcesSubscribedOfTotal(
          stations: '$stations',
          total: '$total',
          channels: '$channels',
        );
}
