/// Column, coverage, and tick placement for one wave stack.
///
/// Coordinates are logical pixels, origin at the top-left, y downward.
/// Time is UTC epoch seconds. This library does not import Flutter.
library;

/// Gap that must stay clear between two time-axis labels, in logical pixels.
///
/// The desktop axis uses the same 8 px (`AXIS_GAP_PX`).
const double waveAxisLabelGap = 8;

/// How far a time-axis label starts to the right of its tick line.
///
/// The desktop axis uses the same 4 px (`AXIS_LABEL_INSET_PX`).
const double waveAxisLabelInset = 4;

/// Visible window in UTC epoch seconds. [right] is the exclusive end.
final class WaveWindow {
  /// [left] is the earlier edge.
  const WaveWindow({required this.left, required this.right});

  /// Inclusive start, UTC epoch seconds.
  final double left;

  /// Exclusive end, UTC epoch seconds.
  final double right;

  /// [right] minus [left]. Zero when the window has no duration.
  double get span => right - left;

  @override
  bool operator ==(Object other) =>
      other is WaveWindow && other.left == left && other.right == right;

  @override
  int get hashCode => Object.hash(left, right);

  @override
  String toString() => 'WaveWindow($left, $right)';
}

/// Pixel extent of one wave column. [x1] is the start of the next column.
final class WaveColumnX {
  /// Both edges are logical pixels.
  const WaveColumnX(this.x0, this.x1);

  /// Left edge, `(k·dt - left) / span * width`.
  final double x0;

  /// Right edge, one `dt` later.
  final double x1;
}

/// Coverage that paints over a row. Held and awaiting are absent.
enum WaveCoverageKind {
  /// Grey fill. Also used for `unknown`.
  empty,

  /// Red translucent fill.
  failed,

  /// Grey diagonal hatch.
  loading,
}

/// One coverage span mapped onto the plot.
final class WaveCoverageX {
  /// [x1] may lie past the plot; the painter clips.
  const WaveCoverageX({required this.kind, required this.x0, required this.x1});

  /// Which overlay to paint.
  final WaveCoverageKind kind;

  /// Left edge, logical pixels.
  final double x0;

  /// Right edge, logical pixels.
  final double x1;
}

/// One tick before it is placed. [labelWidth] is the measured glyph width.
final class WaveTickInput {
  /// [label] is empty when the tick has no text.
  const WaveTickInput({
    required this.t,
    required this.major,
    required this.label,
    required this.labelWidth,
  });

  /// UTC epoch seconds.
  final double t;

  /// Whether the engine marked the tick major.
  final bool major;

  /// Text to draw. Empty draws a line only.
  final String label;

  /// Width of [label] in logical pixels. Ignored when [label] is empty.
  final double labelWidth;
}

/// A tick that lies inside the plot.
final class WaveTickPlacement {
  /// [showLabel] is false when the text would collide or leave the plot.
  const WaveTickPlacement({
    required this.t,
    required this.x,
    required this.labelX,
    required this.major,
    required this.label,
    required this.showLabel,
  });

  /// UTC epoch seconds.
  final double t;

  /// Tick line, logical pixels from the left of the plot.
  final double x;

  /// Left edge of the label. The line stays at [x] when [showLabel] is false.
  final double labelX;

  /// Whether the engine marked the tick major.
  final bool major;

  /// Label text. Empty when the engine sent none.
  final String label;

  /// Whether the label fits without covering another label or the right edge.
  final bool showLabel;
}

/// The window the painter should show.
///
/// Live: the right edge is [frameNow] plus [elapsedS], and the left edge is
/// one [spanS] earlier. Fixed: the right edge is [fixedT1] (or [frameT1]
/// when [fixedT1] is absent) and [elapsedS] is ignored.
WaveWindow waveWindow({
  required bool live,
  required double spanS,
  double? fixedT1,
  double? frameNow,
  double? frameT1,
  double elapsedS = 0,
}) {
  final span = spanS.isFinite && spanS > 0 ? spanS : 0.0;
  final elapsed = elapsedS.isFinite && elapsedS > 0 ? elapsedS : 0.0;
  final double right;
  if (live && frameNow != null && frameNow.isFinite) {
    right = frameNow + elapsed;
  } else if (fixedT1 != null && fixedT1.isFinite) {
    right = fixedT1;
  } else if (frameT1 != null && frameT1.isFinite) {
    right = frameT1;
  } else if (frameNow != null && frameNow.isFinite) {
    right = frameNow;
  } else {
    right = 0;
  }
  return WaveWindow(left: right - span, right: right);
}

/// Logical x of epoch [t] when [anchor] sits on the right edge.
///
/// Extrapolation zero places [anchor] at [width]. A later scroll subtracts
/// [snapShiftPx] from this x instead of rebuilding the column buffer.
double anchorX({
  required double t,
  required double anchor,
  required double span,
  required double width,
}) {
  if (!(span > 0) || !(width > 0) || !t.isFinite || !anchor.isFinite) {
    return double.nan;
  }
  return width + ((t - anchor) / span) * width;
}

/// [elapsedS] turned into logical pixels and snapped to a device pixel.
///
/// `shift = elapsed / span * width`, then `(shift * dpr).round() / dpr`.
/// A non-positive span or width, a non-positive [devicePixelRatio], or a
/// non-finite elapsed time returns 0.
double snapShiftPx({
  required double elapsedS,
  required double spanS,
  required double width,
  required double devicePixelRatio,
}) {
  if (!(spanS > 0) ||
      !(width > 0) ||
      !(devicePixelRatio > 0) ||
      !elapsedS.isFinite ||
      !width.isFinite ||
      !devicePixelRatio.isFinite) {
    return 0;
  }
  final shift = elapsedS / spanS * width;
  if (!shift.isFinite) {
    return 0;
  }
  final snapped = (shift * devicePixelRatio).roundToDouble() / devicePixelRatio;
  if (!snapped.isFinite) {
    return 0;
  }
  return snapped;
}

/// Whether a tick label can be drawn without covering the previous one.
bool tickLabelFits({
  required String label,
  required double labelWidth,
  required double labelX,
  required double plotWidth,
  required double occupiedUntil,
  required double minGap,
}) {
  return label.isNotEmpty &&
      labelWidth > 0 &&
      labelWidth.isFinite &&
      labelX.isFinite &&
      labelX + labelWidth <= plotWidth + 1e-6 &&
      labelX >= occupiedUntil + minGap;
}

/// [left] moved onto the nearest whole device pixel.
///
/// Cached columns then keep one subpixel phase while the window scrolls.
/// A non-positive [span] or [devicePx], or a non-finite [left], is returned
/// unchanged. [devicePx] is the plot width in device pixels.
double snapLeft(double left, double span, double devicePx) {
  if (!(span > 0) || !(devicePx > 0) || !left.isFinite) {
    return left;
  }
  final secondsPerPixel = span / devicePx;
  final snapped = (left / secondsPerPixel).roundToDouble() * secondsPerPixel;
  if (!snapped.isFinite) {
    return left;
  }
  return snapped;
}

/// Pixel range of column [k], or null when the sample must not be drawn.
///
/// Column [k] covers `[k·dt, (k+1)·dt)`. A non-finite [lo] or [hi] is an
/// empty column and is omitted. [left] is the window start in epoch seconds;
/// pass [snapLeft] when the columns should scroll rigidly.
WaveColumnX? columnX({
  required int k,
  required double dt,
  required double left,
  required double span,
  required double width,
  required double lo,
  required double hi,
}) {
  if (!lo.isFinite || !hi.isFinite) {
    return null;
  }
  if (!(dt > 0) || !(span > 0) || !(width > 0) || !left.isFinite) {
    return null;
  }
  final x0 = ((k * dt - left) / span) * width;
  final x1 = x0 + (dt / span) * width;
  if (!x0.isFinite || !x1.isFinite) {
    return null;
  }
  return WaveColumnX(x0, x1);
}

/// Maps [value] onto the row.
///
/// [yMin] sits on [bottom] and [yMax] sits on [top] (y grows downward).
/// A range of 1e-12 or less, or a non-finite [value], returns the midline
/// so the mapping never divides by zero.
double valueY({
  required double value,
  required double yMin,
  required double yMax,
  required double top,
  required double bottom,
}) {
  final range = yMax - yMin;
  if (!value.isFinite || !range.isFinite || range.abs() <= 1e-12) {
    return (top + bottom) / 2;
  }
  final t = (value - yMin) / range;
  return bottom + (top - bottom) * t;
}

/// Overlay for [state], or null when the span draws nothing.
///
/// `held` and `awaiting` draw nothing: awaiting is the ordinary delay inside
/// 180 s, and the row stays unmarked. `unknown` and any other name use
/// [WaveCoverageKind.empty].
WaveCoverageKind? coverageKindOf(String state) {
  switch (state) {
    case 'held':
    case 'awaiting':
      return null;
    case 'failed':
      return WaveCoverageKind.failed;
    case 'loading':
      return WaveCoverageKind.loading;
    default:
      return WaveCoverageKind.empty;
  }
}

/// Maps a coverage span onto the plot, or null when it draws nothing.
WaveCoverageX? coverageX({
  required String state,
  required double t0,
  required double t1,
  required double left,
  required double span,
  required double width,
}) {
  final kind = coverageKindOf(state);
  if (kind == null) {
    return null;
  }
  if (!(span > 0) ||
      !(width > 0) ||
      !left.isFinite ||
      !t0.isFinite ||
      !t1.isFinite) {
    return null;
  }
  final x0 = ((t0 - left) / span) * width;
  final x1 = ((t1 - left) / span) * width;
  if (!x0.isFinite || !x1.isFinite) {
    return null;
  }
  return WaveCoverageX(kind: kind, x0: x0, x1: x1);
}

/// Station code and component from a SEED label.
///
/// `TW.NACB..BHZ` and `TW.NACB.00.BHZ` both become `NACB BHZ`. The location
/// is dropped. A label with fewer than two dot-separated fields is returned
/// unchanged.
String rowShortLabel(String label) {
  final parts = label.split('.');
  if (parts.length < 2) {
    return label;
  }
  final station = parts[1].isEmpty ? label : parts[1];
  final channel = parts.last;
  if (channel.isEmpty) {
    return station;
  }
  return '$station $channel';
}

/// Places [ticks] on a plot [plotWidth] logical pixels wide.
///
/// Ticks outside `[left, right]` are omitted. Labels are considered from
/// left to right. A label that would cover the previous kept label, given
/// [minGap] and that label's [WaveTickInput.labelWidth], or that would run
/// past the right edge, keeps its tick line and hides its text.
List<WaveTickPlacement> placeWaveTicks({
  required List<WaveTickInput> ticks,
  required double left,
  required double right,
  required double plotWidth,
  required double minGap,
  double labelInset = waveAxisLabelInset,
}) {
  final span = right - left;
  if (!(span > 0) || !plotWidth.isFinite || plotWidth <= 0) {
    return const [];
  }
  final placed = <_PlacedTick>[];
  for (var i = 0; i < ticks.length; i++) {
    final tick = ticks[i];
    if (!tick.t.isFinite) {
      continue;
    }
    final x = ((tick.t - left) / span) * plotWidth;
    if (!x.isFinite || x < 0 || x > plotWidth) {
      continue;
    }
    placed.add(_PlacedTick(tick, x, i));
  }
  placed.sort((a, b) {
    final byX = a.x.compareTo(b.x);
    if (byX != 0) {
      return byX;
    }
    return a.index.compareTo(b.index);
  });

  var occupiedUntil = double.negativeInfinity;
  final out = <WaveTickPlacement>[];
  for (final item in placed) {
    final text = item.tick.label;
    final labelX = item.x + labelInset;
    final width = text.isEmpty || !item.tick.labelWidth.isFinite
        ? 0.0
        : item.tick.labelWidth;
    final fits = tickLabelFits(
      label: text,
      labelWidth: width,
      labelX: labelX,
      plotWidth: plotWidth,
      occupiedUntil: occupiedUntil,
      minGap: minGap,
    );
    if (fits) {
      occupiedUntil = labelX + width;
    }
    out.add(
      WaveTickPlacement(
        t: item.tick.t,
        x: item.x,
        labelX: labelX,
        major: item.tick.major,
        label: text,
        showLabel: fits,
      ),
    );
  }
  return out;
}

final class _PlacedTick {
  _PlacedTick(this.tick, this.x, this.index);

  final WaveTickInput tick;
  final double x;
  final int index;
}
