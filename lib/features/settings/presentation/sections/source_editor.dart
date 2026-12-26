/// The editor of one source.
library;

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/secret_text.dart';
import 'package:quakeneko_pocket/core/engine/engine_commands.dart';
import 'package:quakeneko_pocket/core/engine/model/sources.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/settings/domain/engine_text.dart';
import 'package:quakeneko_pocket/features/settings/domain/source_draft.dart';
import 'package:quakeneko_pocket/features/settings/presentation/widgets/secret_field.dart';
import 'package:quakeneko_pocket/features/settings/presentation/widgets/setting_parts.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// What the editor is waiting for.
enum _Busy { testing, saving, refreshing }

/// Edits a copy of [source]; the engine gets it when it is saved, after a
/// connection test where one is needed.
class SourceEditor extends StatefulWidget {
  /// An editor of [source].
  const SourceEditor({
    required this.source,
    required this.isNew,
    required this.onClose,
    super.key,
  });

  /// What it starts from.
  final DataSourceConfig source;

  /// Whether the engine does not have it yet.
  final bool isNew;

  /// Called when it is saved or given up.
  final VoidCallback onClose;

  @override
  State<SourceEditor> createState() => _SourceEditorState();
}

class _SourceEditorState extends State<SourceEditor> {
  late DataSourceConfig _draft = widget.source;
  late final TextEditingController _name = TextEditingController(
    // One that was saved without a name is called by its whole address.
    text: maskSecrets(_draft.name),
  );
  late final TextEditingController _endpoint = TextEditingController(
    text: _draft.endpoint,
  );
  late final TextEditingController _fdsn = TextEditingController(
    text: _draft.fdsn,
  );
  late final TextEditingController _filter = TextEditingController(
    text: _draft.filter,
  );
  late final TextEditingController _poll = TextEditingController(
    text: '${_draft.pollSecs}',
  );
  late final String? _originalKey = widget.isNew
      ? null
      : probeKey(widget.source);

  /// What the last test or save gave, and the [probeKey] it was about.
  ({bool ok, String detail})? _result;
  String? _verifiedKey;
  _Busy? _busy;

  ConfigMirror get _config => context.read<ConfigMirror>();

  @override
  void dispose() {
    for (final field in [_name, _endpoint, _fdsn, _filter, _poll]) {
      field.dispose();
    }
    super.dispose();
  }

  /// The draft with what the fields hold.
  DataSourceConfig get _typed => _draft.copyWith(
    name: _name.text,
    endpoint: _endpoint.text,
    fdsn: _fdsn.text,
    filter: _filter.text,
    pollSecs: int.tryParse(_poll.text.trim()) ?? 10,
  );

  /// [tested] keeps the last test: the change is about nothing it checked.
  void _edit(
    DataSourceConfig Function(DataSourceConfig draft) change, {
    bool tested = false,
  }) {
    final next = change(_typed);
    if (next.endpoint != _endpoint.text) _endpoint.text = next.endpoint;
    setState(() {
      _draft = next;
      if (!tested) _result = null;
    });
  }

  Future<bool> _probe(DataSourceConfig source) async {
    setState(() => _result = null);
    final engine = context.read<WindowScope>().window;
    ({bool ok, String detail}) result;
    try {
      final reply = SourceTestResult.fromJson(
        await engine.testSource(source.toJson()),
      );
      result = (ok: reply.ok, detail: maskSecrets(reply.detail));
    } on Object catch (error) {
      result = (ok: false, detail: engineText(error));
    }
    if (!mounted) return false;
    setState(() {
      _result = result;
      _verifiedKey = result.ok ? probeKey(source) : null;
    });
    return result.ok;
  }

  Future<void> _while(_Busy what, Future<void> Function() work) async {
    if (_busy != null) return;
    setState(() => _busy = what);
    try {
      await work();
    } finally {
      if (mounted) setState(() => _busy = null);
    }
  }

  Future<void> _test() => _while(_Busy.testing, () async {
    final source = savedSource(_typed, const []);
    if (source != null) await _probe(source);
  });

  Future<void> _save() => _while(_Busy.saving, () async {
    final source = savedSource(_typed, _config.view.sources);
    if (source == null) return;
    final verified = (_result?.ok ?? false) && _verifiedKey == probeKey(source);
    if (needsProbe(source, isNew: widget.isNew, originalKey: _originalKey) &&
        !verified &&
        !await _probe(source)) {
      return;
    }
    if (!mounted) return;
    try {
      await _config.upsertSource(source);
      if (mounted) widget.onClose();
    } on Object catch (error) {
      if (!mounted) return;
      setState(() => _result = (ok: false, detail: engineText(error)));
    }
  });

  Future<void> _refresh() => _while(_Busy.refreshing, () async {
    final l10n = AppLocalizations.of(context);
    setState(() => _result = null);
    ({bool ok, String detail}) result;
    try {
      await _config.refreshSourceFdsn(widget.source.id);
      result = (ok: true, detail: l10n.sourcesRefreshFdsnDone);
    } on Object catch (error) {
      result = (ok: false, detail: engineText(error));
    }
    if (mounted) setState(() => _result = result);
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final draft = _typed;
    final isFdsn = draft.protocol == SourceProtocol.fdsn;
    final valid = _endpoint.text.trim().isNotEmpty;
    final known = context.select<ConfigMirror, bool>(
      (config) => config.sourceRows.value.any(
        (row) => row.id == draft.id && row.status != null,
      ),
    );
    final canRefresh =
        !widget.isNew &&
        known &&
        (isFdsn || (draft.fdsn.trim().isNotEmpty && draft.useFdsn));
    final address = isFdsn
        ? l10n.sourcesEndpointFdsn
        : l10n.sourcesEndpointHost;
    // Why a button waits: for the one that runs, or for an address.
    final waits = _busy != null ? l10n.sourcesTesting : address;
    VoidCallback? when(bool ready, Future<void> Function() work) =>
        ready && _busy == null ? () => unawaited(work()) : null;

    final name = QnTextField(
      controller: _name,
      label: l10n.sourcesName,
      placeholder: l10n.sourcesNamePlaceholder,
    );
    final protocol = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 4,
      children: [
        ExcludeSemantics(
          child: Text(l10n.sourcesProtocol, style: context.qnText.microMuted),
        ),
        QnMenuButton(
          fill: true,
          label: _protocolName(l10n, draft.protocol),
          semanticLabel:
              '${l10n.sourcesProtocol}: ${_protocolName(l10n, draft.protocol)}',
          entries: (context) => [
            for (final protocol in SourceProtocol.values)
              QnMenuItem(
                label: _protocolName(l10n, protocol),
                checked: protocol == draft.protocol,
                onPressed: () =>
                    _edit((draft) => withProtocol(draft, protocol)),
              ),
          ],
        ),
      ],
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 10,
      children: [
        SettingLabel(
          widget.isNew ? l10n.sourcesAddTitle : l10n.sourcesEditTitle,
          actions: [
            QnButton(
              label: l10n.confirmCancel,
              variant: QnButtonVariant.ghost,
              reason: l10n.sourcesTesting,
              onPressed: _busy == null ? widget.onClose : null,
            ),
          ],
        ),
        LayoutBuilder(
          builder: (context, constraints) => constraints.maxWidth < 420
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  spacing: 10,
                  children: [name, protocol],
                )
              : Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 8,
                  children: [
                    Expanded(child: name),
                    Expanded(child: protocol),
                  ],
                ),
        ),
        SecretField(
          controller: _endpoint,
          label: address,
          placeholder: switch (draft.protocol) {
            SourceProtocol.fdsn => _exampleFdsn,
            SourceProtocol.seedlink => 'rtserve.earthscope.org:18000',
            _ => defaultEndpoint(draft.protocol),
          },
          onChanged: (_) => _edit((draft) => draft),
        ),
        if (!isFdsn)
          SecretField(
            controller: _fdsn,
            label: l10n.sourcesPairedFdsn,
            placeholder: _exampleFdsn,
            onChanged: (_) => _edit((draft) => draft),
          ),
        if (draft.hasDualTransports) ...[
          TransportToggles(
            source: draft,
            onChanged: (next) => _edit((_) => next),
          ),
          SettingHint(l10n.sourcesTransportHint),
        ],
        Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 4,
          children: [
            QnTextField(
              controller: _filter,
              label: l10n.sourcesFilter,
              placeholder: 'TW.*.*.BH?, IU.TATO.00.BH?',
              mono: true,
              onChanged: (_) => _edit((draft) => draft),
            ),
            SettingHint(l10n.sourcesFilterHint),
          ],
        ),
        if (draft.protocol != SourceProtocol.seedlink)
          QnTextField(
            controller: _poll,
            label: l10n.sourcesPollSecs,
            keyboardType: TextInputType.number,
            mono: true,
            onBlur: () => _poll.text = '${draft.pollSecs.clamp(3, 300)}',
          ),
        SettingCheck(
          label: l10n.sourcesEnabled,
          hint: l10n.sourcesEnabledHint,
          value: draft.enabled,
          onChanged: (enabled) =>
              _edit((draft) => draft.copyWith(enabled: enabled), tested: true),
        ),
        SettingCheck(
          label: l10n.sourcesAutoConnect,
          hint: l10n.sourcesAutoConnectHint,
          value: draft.autoConnect,
          onChanged: (auto) =>
              _edit((draft) => draft.copyWith(autoConnect: auto), tested: true),
        ),
        if (_result case (:final ok, :final detail))
          QnFieldNote(
            message: detail,
            level: ok ? StatusLevel.ok : StatusLevel.danger,
          ),
        const QnSeparator(),
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          spacing: 6,
          runSpacing: 4,
          children: [
            Wrap(
              spacing: 6,
              children: [
                QnButton(
                  label: _busy == _Busy.testing
                      ? l10n.sourcesTesting
                      : l10n.sourcesTest,
                  icon: Icons.power_outlined,
                  busy: _busy == _Busy.testing,
                  reason: waits,
                  onPressed: when(valid, _test),
                ),
                if (canRefresh)
                  QnButton(
                    label: _busy == _Busy.refreshing
                        ? l10n.sourcesRefreshingFdsn
                        : l10n.sourcesRefreshFdsn,
                    icon: Icons.refresh,
                    busy: _busy == _Busy.refreshing,
                    reason: waits,
                    onPressed: when(true, _refresh),
                  ),
              ],
            ),
            QnButton(
              label: _busy == _Busy.saving
                  ? l10n.sourcesTesting
                  : l10n.sourcesSaveItem,
              variant: QnButtonVariant.primary,
              busy: _busy == _Busy.saving,
              reason: waits,
              onPressed: when(valid, _save),
            ),
          ],
        ),
      ],
    );
  }
}

const String _exampleFdsn = 'https://service.earthscope.org';

String _protocolName(AppLocalizations l10n, SourceProtocol protocol) =>
    switch (protocol) {
      SourceProtocol.seedlink => l10n.sourcesProtoSeedlink,
      SourceProtocol.fdsn => l10n.sourcesProtoFdsn,
      SourceProtocol.winston => l10n.sourcesProtoWinston,
      SourceProtocol.earthworm => l10n.sourcesProtoEarthworm,
    };

/// The two transports of a SeedLink source with a paired FDSN service. One of
/// them stays on.
class TransportToggles extends StatelessWidget {
  /// The switches of [source].
  const TransportToggles({
    required this.source,
    required this.onChanged,
    this.others = const [],
    super.key,
  });

  /// The source as it is.
  final DataSourceConfig source;

  /// Called with the changed source.
  final ValueChanged<DataSourceConfig> onChanged;

  /// Switches after them, in the same row.
  final List<Widget> others;

  @override
  Widget build(BuildContext context) {
    final hint = AppLocalizations.of(context).sourcesTransportHint;
    return Wrap(
      spacing: 6,
      children: [
        for (final (protocol, on) in [
          (SourceProtocol.seedlink, source.useSeedlink),
          (SourceProtocol.fdsn, source.useFdsn),
        ])
          SettingToggle(
            label: protocol.label,
            value: on,
            tooltip: hint,
            onChanged: (_) => onChanged(
              source.toggleTransport(
                seedlink: protocol == SourceProtocol.seedlink,
              ),
            ),
          ),
        ...others,
      ],
    );
  }
}
