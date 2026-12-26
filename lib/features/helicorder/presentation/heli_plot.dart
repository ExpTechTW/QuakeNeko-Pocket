/// The lines of a helicorder with their labels, their minutes, and what is
/// marked on them.
library;

import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/display/chart_axis.dart';
import 'package:quakeneko_pocket/core/display/row_format.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/viewport.dart';
import 'package:quakeneko_pocket/features/helicorder/domain/helicorder.dart';
import 'package:quakeneko_pocket/features/helicorder/presentation/helicorder_controller.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/pointer_input.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';
import 'package:quakeneko_pocket/shared/wave/plot_labels.dart';
import 'package:quakeneko_pocket/shared/wave/wave_plot.dart';
import 'package:quakeneko_pocket/shared/wave/xy_chrome.dart';

/// How often the now line moves.
const Duration _nowLineStep = Duration(seconds: 1);

/// `MM-DD HH:MM`, the longest label of a line.
const int _labelChars = 11;

/// The plot of [controller]'s page.
///
/// A touch reads the time under the finger and keeps it; a slide follows the
/// finger. A tap calls [onTap], a second one soon after it [onDoubleTap]. A
/// mouse reads the time it stands on, and lets go of it when it leaves.
class HeliPlot extends StatefulWidget {
  /// The plot.
  const HeliPlot({
    required this.controller,
    required this.onTap,
    required this.onDoubleTap,
    super.key,
  });

  /// The page's state.
  final HelicorderController controller;

  /// A time was tapped.
  final ValueChanged<double> onTap;

  /// A time was tapped twice.
  final ValueChanged<double> onDoubleTap;

  @override
  State<HeliPlot> createState() => _HeliPlotState();
}

class _HeliPlotState extends State<HeliPlot> {
  final PlotLabels _labels = PlotLabels();
  final ValueNotifier<int> _clock = ValueNotifier(0);
  late final Timer _ticker;
  Timer? _secondTap;

  HelicorderController get _controller => widget.controller;

  @override
  void initState() {
    super.initState();
    _ticker = Timer.periodic(_nowLineStep, (_) => _clock.value++);
  }

  @override
  void dispose() {
    _ticker.cancel();
    _secondTap?.cancel();
    _clock.dispose();
    _labels.dispose();
    super.dispose();
  }

  double? _timeAt(Offset at, Size size) {
    final heli = _controller.frame.value?.helicorder;
    if (heli == null || size.isEmpty) return null;
    return pointerTime(
      heli.lines,
      heli.lineS,
      at.dx / size.width,
      at.dy / size.height,
    );
  }

  void _touch(Offset at, Size size) {
    final time = _timeAt(at, size);
    if (time != null) _controller.cursor.value = time;
  }

  void _tap(Offset at, Size size) {
    final time = _timeAt(at, size);
    if (time == null) return;
    _controller.cursor.value = time;
    // A recogniser for double taps would hold every single one back.
    if (_secondTap?.isActive ?? false) {
      _secondTap?.cancel();
      widget.onDoubleTap(time);
      return;
    }
    _secondTap = Timer(kDoubleTapTimeout, () {});
    widget.onTap(time);
  }

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) => ListenableBuilder(
      // The colours and the zone are settings, the rest comes with the frame.
      listenable: Listenable.merge([
        _controller,
        _controller.frame,
        _controller.scope.config.display,
        _controller.scope.config.channelOverrides,
      ]),
      builder: (context, _) => _build(context, constraints.biggest),
    ),
  );

  Widget _build(BuildContext context, Size size) {
    final l10n = AppLocalizations.of(context);
    final frame = _controller.frame.value;
    final kind = _controller.view.kind;
    final xy = kind == RowKind.spectra || kind == RowKind.particleMotion;
    final scaler = MediaQuery.textScalerOf(context);
    final micro = scaler.scale(context.qnDensity.fontMicro);
    final charWidth = micro * monoCharEm;
    _labels.textScaler = scaler;

    final column = xy ? 0.0 : (_labelChars * charWidth + 8).ceilToDouble();
    final axis = xy ? 0.0 : (micro * 1.3).ceilToDouble() + 5;
    final plot = Rect.fromLTRB(
      column,
      0,
      math.max(column, size.width),
      math.max(0, size.height - axis),
    );
    _controller.setWidth(plot.width, MediaQuery.devicePixelRatioOf(context));
    if (frame != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) _controller.drawn(frame);
      });
    }
    // A frame of the kind chosen before is still another drawing.
    final row = frame == null || frame.rows.isEmpty ? null : frame.rows.first;
    final fits = row != null && (row.mode == QnfrMode.xy) == xy;
    final shown = fits ? frame : null;
    return Stack(
      children: [
        if (!xy)
          Positioned.fill(
            child: ExcludeSemantics(
              child: RepaintBoundary(
                child: CustomPaint(
                  painter: _ChromePainter(
                    frame: shown,
                    plot: plot,
                    labels: _labels,
                    charWidth: charWidth,
                    title: l10n.heliAxisMinutes,
                    colors: context.qnColors,
                    text: context.qnText,
                    grid: kind == RowKind.wave,
                    pixelRatio: MediaQuery.devicePixelRatioOf(context),
                  ),
                ),
              ),
            ),
          ),
        Positioned.fromRect(
          rect: plot,
          child: WavePlot.helicorder(
            frame: shown,
            palette: _controller.scope.config.display.value.spectroPalette,
            spectroDb: _controller.spectroDb,
          ),
        ),
        if (xy && shown != null)
          Positioned.fill(
            child: XyChrome(
              row: shown.rows.first,
              offsetSeconds: _controller.offsetSeconds.toDouble(),
            ),
          ),
        if (!xy && shown != null) ...[
          Positioned.fromRect(rect: plot, child: _touchable(context, shown)),
          if (confirmedGap(shown))
            Positioned.fromRect(
              rect: plot,
              child: IgnorePointer(
                child: Center(
                  child: _Plate(
                    l10n.heliNoData(
                      channel: channelText(_controller.view.nslc ?? ''),
                    ),
                  ),
                ),
              ),
            ),
          Positioned(
            top: 4,
            left: plot.left,
            right: 0,
            child: IgnorePointer(child: Center(child: _stopped(shown))),
          ),
        ],
      ],
    );
  }

  Widget _touchable(BuildContext context, QnfrFrame frame) {
    final event = _controller.scope.session.event;
    return LayoutBuilder(
      builder: (context, constraints) {
        final size = constraints.biggest;
        final touch = GestureDetector(
          behavior: HitTestBehavior.opaque,
          supportedDevices: touchKinds,
          onPanDown: (down) => _touch(down.localPosition, size),
          onPanUpdate: (move) => _touch(move.localPosition, size),
          onTapUp: (up) => _tap(up.localPosition, size),
          child: Semantics(
            label: AppLocalizations.of(context).panelHelicorder,
            hint: AppLocalizations.of(context).heliClickHint,
            child: RepaintBoundary(
              child: CustomPaint(
                size: Size.infinite,
                painter: _MarksPainter(
                  frame: frame,
                  now: () => _controller.scope.now,
                  mark: _controller.mark,
                  cursor: _controller.cursor,
                  event: event,
                  clock: _clock,
                  colors: context.qnColors,
                ),
              ),
            ),
          ),
        );
        return _pointed(size, child: touch);
      },
    );
  }

  /// The mouse: it marks when the button goes down, as the desktop does.
  Widget _pointed(Size size, {required Widget child}) => MouseRegion(
    cursor: SystemMouseCursors.precise,
    onHover: (event) {
      if (event.kind == PointerDeviceKind.mouse) {
        _touch(event.localPosition, size);
      }
    },
    onExit: (event) {
      if (event.kind == PointerDeviceKind.mouse) {
        _controller.cursor.value = null;
      }
    },
    child: Listener(
      onPointerMove: (event) {
        if (event.kind == PointerDeviceKind.mouse &&
            size.contains(event.localPosition)) {
          _touch(event.localPosition, size);
        }
      },
      child: GestureDetector(
        excludeFromSemantics: true,
        supportedDevices: mouseKinds,
        onTapDown: (down) => _tap(down.localPosition, size),
        child: child,
      ),
    ),
  );

  /// Data that stopped is never drawn as current without a word.
  Widget _stopped(QnfrFrame frame) => ValueListenableBuilder(
    valueListenable: _clock,
    builder: (context, _, _) {
      final age = stoppedAgeS(frame, _controller.scope.now);
      if (age == null) return const SizedBox.shrink();
      final l10n = AppLocalizations.of(context);
      return ColoredBox(
        color: context.qnColors.background,
        child: QnChip(
          level: StatusLevel.warn,
          label: l10n.waveStaleBanner(age: formatSpan(age.toDouble(), l10n)),
        ),
      );
    },
  );
}

/// Words on the plot, on a ground that keeps the traces from running through.
class _Plate extends StatelessWidget {
  const _Plate(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.all(12),
    constraints: const BoxConstraints(maxWidth: 384),
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    decoration: BoxDecoration(
      borderRadius: QnRadius.all,
      color: context.qnColors.background.withValues(alpha: 0.85),
    ),
    child: Text(
      text,
      textAlign: TextAlign.center,
      style: context.qnText.smMuted,
    ),
  );
}

/// The start of the lines at their left, the minutes under them, and the grid
/// of the minutes behind the traces.
class _ChromePainter extends CustomPainter {
  _ChromePainter({
    required this.frame,
    required this.plot,
    required this.labels,
    required this.charWidth,
    required this.title,
    required this.colors,
    required this.text,
    required this.grid,
    required this.pixelRatio,
  });

  final QnfrFrame? frame;
  final Rect plot;
  final PlotLabels labels;
  final double charWidth;
  final String title;
  final QnColors colors;
  final QnText text;
  final bool grid;
  final double pixelRatio;

  @override
  void paint(Canvas canvas, Size size) {
    final line = Paint()..color = colors.border;
    canvas
      ..drawRect(Rect.fromLTWH(plot.left - 1, 0, 1, plot.height), line)
      ..drawRect(Rect.fromLTWH(plot.left, plot.bottom, plot.width, 1), line);
    final frame = this.frame;
    final heli = frame?.helicorder;
    if (frame == null || heli == null || plot.isEmpty) return;

    final style = text.monoMicroMuted;
    final height = labels.of('0', style).height;
    final rowHeight = plot.height / frame.rows.length;
    final names = [for (final row in frame.rows) row.label];
    for (final index in writtenLabels(names, labelStep(rowHeight, height))) {
      final centre = (index + 0.5) * rowHeight;
      final top = (centre - height / 2).clamp(
        0.0,
        math.max<double>(0, plot.height - height),
      );
      labels.paint(
        canvas,
        names[index],
        // The line that starts a day.
        names[index].contains(' ') ? text.monoMicro : style,
        Offset(plot.left - 5, top),
        align: Alignment.topRight,
      );
    }

    final titleWidth = labels.of(title, text.microMuted).width;
    final axis = minuteAxis(
      frame.ticks,
      lineS: heli.lineS,
      width: plot.width,
      charWidth: charWidth,
      reserve: titleWidth + 4,
    );
    final gridPaint = Paint()..color = colors.chartGrid;
    final tick = Paint()..color = colors.chartAxis;
    final minor = Paint()..color = colors.chartAxis.withValues(alpha: 0.6);
    for (final item in axis.lines) {
      final x =
          plot.left +
          math.min(
            plot.width - 1,
            (item.x * pixelRatio).roundToDouble() / pixelRatio,
          );
      if (grid && item.major) {
        canvas.drawRect(Rect.fromLTWH(x, 0, 1, plot.height), gridPaint);
      }
      canvas.drawRect(
        Rect.fromLTWH(x, plot.bottom, 1, item.major ? 4 : 3),
        item.major ? tick : minor,
      );
    }
    for (final label in axis.labels) {
      labels.paint(
        canvas,
        label.text,
        style,
        Offset(plot.left + label.left, plot.bottom + 4),
      );
    }
    labels.paint(
      canvas,
      title,
      text.microMuted,
      Offset(plot.right - 4, plot.bottom + 4),
      align: Alignment.topRight,
    );
  }

  @override
  bool shouldRepaint(_ChromePainter old) =>
      !identical(old.frame, frame) ||
      old.plot != plot ||
      old.title != title ||
      old.grid != grid ||
      old.colors != colors ||
      old.charWidth != charWidth ||
      old.pixelRatio != pixelRatio;
}

/// The marked stretch, the event, now, and the time under the finger.
class _MarksPainter extends CustomPainter {
  _MarksPainter({
    required this.frame,
    required this.now,
    required this.mark,
    required this.cursor,
    required this.event,
    required this.clock,
    required this.colors,
  }) : super(repaint: Listenable.merge([mark, cursor, event, clock]));

  final QnfrFrame frame;

  /// The engine's clock.
  final double Function() now;
  final ValueListenable<HeliMark?> mark;
  final ValueListenable<double?> cursor;
  final ValueListenable<EventView?> event;
  final ValueListenable<int> clock;
  final QnColors colors;

  @override
  void paint(Canvas canvas, Size size) {
    final heli = frame.helicorder;
    if (heli == null || frame.rows.isEmpty || size.isEmpty) return;
    canvas.clipRect(Offset.zero & size);
    final lines = heli.lines;
    final rowHeight = size.height / frame.rows.length;

    if (mark.value case final mark?) {
      final fill = Paint()..color = colors.accent.withValues(alpha: 0.2);
      final edge = Paint()..color = colors.accent.withValues(alpha: 0.7);
      for (final part in bandSegments(lines, heli.lineS, mark.t0, mark.t1)) {
        final left = part.x0 * size.width;
        final width = math.max(2.0, (part.x1 - part.x0) * size.width);
        final top = part.line * rowHeight;
        canvas
          ..drawRect(Rect.fromLTWH(left, top, width, rowHeight), fill)
          ..drawRect(Rect.fromLTWH(left, top, 1, rowHeight), edge)
          ..drawRect(Rect.fromLTWH(left + width - 1, top, 1, rowHeight), edge);
      }
    }

    void eventTick(double? time, {required bool solid}) {
      final at = markAt(lines, heli.lineS, time);
      if (at == null) return;
      final rect = Rect.fromLTWH(
        at.x * size.width - 1.5,
        at.line * rowHeight,
        3,
        math.max(6, rowHeight),
      );
      canvas.drawRect(
        solid ? rect : rect.deflate(0.5),
        Paint()
          ..color = colors.accent
          ..style = solid ? PaintingStyle.fill : PaintingStyle.stroke
          ..strokeWidth = 1,
      );
    }

    eventTick(event.value?.reference?.time, solid: false);
    eventTick(event.value?.origin?.time, solid: true);

    if ((heli.nowLine, heli.nowOffsetS) case (final line?, final offset?)
        when line >= 0 && line < frame.rows.length && heli.lineS > 0) {
      final elapsed = now() - frame.now;
      final x =
          nowOffset(offset, elapsed.isFinite ? elapsed : 0, heli.lineS) /
          heli.lineS *
          size.width;
      canvas.drawRect(
        Rect.fromLTWH(
          math.min(x, size.width - 1),
          line * rowHeight,
          1,
          rowHeight,
        ),
        Paint()..color = colors.foreground,
      );
    }

    // The finger hides what it touches: the whole line is lit, and the hair
    // line stands out of it.
    if (markAt(lines, heli.lineS, cursor.value) case (:final line, :final x)?) {
      final top = line * rowHeight;
      final height = math.max(18.0, rowHeight);
      canvas
        ..drawRect(
          Rect.fromLTWH(0, top, size.width, rowHeight),
          Paint()..color = colors.foreground.withValues(alpha: 0.08),
        )
        ..drawRect(
          Rect.fromLTWH(
            x * size.width,
            top + rowHeight / 2 - height / 2,
            1,
            height,
          ),
          Paint()..color = colors.foreground.withValues(alpha: 0.8),
        );
    }
  }

  @override
  bool shouldRepaint(_MarksPainter old) =>
      !identical(old.frame, frame) || old.colors != colors;
}
