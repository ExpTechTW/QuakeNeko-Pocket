/// The time axis under a plot.
library;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/app/theme/qn_theme.dart';
import 'package:quakeneko_pocket/core/display/chart_axis.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/shared/wave/plot_edges.dart';
import 'package:quakeneko_pocket/shared/wave/plot_labels.dart';
import 'package:quakeneko_pocket/shared/wave/time_strip.dart';

/// Clock labels under their grid lines, the dates on a row under them, and the
/// zone once at the end.
///
/// It paints anew when [edges] tells a change, and rebuilds for nothing else
/// than new [ticks].
class TimeAxis extends StatefulWidget {
  /// The axis of a plot as wide as this widget.
  const TimeAxis({
    required this.ticks,
    required this.edges,
    required this.offsetSeconds,
    super.key,
  });

  /// The engine's ticks, spaced for the plot's width.
  final List<QnfrTick> ticks;

  /// The time across the plot.
  final ValueListenable<PlotEdges> edges;

  /// The display zone, seconds east of UTC.
  final double offsetSeconds;

  /// How tall it is: two lines of small text.
  static double heightOf(BuildContext context) => _line(context) * 2 + 4;

  static double _line(BuildContext context) =>
      (_micro(context) * 1.3).ceilToDouble();

  static double _micro(BuildContext context) =>
      MediaQuery.textScalerOf(context).scale(context.qnDensity.fontMicro);

  @override
  State<TimeAxis> createState() => _TimeAxisState();
}

class _TimeAxisState extends State<TimeAxis> {
  final PlotLabels _labels = PlotLabels();

  @override
  void dispose() {
    _labels.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    _labels.textScaler = MediaQuery.textScalerOf(context);
    return ExcludeSemantics(
      child: SizedBox(
        height: TimeAxis.heightOf(context),
        width: double.infinity,
        child: CustomPaint(
          painter: _TimeAxisPainter(
            widget,
            labels: _labels,
            style: context.qnText.monoMicroMuted.copyWith(height: 1.3),
            colour: context.qnColors.chartAxis,
            line: TimeAxis._line(context),
            charWidth: TimeAxis._micro(context) * monoCharEm,
          ),
        ),
      ),
    );
  }
}

class _TimeAxisPainter extends CustomPainter {
  _TimeAxisPainter(
    this.axis, {
    required this.labels,
    required this.style,
    required this.colour,
    required this.line,
    required this.charWidth,
  }) : super(repaint: axis.edges);

  final TimeAxis axis;
  final PlotLabels labels;
  final TextStyle style;
  final Color colour;
  final double line;
  final double charWidth;

  @override
  void paint(Canvas canvas, Size size) {
    final edges = axis.edges.value;
    final strip = timeStrip(
      axis.ticks,
      left: edges.left,
      span: edges.span,
      width: size.width,
      offsetSeconds: axis.offsetSeconds,
      charWidth: charWidth,
    );
    for (final mark in strip.lines) {
      canvas.drawRect(
        Rect.fromLTWH(mark.x.roundToDouble(), 0, 1, mark.major ? 3 : 2),
        Paint()
          ..color = mark.major
              ? colour
              : colour.withValues(alpha: colour.a * .6),
      );
    }
    // `placeHorizontal` allows for the widest digits; the label stands in the
    // middle of the room it was given.
    void place(PlacedX label, double y) => labels.paint(
      canvas,
      label.text,
      style,
      Offset(label.left + label.text.length * charWidth / 2, y),
      align: Alignment.topCenter,
    );
    for (final label in strip.clocks) {
      place(label, 3);
    }
    for (final label in strip.dates) {
      place(label, 3 + line);
    }
    labels.paint(
      canvas,
      strip.zone,
      style,
      Offset(size.width, 3),
      align: Alignment.topRight,
    );
  }

  @override
  bool shouldRepaint(_TimeAxisPainter old) =>
      !identical(old.axis.ticks, axis.ticks) ||
      old.axis.edges != axis.edges ||
      old.axis.offsetSeconds != axis.offsetSeconds ||
      old.style != style ||
      old.colour != colour ||
      old.charWidth != charWidth;
}
