/// The analysis charts. Port of the desktop's `AnalysisCharts.tsx`.
///
/// One set of functions draws them for the page and for the share image: what a
/// chart shows comes from its panel, its colours from the theme's tokens, its
/// ticks from `chart_axis.dart`, and its type from the [ChartType] of the pen.
library;

import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:quakeneko_pocket/app/theme/qn_theme.dart';
import 'package:quakeneko_pocket/core/display/chart_axis.dart';
import 'package:quakeneko_pocket/core/display/intensity_scale.dart';
import 'package:quakeneko_pocket/features/analysis/domain/analysis_view.dart';
import 'package:quakeneko_pocket/features/analysis/presentation/chart_pen.dart';

/// Each chart's height on the page at the compact density. The share image
/// keeps their proportions.
abstract final class ChartHeight {
  /// Three strips.
  static const double triaxial = 236;

  /// One scalar series.
  static const double amplitude = 152;

  /// The Fourier and the response spectra.
  static const double spectrum = 290;

  /// The engineering panels.
  static const double engineering = 270;
}

/// The colours that are made from tokens.
extension AnalysisColors on QnColors {
  /// Minor log grid lines.
  Color get chartGridMinor => chartGrid.withValues(alpha: 0.5);

  /// The fill under a scalar series.
  Color get chartArea => foreground.withValues(alpha: 0.1);

  /// Husid's significant duration.
  Color get chartWindow => foreground.withValues(alpha: 0.06);

  /// The ring of a class mark that is hard to see on its surface.
  Color get chartRing => foreground.withValues(alpha: scaleRing.opacity);

  /// The colour of [curve].
  Color curve(CurveColor curve) => switch (curve) {
    CurveColor.ns => compNs,
    CurveColor.ew => compEw,
    CurveColor.ud => compUd,
    CurveColor.horizontal => foreground,
    CurveColor.trace => trace,
  };

  /// The colour of [tone].
  Color tone(Tone tone) => switch (tone) {
    Tone.ok => ok,
    Tone.warn => warn,
  };
}

/// A class band's fill: 8 % of its colour, so the data stays in front.
Color bandTint(ScaleStyle style) => Color(style.bg).withValues(alpha: 0.08);

/// Draws [panel] into a box of [size] at the canvas's origin.
void drawChartPanel(ChartPen pen, Size size, ChartPanel panel) {
  pen.fill(Offset.zero & size, pen.colors.panel);
  final chart = _Chart(pen, size, panel);
  switch (panel) {
    case TriaxialPanel():
      chart.triaxial(panel);
    case AmplitudePanel():
      chart.amplitude(panel);
    case SpectrumPanel():
      chart.spectrum(panel);
    case HusidPanel():
      chart.husid(panel);
    case LpgmPanel():
      chart.lpgm(panel);
  }
}

/// Paints one chart on the page.
class AnalysisChartPainter extends CustomPainter {
  /// Of [panel], in the theme of [colors].
  const AnalysisChartPainter({
    required this.panel,
    required this.colors,
    required this.type,
  });

  /// What it shows.
  final ChartPanel panel;

  /// The theme.
  final QnColors colors;

  /// The sizes of its texts.
  final ChartType type;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.width < 10 || size.height < 10) return;
    canvas
      ..save()
      ..clipRect(Offset.zero & size);
    drawChartPanel(ChartPen(canvas, colors, type), size, panel);
    canvas.restore();
  }

  // A view is built anew when anything it shows changes.
  @override
  bool shouldRepaint(AnalysisChartPainter old) =>
      !identical(old.panel, panel) || old.colors != colors || old.type != type;
}

/// One chart of the page, as high as its kind at the density in force.
class AnalysisChart extends StatelessWidget {
  /// The chart of [panel], [height] at the compact density.
  const AnalysisChart({required this.panel, required this.height, super.key});

  /// What it shows.
  final ChartPanel panel;

  /// Its height where a label is 12 px high.
  final double height;

  @override
  Widget build(BuildContext context) {
    final type = ChartType.of(context.qnText, MediaQuery.textScalerOf(context));
    return Semantics(
      image: true,
      label: panel.title,
      child: RepaintBoundary(
        child: CustomPaint(
          size: Size(
            double.infinity,
            height * type.micro / QnDensity.compact.fontMicro,
          ),
          painter: AnalysisChartPainter(
            panel: panel,
            colors: context.qnColors,
            type: type,
          ),
        ),
      ),
    );
  }
}

typedef _Label = ({double at, String text});

/// The parts the five charts share, laid out for one drawing.
final class _Chart {
  _Chart(this.pen, this.size, this.panel) {
    final micro = pen.type.micro;
    line = (micro * 1.4).ceilToDouble();
    labelHeight = (micro * 1.2).ceilToDouble();
    charWidth = math.max(micro * 0.55, pen.measure('0000000000', mono) / 10);
  }

  final ChartPen pen;
  final Size size;
  final ChartPanel panel;

  /// One line of labels.
  late final double line;

  /// A y label's height for the collision filter.
  late final double labelHeight;

  /// One figure's width.
  late final double charWidth;

  late final TextStyle mono = pen.type.mono(pen.type.micro);
  late final TextStyle monoStrong = pen.type.mono(
    pen.type.micro,
    FontWeight.w600,
  );
  late final TextStyle sans = pen.type.sans(pen.type.micro);

  QnColors get colors => pen.colors;

  /// The title and the line under it; the y below them.
  double heading() {
    final width = size.width - 4;
    pen
      ..text(
        panel.title,
        const Offset(2, 1),
        pen.type.sans(pen.type.sm, FontWeight.w600),
        color: colors.foreground,
        maxWidth: width,
      )
      ..text(
        panel.meta,
        Offset(2, 1 + _titleLine),
        sans,
        color: colors.mutedForeground,
        maxWidth: width,
      );
    return 1 + _titleLine + line;
  }

  late final double _titleLine = (pen.type.sm * 1.45).ceilToDouble();

  /// The row over the plot that names its curves: a key in the curve's colour,
  /// the name in the text's.
  void legend(Rect plot, double y, Iterable<(String, CurveColor)> items) {
    final center = y + line / 2;
    var x = plot.left;
    for (final (label, color) in items) {
      final width = 18 + pen.measure(label, sans);
      if (x + width > plot.right) return;
      pen
        ..fill(
          Rect.fromLTWH(x, center.roundToDouble() - 1, 14, 2),
          colors.curve(color),
        )
        ..text(
          label,
          Offset(x + 18, center),
          sans,
          color: colors.foreground,
          v: VAlign.middle,
        );
      x += width + 14;
    }
  }

  /// The title of the y axis, upright left of its labels and centred on the
  /// plot. One longer than the plot runs down into the empty corner under it.
  void yTitle(Rect plot) {
    final top = plot.top - 4;
    final room = math.max(plot.height + 8, size.height - 2 - top);
    final width = math.min(room, pen.measure(panel.yTitle, sans));
    final center = math.max(plot.center.dy, top + width / 2);
    pen.canvas
      ..save()
      ..translate(4 + line / 2, center)
      ..rotate(-math.pi / 2);
    pen.text(
      panel.yTitle,
      Offset.zero,
      sans,
      color: colors.mutedForeground,
      align: TextAlign.center,
      v: VAlign.middle,
      maxWidth: room,
    );
    pen.canvas.restore();
  }

  /// The room left of the plot: the upright title and [labels], at least
  /// [minChars] wide.
  double gutter(Iterable<Tick> labels, int minChars) {
    final widest = labels.fold<double>(
      minChars * charWidth,
      (most, tick) => math.max(most, pen.measure(tick.label, mono)),
    );
    return 4 + line + widest + 6;
  }

  void levelGrid(Iterable<double> ys, Rect plot, Color color) {
    for (final y in ys) {
      if (y > plot.top + 0.5 && y < plot.bottom - 0.5) {
        pen.horizontal(plot.left, plot.right, y, color);
      }
    }
  }

  void uprightGrid(Iterable<double> xs, Rect plot, Color color) {
    for (final x in xs) {
      if (x > plot.left + 0.5 && x < plot.right - 0.5) {
        pen.vertical(x, plot.top, plot.bottom, color);
      }
    }
  }

  /// The labels of the y axis that fit, reaching at most [overhang] past the
  /// plot: 0 for stacked strips, whose labels must not meet.
  void yLabels(Iterable<_Label> ticks, Rect plot, [double overhang = 3]) {
    final kept = placeVertical(
      [for (final (:at, :text) in ticks) (y: at, text: text)],
      top: plot.top - overhang,
      bottom: plot.bottom + overhang,
      height: labelHeight,
    );
    for (final label in kept) {
      pen.text(
        label.text,
        Offset(plot.left - 4, label.center),
        mono,
        color: colors.mutedForeground,
        align: TextAlign.right,
        v: VAlign.middle,
      );
    }
  }

  /// The labels of the x axis that fit at [y]; [reserve] keeps its end free.
  void xLabels(
    Iterable<_Label> ticks,
    Rect plot,
    double y, [
    double reserve = 0,
  ]) {
    final kept = placeHorizontal(
      [for (final (:at, :text) in ticks) (x: at, text: text)],
      left: plot.left - 2,
      right: plot.right + 2 - reserve,
      charWidth: charWidth,
    );
    for (final label in kept) {
      pen.text(
        label.text,
        Offset(label.left, y),
        mono,
        color: colors.mutedForeground,
      );
    }
  }

  void xTitle(String title, Rect plot) => pen.text(
    title,
    Offset(plot.center.dx, plot.bottom + 3 + line),
    sans,
    color: colors.mutedForeground,
    align: TextAlign.center,
    maxWidth: plot.width,
  );

  /// The room under a time chart: a row of clocks and one of dates.
  double get timeAxisHeight => 2 * line + 4;

  ({TimeTicks axis, double Function(TimeTick tick) x}) timeAxis(
    TimeAxis time,
    Rect plot,
  ) {
    final duration = math.max(time.durationS, 1e-3);
    return (
      axis: timeTicks(
        time.startEpoch,
        time.startEpoch + duration,
        length: plot.width,
        offsetSeconds: time.offsetSeconds,
        charWidth: charWidth,
      ),
      x: (tick) =>
          plot.left + (tick.epoch - time.startEpoch) / duration * plot.width,
    );
  }

  /// The clocks under the plot, the zone once at the end of their row, and
  /// under them the date of the first tick and of each new day.
  void timeLabels(
    ({TimeTicks axis, double Function(TimeTick tick) x}) time,
    Rect plot,
  ) {
    final y = plot.bottom + 3;
    final zoneWidth = pen.text(
      time.axis.zone,
      Offset(plot.right, y),
      mono,
      color: colors.mutedForeground,
      align: TextAlign.right,
    );
    final ticks = time.axis.ticks;
    xLabels(
      [for (final tick in ticks) (at: time.x(tick), text: tick.label)],
      plot,
      y,
      zoneWidth + tickGap + 2,
    );
    xLabels(
      [
        for (final tick in ticks)
          if (tick.date case final date?) (at: time.x(tick), text: date),
      ],
      plot,
      y + line,
    );
  }

  /// The ringed mark of [peak] and its label, inside the plot and off the
  /// curve: above a mark in the upper half, where a maximum's neighbours are
  /// below it, and below one in the lower half. Gives back where the label is.
  Rect peakMark(Offset at, ChartPeak peak, Rect plot) {
    pen.canvas
      ..drawCircle(at, 4, Paint()..color = colors.curve(peak.color))
      ..drawCircle(
        at,
        4,
        Paint()
          ..color = colors.panel
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2,
      );
    if (peak.label.isEmpty) return Rect.zero;
    const inset = 6.0;
    final room = plot.width - 2 * inset;
    final width = math.min(room, pen.measure(peak.label, monoStrong));
    final wanted = at.dx > plot.center.dx ? at.dx - 9 - width : at.dx + 9;
    final x = math.max(
      plot.left + inset,
      math.min(plot.right - inset - width, wanted),
    );
    final half = line / 2;
    final top = plot.top + half + 1;
    final bottom = plot.bottom - half - 1;
    final away = at.dy < plot.center.dy ? at.dy - 6 - half : at.dy + 6 + half;
    final y = away >= top && away <= bottom
        ? away
        : math.max(top, math.min(bottom, at.dy));
    pen.text(
      peak.label,
      Offset(x, y),
      monoStrong,
      color: colors.foreground,
      v: VAlign.middle,
      maxWidth: room,
      plate: line,
    );
    return Rect.fromLTWH(x - 3, y - half, width + 6, line);
  }

  /// A line through the points, broken where there is none.
  void series(
    Rect plot,
    int count,
    Offset? Function(int i) at,
    Color color,
    double width,
  ) {
    final path = Path();
    var started = false;
    for (var i = 0; i < count; i++) {
      final point = at(i);
      if (point == null || !point.isFinite) {
        started = false;
      } else if (started) {
        path.lineTo(point.dx, point.dy);
      } else {
        path.moveTo(point.dx, point.dy);
        started = true;
      }
    }
    pen.canvas
      ..save()
      ..clipRect(plot);
    pen.stroke(path, color, width);
    pen.canvas.restore();
  }

  void bandFills(
    List<ClassBand> bands,
    Rect plot,
    double yMax,
    double Function(double value) y,
  ) {
    for (final band in bands) {
      final lo = math.max<double>(band.lo, 0);
      final hi = math.min(band.hi, yMax);
      if (hi <= lo) continue;
      pen.fill(
        Rect.fromLTRB(plot.left, y(hi), plot.right, y(lo)),
        bandTint(band.style),
      );
    }
  }

  /// The marks of a scale over the data: at the right edge, each class's chip
  /// on the line where the class starts, with that line's value beside it. The
  /// open top of the classes has its value only, and a class that starts at zero
  /// has its chip at the bottom.
  ///
  /// Where they are crowded, the class [peak] is in comes first, then the
  /// boundary above it, then the higher classes. A line whose label is dropped
  /// is not drawn, since a reference line ends in its label; the fills still
  /// show every class. Draws the plot's frame between the lines and the labels.
  void bandMarks(
    List<ClassBand> bands,
    String unit,
    Rect plot,
    double yMax,
    double Function(double value) y,
    double? peak,
  ) {
    final height = line;
    _BandMark boundary(double value, ClassBand? band) => (
      at: value,
      line: true,
      y: y(value) - height / 2 - 1,
      band: band,
      value: unit.isEmpty ? formatPlain(value) : '${formatPlain(value)} $unit',
    );

    final top = bands.lastOrNull?.hi;
    final marks = <_BandMark>[
      for (final band in bands)
        if (band.lo > 0 && band.lo < yMax) boundary(band.lo, band),
      if (top != null &&
          top.isFinite &&
          top < yMax &&
          !bands.any((band) => band.lo == top))
        boundary(top, null),
      for (final band in bands)
        if (band.lo <= 0 && band.hi > 0)
          (
            at: 0,
            line: false,
            y: plot.bottom - height / 2 - 2,
            band: band,
            value: '',
          ),
    ]..sort((a, b) => b.at.compareTo(a.at));

    int? home;
    int? above;
    if (peak != null) {
      for (final (i, mark) in marks.indexed) {
        final band = mark.band;
        if (band != null && peak >= band.lo && peak < band.hi) home ??= i;
        if (mark.line && mark.at > peak) above = i;
      }
    }
    final ranked = [
      ?home,
      if (above != home) ?above,
      for (var i = 0; i < marks.length; i++)
        if (i != home && i != above) i,
    ];
    final kept = placeVerticalRanked(
      [for (final i in ranked) (y: marks[i].y, text: '$i')],
      top: plot.top + 1,
      bottom: plot.bottom - 1,
      height: height,
      gap: 1,
    );

    for (final label in kept) {
      final mark = marks[int.parse(label.text)];
      if (!mark.line) continue;
      final at = y(mark.at);
      pen.reference(Offset(plot.left, at), Offset(plot.right, at));
    }
    pen.frame(plot, colors.chartAxis);
    final right = plot.right - 4;
    for (final label in kept) {
      final mark = marks[int.parse(label.text)];
      final band = mark.band;
      final chip = band == null ? 0.0 : _chip(right, label.center, band) + 4;
      if (mark.value.isEmpty) continue;
      pen.text(
        mark.value,
        Offset(right - chip, label.center),
        mono,
        color: colors.mutedForeground,
        align: TextAlign.right,
        v: VAlign.middle,
        plate: line,
      );
    }
  }

  /// A class's chip, ringed where its colour is hard to see; its width.
  double _chip(double right, double center, ClassBand band) {
    final style = pen.type.mono(pen.type.micro, FontWeight.w700);
    final width = math.max(line, pen.measure(band.label, style) + 8);
    final rect = Rect.fromLTWH(right - width, center - line / 2, width, line);
    pen.fill(rect, Color(band.style.bg));
    if (scaleNeedsRing(band.style.bg, colors.panel.toARGB32())) {
      pen.canvas.drawRect(
        rect,
        Paint()
          ..color = colors.chartRing
          ..style = PaintingStyle.stroke
          ..strokeWidth = scaleRing.width,
      );
    }
    pen.text(
      band.label,
      rect.center,
      style,
      color: Color(band.style.fg),
      align: TextAlign.center,
      v: VAlign.middle,
    );
    return width;
  }

  /// What a reader has to know, in the upper left corner, or in the lower one
  /// where the peak's label is [taken]: a phone's plot has no room for both in
  /// one row.
  void note(String? note, Rect plot, double width, Rect taken) {
    if (note == null) return;
    final shown = math.min(width, pen.measure(note, sans));
    final high = Rect.fromLTWH(plot.left + 6, plot.top + 4, shown, line);
    final box = high.overlaps(taken.inflate(4))
        ? high.shift(Offset(0, plot.bottom - 4 - high.bottom))
        : high;
    pen.text(
      note,
      box.centerLeft,
      sans,
      color: colors.mutedForeground,
      v: VAlign.middle,
      maxWidth: width,
      plate: line,
    );
  }

  /// Three stacked strips on one symmetric scale and one clock axis.
  void triaxial(TriaxialPanel p) {
    final head = heading();
    final top = head + line + 4;
    final bottom = size.height - timeAxisHeight;
    const gap = 3.0;
    final stripHeight = math.max<double>(6, (bottom - top - gap * 2) / 3);
    // At least the strip's limits and zero; the labels that fit are chosen
    // later.
    final ticks = linearTicks(
      -p.yLimit,
      p.yLimit,
      maxTicks: math.max(3, maxTicksFor(stripHeight, labelHeight * 2)),
    ).ticks;
    final left = gutter(ticks, 7);
    final plot = Rect.fromLTWH(
      left,
      top,
      math.max(1, size.width - left - 12),
      bottom - top,
    );
    final duration = math.max(p.time.durationS, 1e-3);
    double x(double t) => plot.left + t / duration * plot.width;
    final time = timeAxis(p.time, plot);
    legend(plot, head, [for (final row in p.rows) (row.label, row.color)]);

    late Rect strip;
    for (final (index, row) in p.rows.indexed) {
      strip = Rect.fromLTWH(
        plot.left,
        top + index * (stripHeight + gap),
        plot.width,
        stripHeight,
      );
      double y(double value) =>
          strip.center.dy - value / p.yLimit * strip.height / 2;
      levelGrid(
        [
          for (final t in ticks)
            if (t.value != 0) y(t.value),
        ],
        strip,
        colors.chartGrid,
      );
      uprightGrid(time.axis.ticks.map(time.x), strip, colors.chartGrid);
      pen.horizontal(
        strip.left,
        strip.right,
        strip.center.dy,
        colors.chartAxis,
      );
      if (row.values.length > 1) {
        series(
          strip,
          math.min(p.tS.length, row.values.length),
          (i) => Offset(x(p.tS[i]), y(row.values[i])),
          colors.curve(row.color),
          1,
        );
      }
      pen.frame(strip, colors.chartAxis);
      if (row.peak case final peak?) {
        peakMark(Offset(x(peak.x), y(peak.y)), peak, strip);
      }
      yLabels(
        [for (final t in ticks) (at: y(t.value), text: t.label)],
        strip,
        0,
      );
    }
    yTitle(plot);
    timeLabels(time, strip);
  }

  /// One scalar series over a scale's classes, with its peak.
  void amplitude(AmplitudePanel p) {
    final top = heading() + 4;
    final height = math.max<double>(1, size.height - timeAxisHeight - top);
    final ticks = linearTicks(
      0,
      p.yMax,
      maxTicks: maxTicksFor(height, labelHeight * 2),
      minStep: p.integerTicks ? 1 : 0,
    ).ticks;
    final left = gutter(ticks, 7);
    final plot = Rect.fromLTWH(
      left,
      top,
      math.max(1, size.width - left - 12),
      height,
    );
    final duration = math.max(p.time.durationS, 1e-3);
    double x(double t) => plot.left + t / duration * plot.width;
    double y(double value) =>
        plot.bottom - value.clamp(0, p.yMax) / p.yMax * plot.height;
    final time = timeAxis(p.time, plot);

    bandFills(p.bands, plot, p.yMax, y);
    levelGrid([for (final t in ticks) y(t.value)], plot, colors.chartGrid);
    uprightGrid(time.axis.ticks.map(time.x), plot, colors.chartGrid);

    final count = math.min(p.tS.length, p.values.length);
    if (count > 1) {
      final area = Path()..moveTo(x(p.tS.first), plot.bottom);
      for (var i = 0; i < count; i++) {
        if (p.values[i].isFinite) area.lineTo(x(p.tS[i]), y(p.values[i]));
      }
      area
        ..lineTo(x(p.tS[count - 1]), plot.bottom)
        ..close();
      pen.canvas
        ..save()
        ..clipRect(plot)
        ..drawPath(area, Paint()..color = colors.chartArea)
        ..restore();
      series(
        plot,
        count,
        (i) => p.values[i].isFinite ? Offset(x(p.tS[i]), y(p.values[i])) : null,
        colors.trace,
        1.5,
      );
    }
    bandMarks(p.bands, p.unit, plot, p.yMax, y, p.peak?.y);
    final label = switch (p.peak) {
      final peak? => peakMark(Offset(x(peak.x), y(peak.y)), peak, plot),
      null => Rect.zero,
    };
    note(p.note, plot, plot.width * 0.6, label);
    yLabels([for (final t in ticks) (at: y(t.value), text: t.label)], plot);
    yTitle(plot);
    timeLabels(time, plot);
  }

  /// A spectrum on a log x axis, its curves named above it.
  void spectrum(SpectrumPanel p) {
    final head = heading();
    final named = p.curves.length >= 2;
    final top = head + (named ? line : 0) + 6;
    final height = math.max<double>(1, size.height - (line * 2 + 4) - top);
    // 2 and 5 only with room to spare: an end label moved into the plot would
    // knock out its neighbour and leave uneven gaps.
    final LogTicks yTicks = p.yLog
        ? logTicks(p.yLo, p.yHi, height, labelHeight * 2)
        : (
            major: linearTicks(
              p.yLo,
              p.yHi,
              maxTicks: maxTicksFor(height, labelHeight * 2.2),
            ).ticks,
            minor: const [],
          );
    final left = gutter(yTicks.major, 3);
    final plot = Rect.fromLTWH(
      left,
      top,
      math.max(1, size.width - left - 14),
      height,
    );
    final x = _logScale(p.xMin, p.xMax, plot.left, plot.right);
    final y = p.yLog
        ? _logScale(p.yLo, p.yHi, plot.bottom, plot.top)
        : (double value) =>
              plot.bottom - (value - p.yLo) / (p.yHi - p.yLo) * plot.height;
    final xTicks = logTicks(
      p.xMin,
      p.xMax,
      plot.width,
      4 * charWidth + tickGap,
    );
    if (named) {
      legend(plot, head, [for (final c in p.curves) (c.label, c.color)]);
    }
    uprightGrid(xTicks.minor.map(x), plot, colors.chartGridMinor);
    levelGrid(yTicks.minor.map(y), plot, colors.chartGridMinor);
    uprightGrid(
      [for (final t in xTicks.major) x(t.value)],
      plot,
      colors.chartGrid,
    );
    levelGrid(
      [for (final t in yTicks.major) y(t.value)],
      plot,
      colors.chartGrid,
    );
    for (final curve in p.curves) {
      series(
        plot,
        math.min(p.x.length, curve.values.length),
        (i) {
          final at = p.x[i];
          final value = curve.values[i];
          return at < p.xMin || at > p.xMax || (p.yLog && !(value > 0))
              ? null
              : Offset(x(at), y(value));
        },
        colors.curve(curve.color),
        curve.width,
      );
    }
    final reference = p.reference;
    if (reference != null && reference.x >= p.xMin && reference.x <= p.xMax) {
      final at = x(reference.x);
      pen.reference(Offset(at, plot.top), Offset(at, plot.bottom));
      final room = plot.width - 8;
      final width = math.min(room, pen.measure(reference.label, monoStrong));
      final onLeft = at + 5 + width > plot.right - 4;
      pen.text(
        reference.label,
        Offset(
          onLeft ? math.max(plot.left + 4, at - 5 - width) : at + 5,
          plot.top + 4 + line / 2,
        ),
        monoStrong,
        color: colors.foreground,
        v: VAlign.middle,
        maxWidth: room,
        plate: line,
      );
    }
    pen.frame(plot, colors.chartAxis);
    if (p.peak case final peak? when peak.x >= p.xMin && peak.x <= p.xMax) {
      peakMark(Offset(x(peak.x), y(peak.y)), peak, plot);
    }
    note(p.note, plot, plot.width - 12, Rect.zero);
    yLabels([
      for (final t in yTicks.major) (at: y(t.value), text: t.label),
    ], plot);
    xLabels(
      [for (final t in xTicks.major) (at: x(t.value), text: t.label)],
      plot,
      plot.bottom + 3,
    );
    xTitle(p.xTitle, plot);
    yTitle(plot);
  }

  /// The cumulative Arias energy on the clock, with its three moments and the
  /// duration between the outer two.
  void husid(HusidPanel p) {
    final top = heading() + 6;
    final height = math.max<double>(1, size.height - timeAxisHeight - top);
    final ticks = linearTicks(
      0,
      100,
      maxTicks: maxTicksFor(height, labelHeight * 2.2),
    ).ticks;
    final left = gutter(ticks, 3);
    final plot = Rect.fromLTWH(
      left,
      top,
      math.max(1, size.width - left - 14),
      height,
    );
    final duration = math.max(p.time.durationS, 1e-3);
    double x(double t) =>
        plot.left + t.clamp(0, duration) / duration * plot.width;
    double y(double percent) =>
        plot.bottom - percent.clamp(0, 100) / 100 * plot.height;
    final time = timeAxis(p.time, plot);
    final span = switch (p.span) {
      final span? when span.t1 > span.t0 => span,
      _ => null,
    };

    if (span != null) {
      pen.fill(
        Rect.fromLTRB(x(span.t0), plot.top, x(span.t1), plot.bottom),
        colors.chartWindow,
      );
    }
    levelGrid([for (final t in ticks) y(t.value)], plot, colors.chartGrid);
    uprightGrid(time.axis.ticks.map(time.x), plot, colors.chartGrid);
    if (p.values.length > 1) {
      series(
        plot,
        math.min(p.tS.length, p.values.length),
        (i) => p.values[i].isFinite ? Offset(x(p.tS[i]), y(p.values[i])) : null,
        colors.trace,
        1.5,
      );
    }
    _husidMarks(p.marks, plot, x);
    if (span != null) {
      final x0 = x(span.t0);
      final x1 = x(span.t1);
      final at = plot.bottom - line / 2 - 4;
      final color = colors.mutedForeground;
      final room = plot.width - 8;
      final width = math.min(room, pen.measure(span.label, monoStrong));
      pen
        ..horizontal(x0, x1, at, color)
        ..vertical(x0, at - 3, at + 3, color)
        ..vertical(x1, at - 3, at + 3, color)
        ..text(
          span.label,
          Offset(
            math.max(
              plot.left + 4,
              math.min(plot.right - 4 - width, (x0 + x1) / 2 - width / 2),
            ),
            at - 4,
          ),
          monoStrong,
          color: colors.foreground,
          v: VAlign.bottom,
          maxWidth: room,
          plate: line,
        );
    }
    pen.frame(plot, colors.chartAxis);
    yLabels([for (final t in ticks) (at: y(t.value), text: t.label)], plot);
    yTitle(plot);
    timeLabels(time, plot);
  }

  /// The upright lines of the moments, their labels at the top in up to three
  /// rows.
  void _husidMarks(
    List<({double t, String label})> marks,
    Rect plot,
    double Function(double t) x,
  ) {
    final rows = [
      for (var i = 0; i < 3; i++) <({double left, double right})>[],
    ];
    for (final mark in marks) {
      final at = x(mark.t);
      pen.reference(Offset(at, plot.top), Offset(at, plot.bottom));
      final room = plot.width - 8;
      final width = math.min(room, pen.measure(mark.label, mono));
      final left = at + 4 + width <= plot.right - 4
          ? at + 4
          : math.max(plot.left + 4, at - 4 - width);
      final row = rows.indexWhere(
        (placed) => placed.every(
          (r) => left > r.right + 6 || left + width < r.left - 6,
        ),
      );
      if (row < 0) continue;
      rows[row].add((left: left, right: left + width));
      pen.text(
        mark.label,
        Offset(left, plot.top + 3 + (row + 0.5) * line),
        mono,
        color: colors.foreground,
        v: VAlign.middle,
        maxWidth: room,
        plate: line,
      );
    }
  }

  /// The long-period curve over the classes 1–4.
  void lpgm(LpgmPanel p) {
    final top = heading() + 6;
    final height = math.max<double>(1, size.height - (line * 2 + 4) - top);
    final yTicks = linearTicks(
      0,
      p.yMax,
      maxTicks: maxTicksFor(height, labelHeight * 2.2),
    ).ticks;
    final left = gutter(yTicks, 3);
    final plot = Rect.fromLTWH(
      left,
      top,
      math.max(1, size.width - left - 14),
      height,
    );
    double x(double period) =>
        plot.left + (period - p.pMin) / (p.pMax - p.pMin) * plot.width;
    double y(double value) =>
        plot.bottom - value.clamp(0, p.yMax) / p.yMax * plot.height;
    final xTicks = linearTicks(
      p.pMin,
      p.pMax,
      maxTicks: maxTicksFor(plot.width, 4 * charWidth + tickGap),
    ).ticks;

    bandFills(p.bands, plot, p.yMax, y);
    levelGrid([for (final t in yTicks) y(t.value)], plot, colors.chartGrid);
    uprightGrid([for (final t in xTicks) x(t.value)], plot, colors.chartGrid);
    if (p.periods.length > 1) {
      series(
        plot,
        math.min(p.periods.length, p.sva.length),
        (i) => p.sva[i].isFinite ? Offset(x(p.periods[i]), y(p.sva[i])) : null,
        colors.trace,
        1.5,
      );
    }
    bandMarks(p.bands, p.unit, plot, p.yMax, y, p.peak?.y);
    if (p.peak case final peak?) {
      peakMark(Offset(x(peak.x), y(peak.y)), peak, plot);
    }
    yLabels([for (final t in yTicks) (at: y(t.value), text: t.label)], plot);
    xLabels(
      [for (final t in xTicks) (at: x(t.value), text: t.label)],
      plot,
      plot.bottom + 3,
    );
    xTitle(p.xTitle, plot);
    yTitle(plot);
  }
}

/// A class boundary, or a class that starts at zero (`line` false): where it
/// is, the class it starts (null for the top of the last one) and its value.
typedef _BandMark = ({
  double at,
  bool line,
  double y,
  ClassBand? band,
  String value,
});

/// Where a value of the log axis [lo]–[hi] is between [a] and [b].
double Function(double value) _logScale(
  double lo,
  double hi,
  double a,
  double b,
) {
  final start = math.log(lo);
  final span = math.log(hi) - start;
  return (value) =>
      a + (math.log(math.max(value, lo * 1e-3)) - start) / span * (b - a);
}
