/// Where a plot of one quantity against another puts its curve, its ticks and
/// its labels: a spectrum, a noise curve, a particle motion.
///
/// Pure functions of the box and the type size. The painter of the curve, the
/// grid under it and the labels around it all read the same layout, and so
/// does the readout under a finger.
library;

import 'dart:math' as math;
import 'dart:ui';

import 'package:quakeneko_pocket/core/display/chart_axis.dart';

/// What kind of plot it is.
enum XyPlotKind {
  /// A quantity over frequency, as wide as its box.
  spectra,

  /// Two components against each other, in a square: they share one scale.
  particle,
}

/// Spectra whose labelled plot would be shorter than this put their x tick
/// labels on the axis title's line.
const double spectraPlotMinPx = 24;

/// Particle squares smaller than this label only the outermost ticks.
const double particleTickMinPx = 100;

/// Particle squares smaller than this give their x tick labels the line under
/// the square and put the x title beside it.
const double particleMinSidePx = 40;

/// Room left of a particle square that holds the title and metadata as a
/// block.
const double metaSidePx = 150;

/// The ranges of the two axes.
typedef XyScale = ({
  double xMin,
  double xMax,
  double yMin,
  double yMax,
  bool xLog,
});

/// The type sizes a layout is built from: one [line] of small text, the
/// advance of one monospaced character, and a tick label's height.
typedef XyMetrics = ({double line, double charWidth, double labelHeight});

/// The metrics of a small type size.
XyMetrics xyMetrics(double micro) {
  final size = micro > 0 ? micro : 10.0;
  return (
    line: (size * 1.4).ceilToDouble(),
    charWidth: size * monoCharEm,
    labelHeight: (size * 1.2).ceilToDouble(),
  );
}

/// Where a plot goes and how its axes are labelled.
class XyLayout {
  const XyLayout._({
    required this.kind,
    required this.rect,
    required this.metrics,
    this.endsOnly = true,
    this.compact = true,
    this.metaBeside = false,
  });

  /// The layout of a box of [size] with small type of [micro].
  ///
  /// A spectrum spans the box inside a gutter for its labels, under a header
  /// line and over the frequency labels and the x title. A particle motion is
  /// a centred square with the y title above it; its metadata goes left of the
  /// square where there is room, else on a header line.
  factory XyLayout.of(XyPlotKind kind, Size size, double micro) {
    final m = xyMetrics(micro);
    if (!(size.width > 0) || !(size.height > 0)) {
      return XyLayout._(kind: kind, rect: Rect.zero, metrics: m);
    }
    return switch (kind) {
      XyPlotKind.particle => XyLayout._particle(size, m),
      XyPlotKind.spectra => XyLayout._spectra(size, m),
    };
  }

  factory XyLayout._particle(Size size, XyMetrics m) {
    final gutter = _particleGutter(m);
    final titleTop = m.line + 6;
    final bottom = 2 * m.line + 4;
    Rect square(double top, double bottom) {
      final room = math.max(0, size.height - top - bottom).toDouble();
      final side = math.max(0, math.min(room, size.width - 2 * gutter));
      return Rect.fromLTWH(
        (size.width - side) / 2,
        top + (room - side) / 2,
        side.toDouble(),
        side.toDouble(),
      );
    }

    final first = square(titleTop, bottom);
    final beside = (size.width - first.width) / 2 - gutter - 12 >= metaSidePx;
    final top = beside ? titleTop : titleTop + m.line;
    final labelled = square(top, bottom);
    if (labelled.width >= particleMinSidePx) {
      return XyLayout._(
        kind: XyPlotKind.particle,
        rect: labelled,
        metrics: m,
        endsOnly: labelled.width < particleTickMinPx,
        compact: false,
        metaBeside: beside,
      );
    }
    return XyLayout._(
      kind: XyPlotKind.particle,
      rect: square(top - 2, m.line + 4),
      metrics: m,
      metaBeside: beside,
    );
  }

  factory XyLayout._spectra(Size size, XyMetrics m) {
    // Five characters: `−120`.
    final left = math.max(44, (10 + 5 * m.charWidth).ceil()).toDouble();
    final width = math.max(0, size.width - left - 12).toDouble();
    final top = m.line + 6;
    final height = size.height - top - (2 * m.line + 4);
    if (height >= spectraPlotMinPx) {
      return XyLayout._(
        kind: XyPlotKind.spectra,
        rect: Rect.fromLTWH(left, top, width, height),
        metrics: m,
        endsOnly: false,
        compact: false,
      );
    }
    final short = m.line + 4;
    return XyLayout._(
      kind: XyPlotKind.spectra,
      rect: Rect.fromLTWH(
        left,
        short,
        width,
        math.max(0, size.height - short - (m.line + 2)),
      ),
      metrics: m,
    );
  }

  /// Room each side of a particle square for labels such as `−7500`.
  static double _particleGutter(XyMetrics m) =>
      (10 + 6 * m.charWidth).ceilToDouble();

  /// The kind of plot.
  final XyPlotKind kind;

  /// The plot, inside the box.
  final Rect rect;

  /// The type sizes.
  final XyMetrics metrics;

  /// Whether only the outermost ticks are labelled, for a short axis.
  final bool endsOnly;

  /// Too short for a row of x tick labels and an x title under the plot.
  final bool compact;

  /// Whether the metadata is a block left of a particle square, not a line at
  /// the top.
  final bool metaBeside;

  bool get _empty => !(rect.width > 0) || !(rect.height > 0);

  double get _gutter => _particleGutter(metrics);
}

double _log10(double value) => math.log(value) / math.ln10;

/// 0 at the left end of the x axis, 1 at the right; null for a value without a
/// place on it.
double? xFraction(double value, XyScale scale) {
  if (scale.xLog) {
    if (!(value > 0) || !(scale.xMin > 0) || !(scale.xMax > scale.xMin)) {
      return null;
    }
    final start = _log10(scale.xMin);
    return (_log10(value) - start) / (_log10(scale.xMax) - start);
  }
  final span = scale.xMax - scale.xMin;
  return value.isFinite && span > 0 ? (value - scale.xMin) / span : null;
}

/// 0 at the bottom of the y axis, 1 at the top.
double? yFraction(double value, XyScale scale) {
  final span = scale.yMax - scale.yMin;
  return value.isFinite && span.abs() > 0 ? (value - scale.yMin) / span : null;
}

/// Where the point is in the box, or null when it has no place on the axes.
Offset? xyToPixel(double x, double y, Rect rect, XyScale scale) {
  final fx = xFraction(x, scale);
  final fy = yFraction(y, scale);
  if (fx == null || fy == null) return null;
  return Offset(rect.left + fx * rect.width, rect.top + (1 - fy) * rect.height);
}

/// The values under a finger at [local] in the box; null outside the plot.
({double x, double y})? xyAt(Offset local, Rect rect, XyScale scale) {
  if (!(rect.width > 0) || !(rect.height > 0)) return null;
  final fx = (local.dx - rect.left) / rect.width;
  final fromTop = (local.dy - rect.top) / rect.height;
  if (fx < 0 || fx > 1 || fromTop < 0 || fromTop > 1) return null;
  final x = scale.xLog
      ? math
            .pow(
              10,
              _log10(scale.xMin) +
                  fx * (_log10(scale.xMax) - _log10(scale.xMin)),
            )
            .toDouble()
      : scale.xMin + fx * (scale.xMax - scale.xMin);
  final y = scale.yMin + (1 - fromTop) * (scale.yMax - scale.yMin);
  return x.isFinite && y.isFinite ? (x: x, y: y) : null;
}

/// The ticks of a plot: the labelled ones, and the log axis' minor lines.
typedef XyTicks = ({List<Tick> x, List<double> xMinor, List<Tick> y});

/// Ticks from the rules every chart shares.
///
/// A log axis has its decades, with 2 and 5 where there is room; a particle
/// motion has the same ticks on both axes.
XyTicks xyTicks(XyScale scale, XyLayout layout) {
  if (layout._empty) return (x: const [], xMinor: const [], y: const []);
  final m = layout.metrics;
  final rect = layout.rect;
  // At least three, so that a short axis whose labels shrink to its two ends
  // still has two ends to label.
  int most(double length, double spacing) =>
      math.max(3, maxTicksFor(length, spacing));
  if (layout.kind == XyPlotKind.particle) {
    final spacing = math.max(6 * m.charWidth + tickGap, m.labelHeight * 2.2);
    final ticks = linearTicks(
      scale.xMin,
      scale.xMax,
      maxTicks: most(rect.width, spacing),
    ).ticks;
    return (x: ticks, xMinor: const [], y: ticks);
  }
  final y = linearTicks(
    scale.yMin,
    scale.yMax,
    maxTicks: most(rect.height, m.labelHeight * 2.2),
  ).ticks;
  if (scale.xLog) {
    final log = logTicks(
      scale.xMin,
      scale.xMax,
      rect.width,
      4 * m.charWidth + tickGap,
    );
    return (x: log.major, xMinor: log.minor, y: y);
  }
  final x = linearTicks(
    scale.xMin,
    scale.xMax,
    maxTicks: maxTicksFor(rect.width, 6 * m.charWidth + tickGap),
  ).ticks;
  return (x: x, xMinor: const [], y: y);
}

/// The lowest and the highest, so that a short axis still says its range.
List<Tick> _ends(List<Tick> ticks) =>
    ticks.length <= 2 ? ticks : [ticks.first, ticks.last];

/// How a tick label hangs on its anchor.
enum TickAnchor {
  /// Starts at it.
  start,

  /// Is centred on it.
  middle,

  /// Ends at it.
  end,
}

/// A tick label: [at] is its anchor; its top for an x label, its middle for a
/// y label.
typedef TickLabel = ({String text, Offset at, TickAnchor anchor});

bool _onAxis(double? fraction) =>
    fraction != null && fraction >= -1e-6 && fraction <= 1 + 1e-6;

/// The x tick labels that are drawn, under the plot of a box [width] wide.
List<TickLabel> xTickLabels(
  XyTicks ticks,
  XyLayout layout,
  XyScale scale,
  double width,
) {
  if (layout._empty) return const [];
  final rect = layout.rect;
  final m = layout.metrics;
  // A particle square's labels may spread into the gutters beside it; a
  // spectrum's stay clear of the labels of its y axis.
  final reach = layout.kind == XyPlotKind.particle ? layout._gutter : 2.0;
  final top = rect.bottom + (layout.compact ? 2 : 3);
  return [
    for (final label in placeHorizontal(
      [
        for (final tick in layout.endsOnly ? _ends(ticks.x) : ticks.x)
          if (xFraction(tick.value, scale) case final fraction?
              when _onAxis(fraction))
            (x: rect.left + fraction * rect.width, text: tick.label),
      ],
      left: math.max(0, rect.left - reach),
      right: math.min(width, rect.right + reach),
      charWidth: m.charWidth,
    ))
      (
        text: label.text,
        at: Offset(label.x, top),
        anchor: (label.left - label.x).abs() < 0.5
            ? TickAnchor.start
            : (label.left + label.text.length * m.charWidth - label.x).abs() <
                  0.5
            ? TickAnchor.end
            : TickAnchor.middle,
      ),
  ];
}

/// The y tick labels that are drawn, ending just left of the plot.
List<TickLabel> yTickLabels(XyTicks ticks, XyLayout layout, XyScale scale) {
  if (layout._empty) return const [];
  final rect = layout.rect;
  final m = layout.metrics;
  final height = m.labelHeight;
  final items = [
    for (final tick in layout.endsOnly ? _ends(ticks.y) : ticks.y)
      if (yFraction(tick.value, scale) case final fraction?
          when _onAxis(fraction))
        (y: rect.top + (1 - fraction) * rect.height, text: tick.label),
  ];
  // A spectrum's labels may reach a little past the plot; a particle square's
  // and a compact spectrum's stay inside its height, clear of the titles above
  // and the labels below.
  final overhang = layout.kind == XyPlotKind.particle || layout.compact
      ? 0.0
      : 3.0;
  final top = rect.top - overhang;
  final bottom = rect.bottom + overhang;
  TickLabel mark(String text, double center) =>
      (text: text, at: Offset(rect.left - 4, center), anchor: TickAnchor.end);
  final placed = placeVertical(items, top: top, bottom: bottom, height: height);
  final fitting = [for (final item in placed) mark(item.text, item.center)];
  if (!layout.endsOnly || items.length != 2 || placed.length == 2) {
    return fitting;
  }
  // Two end labels too tall for the plot: the upper one keeps its place and
  // the lower one hangs below its tick, at most a label's height away. A
  // compact spectrum has the gutter of its x label line for it.
  final (upper, lower) = items[0].y <= items[1].y
      ? (items[0], items[1])
      : (items[1], items[0]);
  final room = layout.kind == XyPlotKind.spectra && layout.compact
      ? rect.bottom + m.line
      : bottom;
  final high = math.min(
    bottom - height / 2,
    math.max(top + height / 2, upper.y),
  );
  final low = math.max(lower.y, high + height + 2);
  if (low - lower.y > height || low + height / 2 > room) return fitting;
  return [mark(upper.text, high), mark(lower.text, low)];
}

/// Where the titles go, in the box.
///
/// [y] is the y title's top left corner; on a spectrum it opens the header
/// line. [x] is the x title's anchor: its top centre, or with [xBeside] its
/// top left corner beside a compact particle square. [header] is the header
/// line's top where there is one, [side] the block left of a particle square.
typedef XyTitlePlaces = ({
  Offset y,
  Offset x,
  bool xBeside,
  double xMaxWidth,
  double? header,
  Rect? side,
});

/// Where the titles of a box of [size] go.
XyTitlePlaces xyTitlePlaces(XyLayout layout, Size size) {
  final rect = layout.rect;
  final m = layout.metrics;
  if (layout.kind == XyPlotKind.spectra) {
    return (
      y: const Offset(4, 2),
      x: Offset(
        rect.center.dx,
        layout.compact ? rect.bottom + 2 : rect.bottom + 3 + m.line,
      ),
      xBeside: false,
      xMaxWidth: math.max(0, rect.width - 12 * m.charWidth),
      header: 2,
      side: null,
    );
  }
  final gutter = layout._gutter;
  final beside = rect.right + gutter / 2;
  final titleTop = rect.top - m.line - 2;
  final sideTop = math.max(2, titleTop).toDouble();
  return (
    y: Offset(rect.left, titleTop),
    x: layout.compact
        ? Offset(beside, rect.center.dy - m.line / 2)
        : Offset(rect.center.dx, rect.bottom + 3 + m.line),
    xBeside: layout.compact,
    xMaxWidth: layout.compact
        ? math.max(0, size.width - beside - 4)
        : rect.width + gutter,
    header: layout.metaBeside ? null : 2,
    side: layout.metaBeside
        ? Rect.fromLTWH(
            8,
            sideTop,
            math.max(0, rect.left - gutter - 16),
            math.max(0, size.height - sideTop),
          )
        : null,
  );
}

/// The value at [x] of the line through [points] (`x, y` pairs, x ascending),
/// straight between them, in log x when [xLog]; null outside it.
double? polylineAt(List<double> points, double x, {required bool xLog}) {
  final count = points.length ~/ 2;
  if (count < 1 || !x.isFinite) return null;
  double px(int i) => points[i * 2];
  double py(int i) => points[i * 2 + 1];
  if (!(x >= px(0) && x <= px(count - 1))) return null;
  var low = 0;
  var high = count - 1;
  while (high - low > 1) {
    final middle = (low + high) >> 1;
    if (px(middle) <= x) {
      low = middle;
    } else {
      high = middle;
    }
  }
  if (high == low || px(high) == px(low)) {
    return py(low).isFinite ? py(low) : null;
  }
  double map(double v) => xLog ? _log10(v) : v;
  final f = (map(x) - map(px(low))) / (map(px(high)) - map(px(low)));
  final y = py(low) + f * (py(high) - py(low));
  return y.isFinite ? y : null;
}

/// The lines of a plot as fractions of it, 0 at the left or the bottom.
///
/// The `axis` lines are the frame's own, and a particle plot's zero lines.
typedef XyGridLines = ({
  List<double> minorX,
  List<double> majorX,
  List<double> majorY,
  List<double> axisX,
  List<double> axisY,
});

/// Where the grid of a plot goes.
XyGridLines xyGridLines(XyScale scale, XyLayout layout) {
  final ticks = xyTicks(scale, layout);
  List<double> inner(Iterable<double?> fractions) => [
    for (final f in fractions)
      if (f != null && f > 1e-3 && f < 1 - 1e-3) f,
  ];
  final zero = layout.kind == XyPlotKind.particle;
  return (
    minorX: inner(ticks.xMinor.map((v) => xFraction(v, scale))),
    majorX: inner(ticks.x.map((tick) => xFraction(tick.value, scale))),
    majorY: inner(ticks.y.map((tick) => yFraction(tick.value, scale))),
    axisX: [
      0,
      1,
      if (zero) ...inner([xFraction(0, scale)]),
    ],
    axisY: [
      0,
      1,
      if (zero) ...inner([yFraction(0, scale)]),
    ],
  );
}

/// A label on a plate inside the plot.
typedef XyLabel = ({String text, Rect box});

/// A one-line monospaced label's plate: 3 px each side of the text.
Size _plate(String text, XyMetrics m) =>
    Size(text.length * m.charWidth + 6, m.line);

bool _overlaps(Rect a, Rect b) {
  final both = a.intersect(b);
  return both.width > 0 && both.height > 0;
}

bool _inside(Rect box, Rect rect) =>
    box.left >= rect.left + 1 &&
    box.top >= rect.top + 1 &&
    box.right <= rect.right - 1 &&
    box.bottom <= rect.bottom - 1;

/// The first of [candidates] inside [rect] that covers none of [taken].
Rect? freeBox(Iterable<Rect> candidates, Iterable<Rect> taken, Rect rect) {
  for (final box in candidates) {
    if (_inside(box, rect) && !taken.any((other) => _overlaps(box, other))) {
      return box;
    }
  }
  return null;
}

/// A reference curve and its name at its end.
typedef ReferenceMark = ({String name, List<Offset> path, XyLabel? label});

/// What a spectrum draws over its curve.
typedef SpectraMarks = ({
  List<ReferenceMark> references,
  ({Offset at, XyLabel? label})? peak,
});

/// The reference curves of a spectrum and its peak, with [peakText] beside it.
///
/// Each curve is named at its right-hand end, above the line for the uppermost
/// and below it for the others, so the spectrum between them stays clear. A
/// name that leaves the peak no room gives way to it.
SpectraMarks spectraMarks(
  XyScale scale,
  XyLayout layout, {
  Iterable<({String name, List<(double, double)> points})> references =
      const [],
  (double, double)? peak,
  String peakText = '',
}) {
  if (layout._empty) return (references: const [], peak: null);
  final rect = layout.rect;
  final m = layout.metrics;
  final paths = [
    for (final curve in references)
      if ([for (final (x, y) in curve.points) ?xyToPixel(x, y, rect, scale)]
          case final path when path.length >= 2)
        (name: curve.name, path: path),
  ];
  var highest = 0;
  for (final (index, item) in paths.indexed) {
    if (item.path.last.dy < paths[highest].path.last.dy) highest = index;
  }
  final marks = <ReferenceMark>[];
  Iterable<Rect> names() => marks.map((mark) => mark.label?.box).nonNulls;
  for (final (index, item) in paths.indexed) {
    final end = item.path.last;
    final size = _plate(item.name, m);
    final left = end.dx + 4 + size.width <= rect.right - 1
        ? end.dx + 4
        : end.dx - 4 - size.width;
    final above = Offset(left, end.dy - 2 - size.height) & size;
    final below = Offset(left, end.dy + 2) & size;
    final box = freeBox(
      index == highest ? [above, below] : [below, above],
      names(),
      rect,
    );
    marks.add((
      name: item.name,
      path: item.path,
      label: box == null ? null : (text: item.name, box: box),
    ));
  }
  final at = peak == null ? null : xyToPixel(peak.$1, peak.$2, rect, scale);
  if (at == null || peakText.isEmpty) {
    return (references: marks, peak: at == null ? null : (at: at, label: null));
  }
  final size = _plate(peakText, m);
  final before = at.dx - 9 - size.width;
  final after = at.dx + 9;
  final sides = at.dx > rect.center.dx ? [before, after] : [after, before];
  final over = at.dy - 6 - size.height;
  final under = at.dy + 6;
  final candidates = [
    for (final top in [
      ...at.dy < rect.center.dy ? [over, under] : [under, over],
      at.dy - size.height / 2,
    ])
      for (final left in sides) Offset(left, top) & size,
  ];
  final free = freeBox(candidates, names(), rect);
  if (free != null) {
    return (
      references: marks,
      peak: (at: at, label: (text: peakText, box: free)),
    );
  }
  // Nowhere clear of the names: the peak keeps its first place that fits the
  // plot, and the names under it give way.
  final fallback = freeBox(candidates, const [], rect);
  if (fallback == null) return (references: marks, peak: (at: at, label: null));
  return (
    references: [
      for (final mark in marks)
        if (mark.label case final label? when _overlaps(label.box, fallback))
          (name: mark.name, path: mark.path, label: null)
        else
          mark,
    ],
    peak: (at: at, label: (text: peakText, box: fallback)),
  );
}

/// What a particle motion draws over its curve: the first and the last point,
/// which give the direction of time, and the back azimuth of the event as a
/// line through the origin, named at the end that points to the epicentre.
typedef ParticleMarks = ({
  Offset? start,
  Offset? end,
  ({Offset from, Offset to, XyLabel? label})? backAzimuth,
});

/// The marks of a trajectory of [count] `east, north` pairs in [samples], and
/// of the back azimuth [bazDeg], degrees clockwise from north.
ParticleMarks particleMarks(
  XyScale scale,
  XyLayout layout,
  List<double> samples,
  int count, {
  double? bazDeg,
  String bazText = '',
}) {
  if (layout._empty) return (start: null, end: null, backAzimuth: null);
  final rect = layout.rect;
  final points = math.min(count, samples.length ~/ 2);
  Offset? point(int i) =>
      xyToPixel(samples[i * 2], samples[i * 2 + 1], rect, scale);
  final start = points >= 1 ? point(0) : null;
  final end = points >= 2 ? point(points - 1) : null;
  final centre = xyToPixel(0, 0, rect, scale);
  if (bazDeg == null || !bazDeg.isFinite || centre == null) {
    return (start: start, end: end, backAzimuth: null);
  }
  final theta = bazDeg * math.pi / 180;
  final way = Offset(math.sin(theta), -math.cos(theta));
  final reach = way * (rect.width / 2 / math.max(way.dx.abs(), way.dy.abs()));
  final to = centre + reach;
  final size = _plate(bazText, layout.metrics);
  // Back from the edge along the line by half the plate's diagonal, then held
  // inside the square.
  final middle = to - way * (Offset(size.width, size.height).distance / 2 + 4);
  final box =
      Offset(
        math.min(
          rect.right - 2 - size.width,
          math.max(rect.left + 2, middle.dx - size.width / 2),
        ),
        math.min(
          rect.bottom - 2 - size.height,
          math.max(rect.top + 2, middle.dy - size.height / 2),
        ),
      ) &
      size;
  return (
    start: start,
    end: end,
    backAzimuth: (
      from: centre - reach,
      to: to,
      label: bazText.isNotEmpty && _inside(box, rect)
          ? (text: bazText, box: box)
          : null,
    ),
  );
}
