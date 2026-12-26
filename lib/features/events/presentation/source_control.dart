/// The top bar's control of the data sources.
library;

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/engine/model/sources.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/features/events/domain/source_menu.dart';
import 'package:quakeneko_pocket/features/events/presentation/bar_control.dart';
import 'package:quakeneko_pocket/features/events/presentation/event_parts.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/shell/fitting_row.dart';
import 'package:quakeneko_pocket/shared/shell/top_bar.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// The sources' group of the top bar. [onManage] opens their settings.
FittingGroup<TopBarGroup> sourceGroup({required VoidCallback onManage}) =>
    FittingGroup(
      id: TopBarGroup.data,
      child: SourceControl(onManage: onManage),
      entries: (context) {
        final l10n = AppLocalizations.of(context);
        final status = context.read<ConfigMirror>().status.value;
        return [
          QnMenuItem.submenu(
            label: _name(status?.source),
            icon: Icons.cloud_outlined,
            detail: status?.phase == LinkPhase.error
                ? l10n.monitorStateError
                : linkPhaseText(l10n, status?.phase ?? LinkPhase.starting),
            children: _entries(context, onManage),
          ),
        ];
      },
    );

String _name(String? source) => source == null || source.isEmpty ? '—' : source;

/// The light, the sources' names and the overall link. It opens a menu that
/// connects and disconnects each enabled source.
class SourceControl extends StatelessWidget {
  /// The control. [onManage] opens the sources' settings.
  const SourceControl({required this.onManage, super.key});

  /// Opens the settings of the sources.
  final VoidCallback onManage;

  @override
  Widget build(BuildContext context) {
    final config = context.read<ConfigMirror>();
    return ListenableBuilder(
      listenable: Listenable.merge([config.status, config.sourceRows]),
      builder: (context, _) {
        final l10n = AppLocalizations.of(context);
        final colors = context.qnColors;
        final status = config.status.value;
        final phase = status?.phase ?? LinkPhase.starting;
        final name = _name(status?.source);
        final state = linkPhaseText(l10n, phase, detail: status?.detail ?? '');
        return QnMenu(
          entries: (context, _) => _entries(context, onManage),
          semanticLabel: name,
          anchor: (context, controller) => BarControl(
            controller: controller,
            light: _light(colors, phase),
            semanticLabel: '$name, $state',
            children: [
              BarText(
                name,
                mono: true,
                maxWidth: 144,
                color: colors.foreground,
              ),
              BarText(
                state,
                color: phase == LinkPhase.error ? colors.danger : null,
              ),
            ],
          ),
        );
      },
    );
  }
}

StatusLight _light(QnColors colors, LinkPhase phase) => switch (phase) {
  LinkPhase.connected => StatusLight(colors.live),
  LinkPhase.error => StatusLight(colors.danger),
  LinkPhase.connecting ||
  LinkPhase.reconnecting => StatusLight(colors.accent, pulse: true),
  LinkPhase.starting || LinkPhase.disconnected => StatusLight(colors.dim),
};

void _run(String name, Future<Object?> Function() command) => unawaited(
  command().then<void>(
    (_) {},
    onError: (Object error) => Log.warning('$name: $error'),
  ),
);

List<QnMenuEntry> _entries(BuildContext context, VoidCallback onManage) {
  final l10n = AppLocalizations.of(context);
  final config = context.read<ConfigMirror>();
  final rows = sourceMenuRows(config.sourceRows.value);
  final status = config.status.value;
  final active = rows.any((row) => row.active);
  final idle = rows.any((row) => row.configured && !row.active);
  final several = rows.length > 1;
  return [
    if (rows.isEmpty)
      QnMenuHeading(
        (status?.detail ?? '').isEmpty ? _name(status?.source) : status!.detail,
      )
    else
      for (final row in rows) QnMenuCustom(_SourceLine(row, config: config)),
    const QnMenuDivider(),
    if (idle)
      QnMenuItem(
        label: several ? l10n.sourcesConnectAll : l10n.actionConnect,
        icon: Icons.link,
        onPressed: () => _run('connect all sources', config.connectAllSources),
      ),
    if (active)
      QnMenuItem(
        label: several ? l10n.sourcesDisconnectAll : l10n.actionDisconnect,
        icon: Icons.link_off,
        onPressed: () =>
            _run('disconnect all sources', config.disconnectAllSources),
      ),
    if (!active && !idle)
      QnMenuItem(
        label: l10n.actionConnect,
        icon: Icons.link,
        onPressed: onManage,
      ),
    QnMenuItem(
      label: l10n.sourcesManage,
      icon: Icons.settings_outlined,
      onPressed: onManage,
    ),
  ];
}

/// A source in the menu: its light, name, protocol and link, and its own
/// button.
class _SourceLine extends StatelessWidget {
  const _SourceLine(this.row, {required this.config});

  final SourceMenuRow row;
  final ConfigMirror config;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.qnColors;
    final text = context.qnText;
    final failed = row.phase == LinkPhase.error;
    final detail = row.detail;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      child: Row(
        spacing: 8,
        children: [
          _light(colors, row.phase),
          Expanded(
            child: MergeSemantics(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    row.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: text.sm.copyWith(
                      fontWeight: FontWeight.w500,
                      color: row.active ? null : colors.mutedForeground,
                    ),
                  ),
                  Text(
                    '${row.protocol.label} · ${sourceRowStatus(l10n, row)}',
                    style: text.microMuted.copyWith(
                      color: failed ? colors.danger : null,
                    ),
                  ),
                  if (detail.isNotEmpty)
                    Text(
                      detail,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: text.monoMicroMuted.copyWith(
                        color: failed ? colors.danger : null,
                      ),
                    ),
                ],
              ),
            ),
          ),
          QnButton(
            label: row.active ? l10n.sourcesDisconnectOne : l10n.actionConnect,
            semanticLabel:
                '${row.active ? l10n.sourcesDisconnectOne : l10n.actionConnect}'
                ' ${row.name}',
            onPressed: () => row.active
                ? _run(
                    'disconnect ${row.id}',
                    () => config.disconnectSource(row.id),
                  )
                : _run('connect ${row.id}', () => config.connectSource(row.id)),
          ),
        ],
      ),
    );
  }
}
