/// Everything the engine knows about one channel, as a dialog.
library;

import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/engine/engine_commands.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/model/channel_details.dart';
import 'package:quakeneko_pocket/core/engine/model/nslc.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/engine/session/engine_session.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/channel/domain/channel_report.dart';
import 'package:quakeneko_pocket/features/channel/presentation/channel_report_view.dart';
import 'package:quakeneko_pocket/features/channel/presentation/channel_text.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// The details of channel [nslc]: its status, where its samples come from, the
/// quality check, its response and its part in the event.
///
/// A snapshot of the moment it was asked for, over [t0]–[t1] when they are
/// given; the refresh button asks again. Reads the `windowProviders`.
class ChannelDetailsDialog extends StatefulWidget {
  /// The details of [nslc] over the range its row showed.
  const ChannelDetailsDialog({
    required this.nslc,
    required this.onClose,
    this.t0,
    this.t1,
    super.key,
  });

  /// `NET.STA.LOC.CHA`.
  final String nslc;

  /// The start of the range, epoch seconds.
  final double? t0;

  /// The end of the range, epoch seconds.
  final double? t1;

  /// Closes it.
  final VoidCallback onClose;

  @override
  State<ChannelDetailsDialog> createState() => _ChannelDetailsDialogState();
}

class _ChannelDetailsDialogState extends State<ChannelDetailsDialog> {
  late final WindowScope _scope = context.read<WindowScope>();
  late final EngineSession _session = context.read<EngineSession>();
  late final ConfigMirror _config = context.read<ConfigMirror>();

  ChannelDetailsReport? _report;
  String? _error;
  bool _loading = true;

  /// Which request is the last one: an answer to another is of no use.
  int _asked = 0;

  bool _copied = false;
  Timer? _copiedTimer;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  @override
  void didUpdateWidget(ChannelDetailsDialog oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.nslc != widget.nslc) _report = null;
    if (oldWidget.nslc != widget.nslc ||
        oldWidget.t0 != widget.t0 ||
        oldWidget.t1 != widget.t1) {
      _loading = true;
      _error = null;
      unawaited(_load());
    }
  }

  @override
  void dispose() {
    _copiedTimer?.cancel();
    super.dispose();
  }

  void _refresh() {
    setState(() {
      _loading = true;
      _error = null;
    });
    unawaited(_load());
  }

  Future<void> _load() async {
    final asked = ++_asked;
    ChannelDetailsReport? report;
    String? error;
    try {
      report = ChannelDetailsReport.fromJson(
        await _scope.window.inspectChannel(
          widget.nslc,
          t0: widget.t0,
          t1: widget.t1,
        ),
      );
    } on Object catch (failure, stack) {
      Log.handle(failure, stack, 'inspect_channel');
      error = failure is EngineCommandException ? failure.message : '$failure';
    }
    if (!mounted || asked != _asked) return;
    setState(() {
      _report = report ?? _report;
      _error = error;
      _loading = false;
    });
  }

  Future<void> _copy(String text) async {
    try {
      await Clipboard.setData(ClipboardData(text: text));
    } on PlatformException catch (error, stack) {
      Log.handle(error, stack, 'copy channel details');
      return;
    }
    if (!mounted) return;
    _copiedTimer?.cancel();
    _copiedTimer = Timer(const Duration(milliseconds: 1800), () {
      if (mounted) setState(() => _copied = false);
    });
    setState(() => _copied = true);
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge([
      _config.general,
      _session.stations,
      _session.liveChannels,
    ]),
    builder: (context, _) => _build(context, AppLocalizations.of(context)),
  );

  Widget _build(BuildContext context, AppLocalizations l10n) {
    final offset = _config.general.value.timezone.offsetSeconds;
    final error = _error;
    final report = _report;
    final key = stationKey(widget.nslc);
    final status = report == null
        ? null
        : reportStatus(
            report,
            station: _session.stations.value
                .where((s) => netStaKey(s.net, s.sta) == key)
                .firstOrNull,
            liveChannels: _session.liveChannels.value,
            liveWindow: _scope.mode == WindowMode.live,
          );
    final name = report == null ? null : stationName(report);
    final wide = MediaQuery.sizeOf(context).width >= 480;
    return QnModalFrame(
      title: name == null ? widget.nslc : '${widget.nslc}  $name',
      subtitle: '${l10n.cdTitle} · ${zoneLabel(offset)}',
      size: QnModalSize.md,
      fillHeight: true,
      scrollable: error == null && report != null,
      padding: const EdgeInsets.all(8),
      onClose: widget.onClose,
      headerActions: [
        if (report != null && status != null)
          _copyButton(
            l10n,
            wide,
            () => reportText(l10n, report, status, offset),
          ),
        QnButton.icon(
          icon: Icons.refresh,
          tooltip: l10n.cdRefresh,
          busy: _loading,
          reason: _loading ? l10n.cdLoading : null,
          onPressed: _loading ? null : _refresh,
        ),
      ],
      child: error != null
          ? QnEmptyState(
              message: error,
              level: StatusLevel.danger,
              actionLabel: l10n.cdRefresh,
              onAction: _refresh,
            )
          : report == null || status == null
          ? QnEmptyState(message: l10n.cdLoading, busy: true)
          : ChannelReportView(
              report: report,
              status: status,
              offsetSeconds: offset,
            ),
    );
  }

  Widget _copyButton(AppLocalizations l10n, bool wide, String Function() text) {
    final icon = _copied ? Icons.check : Icons.copy;
    final label = _copied ? l10n.inspectorCopied : l10n.cdCopyAll;
    void copy() => unawaited(_copy(text()));
    return wide
        ? QnButton(
            icon: icon,
            label: label,
            variant: QnButtonVariant.ghost,
            onPressed: copy,
          )
        : QnButton.icon(icon: icon, tooltip: label, onPressed: copy);
  }
}
