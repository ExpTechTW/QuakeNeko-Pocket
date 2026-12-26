/// A spectrogram row's frequency axis and its readout.
library;

import 'dart:math' as math;

import 'package:quakeneko_pocket/core/display/chart_axis.dart';
import 'package:quakeneko_pocket/core/display/spectro_palette.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';

/// Frequency and power under the finger. [fraction] is 0 at the foot of the
/// row and 1 at the top. The power is null outside the grid and on a cell
/// without a value.
({double hz, double? db}) spectroCell(
  QnfrRow row,
  double time,
  double fraction,
) {
  final grid = row.grid!;
  final hz = grid.fMin + fraction * (grid.fMax - grid.fMin);
  final nyquist = grid.fNyq > 0 ? grid.fNyq : grid.fMax;
  if (!(grid.dt > 0) ||
      grid.cols < 1 ||
      grid.bins < 1 ||
      !(grid.fMax > grid.fMin) ||
      !(nyquist > 0) ||
      !time.isFinite) {
    return (hz: hz, db: null);
  }
  final column = ((time - grid.k0 * grid.dt) / grid.dt).floor();
  if (column < 0 || column >= grid.cols) return (hz: hz, db: null);
  // The lowest bin is 1 · df: the one at 0 Hz is not sent.
  final bin = ((hz * grid.bins) / nyquist).round() - 1;
  final at = column * grid.bins + bin.clamp(0, grid.bins - 1);
  final db = at < row.samples.length ? row.samples[at] : double.nan;
  return (hz: hz, db: db.isFinite ? db : null);
}

/// Where a spectrogram row's frequency axis goes.
typedef SpectroAxis = ({
  /// The rotated title fits the row; else the top tick carries `Hz`.
  bool hasTitle,
  List<PlacedY> places,

  /// The left edge of the tick labels.
  double labelLeft,

  /// How far the axis reaches into the plot.
  double width,
});

const double _titleLeft = 2;
const double _titleGap = 4;

/// The frequency axis on a row of [rowPx]: the title when it fits along the
/// row, and the tick labels through the collision filter.
///
/// The highest frequency comes first, then on a filtered row the lower edge of
/// the passband, then the rest from the top, so both edges stay when the row
/// is crowded.
SpectroAxis spectroAxis(
  QnfrGrid grid, {
  required double rowPx,
  required String title,
  required double charPx,
  required double labelPx,
}) {
  // A grid still without its first cells has no ticks: nothing to title.
  final hasTitle =
      grid.freqTicks.isNotEmpty &&
      title.isNotEmpty &&
      rowPx >= labelWidthPx(title, charPx) + 16;
  final places = _freqPlaces(
    grid,
    rowPx: rowPx,
    labelPx: labelPx,
    unitOnTop: !hasTitle,
  );
  final labelLeft = hasTitle
      ? (_titleLeft + labelPx + _titleGap).ceilToDouble()
      : 4.0;
  final widest = places.fold(
    0.0,
    (width, place) => math.max(width, labelWidthPx(place.text, charPx)),
  );
  return (
    hasTitle: hasTitle,
    places: places,
    labelLeft: labelLeft,
    width: labelLeft + (widest > 0 ? widest + 4 : 0),
  );
}

List<PlacedY> _freqPlaces(
  QnfrGrid grid, {
  required double rowPx,
  required double labelPx,
  required bool unitOnTop,
}) {
  final low = grid.fMin > 0 ? grid.fMin : 0.0;
  final span = grid.fMax - low;
  if (!(span > 0) || !(labelPx > 0) || rowPx < labelPx) return const [];
  final slack = 1e-6 * math.max(grid.fMax, 1);
  final ranked = [
    for (final tick in grid.freqTicks)
      if (tick.f.isFinite &&
          tick.f >= low - slack &&
          tick.f <= grid.fMax + slack)
        tick,
  ]..sort((a, b) => b.f.compareTo(a.f));
  final order = low > 0 && ranked.length >= 2
      ? [ranked.first, ranked.last, ...ranked.sublist(1, ranked.length - 1)]
      : ranked;
  final kept = placeVerticalRanked(
    [
      for (final tick in order)
        (y: (1 - (tick.f - low) / span) * rowPx, text: tick.label),
    ],
    top: 0,
    bottom: rowPx,
    height: labelPx,
  );
  return [
    for (final (index, place) in kept.indexed)
      unitOnTop && index == 0
          ? (text: '${place.text} Hz', y: place.y, center: place.center)
          : place,
  ];
}

/// How many lines of text [linePx] high fit in the colour bar of a row of
/// [rowPx]: three show the top, `dB` and the bottom, two the top and the
/// bottom, and fewer the bar alone.
int colourBarLines(double rowPx, double linePx) =>
    rowPx > 0 && linePx > 0 ? math.max(0, (rowPx - 12) ~/ linePx) : 0;
