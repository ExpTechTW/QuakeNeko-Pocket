/// The status bar of both windows.
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/display/job.dart';
import 'package:quakeneko_pocket/core/display/row_format.dart';
import 'package:quakeneko_pocket/core/engine/frame/frame_store.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/history.dart';
import 'package:quakeneko_pocket/core/engine/model/notice.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/engine/session/engine_session.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/events/domain/status_readout.dart';
import 'package:quakeneko_pocket/features/events/domain/status_summary.dart';
import 'package:quakeneko_pocket/features/events/presentation/event_parts.dart';
import 'package:quakeneko_pocket/features/events/presentation/window_top_bar.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/event/magnitude_warning.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// The crosshair's values, the open event, the problems, the link and the
/// clocks.
///
/// A phone has no room for all of them at once. The crosshair's values take the
/// place of the event while a finger is down, and a narrow bar leaves out the
/// packets, the delay and the second clock; a tap on the clocks shows
/// everything.
class StatusBar extends StatelessWidget {
  /// The bar of the window above it. [detail] is what the plot reads under the
  /// finger where the crosshair has no value of a trace: `Hz dB` of a
  /// spectrogram, `x y` of a spectrum.
  const StatusBar({required this.onOpenLog, this.detail, super.key});

  /// Shows the log. The bar has marked its problems as read by then.
  final VoidCallback onOpenLog;

  /// See [StatusBar.new].
  final ValueListenable<String?>? detail;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final live = context.read<WindowScope>().mode == WindowMode.live;
      final figure = _figureWidth(context);
      // The room in figures and not in pixels: the user's text size changes how
      // much fits as much as the screen does.
      final room = constraints.maxWidth / figure;
      return DefaultTextStyle.merge(
        style: context.qnText.monoMicroMuted,
        maxLines: 1,
        softWrap: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            spacing: 10,
            children: [
              Expanded(
                child: _Readouts(detail: detail, both: room >= 150),
              ),
              _Problems(onOpenLog: onOpenLog),
              _Status(
                live: live,
                figures: room >= (live ? 100 : 86),
                loadedWidth: 34 * figure,
                clocks: room >= (live ? 72 : 112) ? 2 : 1,
              ),
            ],
          ),
        ),
      );
    },
  );

  static double _figureWidth(BuildContext context) {
    final painter = TextPainter(
      text: TextSpan(text: '0', style: context.qnText.monoMicroMuted),
      textDirection: TextDirection.ltr,
      textScaler: MediaQuery.textScalerOf(context),
    )..layout();
    final width = painter.width;
    painter.dispose();
    return width;
  }
}

/// The crosshair's values and the open event: side by side where there is room
/// for [both], else one of them.
class _Readouts extends StatelessWidget {
  const _Readouts({required this.detail, required this.both});

  final ValueListenable<String?>? detail;
  final bool both;

  @override
  Widget build(BuildContext context) {
    final cursor = context.select(
      (WorkspaceController page) => page.state.cursor,
    );
    if (cursor == null) return const _EventSummary();
    final readout = CursorReadout(cursor, detail: detail);
    if (!both) return readout;
    return Row(
      spacing: 12,
      children: [
        Flexible(child: readout),
        const Expanded(child: _EventSummary()),
      ],
    );
  }
}

/// The time under the crosshair, its row and value, and the S−P time of the
/// row's station.
class CursorReadout extends StatelessWidget {
  /// The values at [cursor].
  const CursorReadout(this.cursor, {this.detail, super.key});

  /// Where the crosshair is.
  final Cursor cursor;

  /// See [StatusBar.new].
  final ValueListenable<String?>? detail;

  @override
  Widget build(BuildContext context) {
    final session = context.read<EngineSession>();
    final frames = context.read<FrameStore>();
    return ListenableBuilder(
      listenable: Listenable.merge([
        detail,
        frames.wave,
        session.event,
        context.read<ConfigMirror>().general,
      ]),
      builder: (context, _) {
        final l10n = AppLocalizations.of(context);
        final strong = TextStyle(color: context.qnColors.foreground);
        final nslc = cursor.nslc;
        final value = _value(frames);
        final sp = sMinusP(session.event.value?.picks ?? const [], nslc);
        return Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text: clockMs(cursor.t, zoneOffsetOf(context)),
                style: strong,
              ),
              if (nslc != null) TextSpan(text: '  ${rowLabel(nslc)}'),
              if (detail?.value case final detail?)
                TextSpan(text: '  $detail')
              else if (value != null)
                TextSpan(text: '  ${formatValue(value)} ${l10n.statusCounts}'),
              if (sp != null)
                TextSpan(
                  text:
                      '  ${l10n.statusSMinusP(s: sp.seconds.toStringAsFixed(1), km: sp.km.toStringAsFixed(0))}',
                  style: strong,
                ),
            ],
          ),
          overflow: TextOverflow.ellipsis,
        );
      },
    );
  }

  double? _value(FrameStore frames) {
    final frame = frames.wave.value.frame;
    if (frame == null || cursor.nslc == null) return null;
    for (final row in frame.rows) {
      if (row.label == cursor.nslc) return sampleValue(frame, row, cursor.t);
    }
    return null;
  }
}

class _EventSummary extends StatelessWidget {
  const _EventSummary();

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: context.read<EngineSession>().event,
    builder: (context, event, _) {
      final summary = statusSummary(AppLocalizations.of(context), event);
      final magnitude = summary.magnitude;
      if (magnitude == null || summary.warnings.isEmpty) {
        return Text(summary.text, overflow: TextOverflow.ellipsis);
      }
      return Row(
        spacing: 4,
        children: [
          Flexible(child: Text(magnitude, overflow: TextOverflow.ellipsis)),
          MagnitudeWarning(summary.warnings, inControl: true),
          if (summary.rest.isNotEmpty)
            Flexible(
              child: Text('· ${summary.rest}', overflow: TextOverflow.ellipsis),
            ),
        ],
      );
    },
  );
}

/// Every problem of this window so far, read or not.
class _Problems extends StatelessWidget {
  const _Problems({required this.onOpenLog});

  final VoidCallback onOpenLog;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: context.read<EngineSession>().problems,
    builder: (context, problems, _) {
      if (problems.count == 0) return const SizedBox.shrink();
      return ProblemCount(
        problems.count,
        semanticLabel:
            '${problems.count}. '
            '${AppLocalizations.of(context).statusProblemsTip}',
        minTouch: context.qnDensity.statusBar,
        onPressed: () {
          context.read<WorkspaceController>().setLogSeen(problems.count);
          onOpenLog();
        },
      );
    },
  );
}

/// The link or the loaded data, the clocks and the state of the time server.
/// It opens the same in full.
class _Status extends StatelessWidget {
  const _Status({
    required this.live,
    required this.figures,
    required this.loadedWidth,
    required this.clocks,
  });

  final bool live;

  /// Whether the packets and the delay show, or what the desk has loaded.
  final bool figures;

  /// How much of the bar the loaded data may take.
  final double loadedWidth;

  /// How many clocks show.
  final int clocks;

  @override
  Widget build(BuildContext context) {
    return QnPopover(
      width: 260,
      anchor: (context, controller) => QnPressable(
        minTouch: context.qnDensity.statusBar,
        expanded: controller.isOpen,
        onPressed: controller.isOpen ? controller.close : controller.open,
        builder: (context, state) => Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 10,
          children: [
            if (figures && live) const _LinkFigures(),
            if (figures && !live)
              ConstrainedBox(
                constraints: BoxConstraints(maxWidth: loadedWidth),
                child: const LoadedSummary(),
              ),
            EngineClock(
              builder: (context, epoch) => _Clocks(epoch, count: clocks),
            ),
            const _NtpLight(),
          ],
        ),
      ),
      content: (context, _) => _StatusDetails(live: live),
    );
  }
}

String _packets(AppLocalizations l10n, EngineSession session) =>
    l10n.statusPackets(n: session.stats.value.packetsPerS.toStringAsFixed(1));

String _latency(AppLocalizations l10n, EngineSession session) {
  final median = session.stats.value.medianLatencyS;
  return l10n.statusLatency(
    t: median == null ? '—' : '${median.toStringAsFixed(1)} s',
  );
}

class _LinkFigures extends StatelessWidget {
  const _LinkFigures();

  @override
  Widget build(BuildContext context) {
    final session = context.read<EngineSession>();
    return ListenableBuilder(
      listenable: session.stats,
      builder: (context, _) {
        final l10n = AppLocalizations.of(context);
        return Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 10,
          children: [
            Text(_packets(l10n, session)),
            Text(_latency(l10n, session)),
          ],
        );
      },
    );
  }
}

/// What the review desk has loaded, or how far its fetch is.
class LoadedSummary extends StatelessWidget {
  /// The summary.
  const LoadedSummary({super.key});

  @override
  Widget build(BuildContext context) {
    final session = context.read<EngineSession>();
    return ListenableBuilder(
      listenable: Listenable.merge([session.mseed, session.history]),
      builder: (context, _) {
        final l10n = AppLocalizations.of(context);
        final mseed = session.mseed.value;
        final history = session.history.value;
        return Text(
          mseed != null
              ? l10n.fileLoadedSummary(
                  files: mseed.files.length,
                  channels: mseed.channels.length,
                )
              : switch (history?.state) {
                  HistoryState.loading => _progress(l10n, history!),
                  HistoryState.ready => l10n.historyLoadedSummary(
                    channels: history!.channels.length,
                  ),
                  _ => l10n.historyNoneLoaded,
                },
          overflow: TextOverflow.ellipsis,
        );
      },
    );
  }

  static String _progress(AppLocalizations l10n, HistoryView history) {
    final shown = historyProgressDisplay(history.progress, l10n);
    return [
      shown.stage,
      if (shown.percent case final percent?) '$percent%',
      ?shown.eta,
    ].join(' · ');
  }
}

/// Builds with the engine's clock, once for each of its seconds, and not while
/// the app is hidden. The time is null before the engine has told it.
class EngineClock extends StatefulWidget {
  /// A clock drawn by [builder].
  const EngineClock({required this.builder, super.key});

  /// Draws the time, UTC epoch seconds.
  final Widget Function(BuildContext context, double? epoch) builder;

  @override
  State<EngineClock> createState() => _EngineClockState();
}

class _EngineClockState extends State<EngineClock> {
  late final EngineSession _session;
  late final AppLifecycleListener _lifecycle;
  Timer? _next;
  int? _shown;
  bool _hidden = false;

  @override
  void initState() {
    super.initState();
    _session = context.read<EngineSession>();
    _session.stats.addListener(_aim);
    _lifecycle = AppLifecycleListener(
      onHide: () {
        _hidden = true;
        _next?.cancel();
      },
      onShow: () {
        _hidden = false;
        _aim();
      },
    );
    _aim();
  }

  @override
  void dispose() {
    _next?.cancel();
    _lifecycle.dispose();
    _session.stats.removeListener(_aim);
    super.dispose();
  }

  /// Draws when the second on the screen is over, and waits for the next one.
  void _aim() {
    _next?.cancel();
    if (_hidden) return;
    final epoch = _session.engineNow;
    if (epoch == null) return;
    final second = epoch.floor();
    if (second != _shown) setState(() => _shown = second);
    final left = ((second + 1 - epoch) * 1000).ceil();
    _next = Timer(Duration(milliseconds: left < 1 ? 1 : left), _aim);
  }

  @override
  Widget build(BuildContext context) =>
      widget.builder(context, _shown?.toDouble());
}

String _clock(double? epoch, int offsetSeconds) =>
    epoch == null ? '—' : formatClock(epoch, offsetSeconds);

/// The clock of the display zone, then UTC's. In UTC the two are one.
class _Clocks extends StatelessWidget {
  const _Clocks(this.epoch, {required this.count});

  final double? epoch;
  final int count;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: context.read<ConfigMirror>().general,
    builder: (context, general, _) {
      final l10n = AppLocalizations.of(context);
      final zone = general.timezone;
      final clocks = [
        if (zone != TimezoneSetting.utc)
          '${l10n.clockLocal} ${_clock(epoch, zone.offsetSeconds)}',
        '${l10n.clockUtc} ${_clock(epoch, 0)}',
      ];
      return Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 10,
        children: [for (final clock in clocks.take(count)) Text(clock)],
      );
    },
  );
}

class _NtpLight extends StatelessWidget {
  const _NtpLight();

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: context.read<EngineSession>().stats,
      builder: (context, stats, _) => Semantics(
        label: _ntpText(AppLocalizations.of(context), stats.ntp),
        child: StatusLight(
          stats.ntp.synced ? context.qnColors.live : context.qnColors.dim,
        ),
      ),
    );
  }
}

String _ntpText(AppLocalizations l10n, NtpStatus ntp) => ntp.synced
    ? l10n.settingsNtpSynced(ms: (ntp.offsetS * 1000).round())
    : l10n.settingsNtpUnsynced;

/// What the end of the bar stands for, in full.
class _StatusDetails extends StatelessWidget {
  const _StatusDetails({required this.live});

  final bool live;

  @override
  Widget build(BuildContext context) {
    final session = context.read<EngineSession>();
    final zone = context.read<ConfigMirror>().general.value.timezone;
    return EngineClock(
      builder: (context, epoch) => ListenableBuilder(
        listenable: session.stats,
        builder: (context, _) {
          final l10n = AppLocalizations.of(context);
          final ntp = session.stats.value.ntp;
          return DefaultTextStyle.merge(
            style: context.qnText.monoSm,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 6,
              children: [
                if (live) ...[
                  Text(_packets(l10n, session)),
                  Text(_latency(l10n, session)),
                ] else
                  const LoadedSummary(),
                if (zone != TimezoneSetting.utc)
                  Text(
                    '${l10n.clockLocal} ${_clock(epoch, zone.offsetSeconds)}',
                  ),
                Text('${l10n.clockUtc} ${_clock(epoch, 0)}'),
                Text('${l10n.clockNtp}: ${_ntpText(l10n, ntp)}'),
                if (ntp.server.isNotEmpty)
                  Text(
                    l10n.settingsNtpInUse(server: ntp.server),
                    style: context.qnText.monoSmMuted,
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
