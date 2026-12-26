/// A wave row's amplitude axis: the unit beside the scale in the label column,
/// and the limits and zero as labels at the right edge of the plot.
///
/// The engine's samples are drawn as they are, so the unit is counts, filtered
/// or not: no response is removed in the wave pane.
library;

import 'package:quakeneko_pocket/core/display/chart_axis.dart';
import 'package:quakeneko_pocket/core/display/row_format.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';

/// A row at least this tall shows its limits and zero at the right edge.
const double amplitudeLabelMinPx = 60;

/// Whether the row plots samples against time.
bool isTimeSeries(QnfrRow row) =>
    row.mode == QnfrMode.columns || row.mode == QnfrMode.polyline;

/// Where [value] is drawn, from the top of the row; null off the row.
double? valueY(
  QnfrRow row,
  double value, {
  required double rowPx,
  required double insetPx,
}) {
  final QnfrRow(:yMin, :yMax) = row;
  if (!yMin.isFinite ||
      !yMax.isFinite ||
      !(yMax > yMin) ||
      !(rowPx > 0) ||
      value < yMin ||
      value > yMax) {
    return null;
  }
  final inner = (rowPx - 2 * insetPx).clamp(0.0, double.infinity);
  return insetPx + (yMax - value) / (yMax - yMin) * inner;
}

/// A scale value as a tick: `3.5k`, `−3.5k` with a true minus sign, `0`.
String scaleTick(double value) {
  final text = formatScale(value);
  return text.startsWith('-') ? '−${text.substring(1)}' : text;
}

/// The amplitude labels of a row tall enough for them: its upper and lower
/// limits, then zero when it is inside the range and [withZero].
///
/// They go through the one collision filter with the limits first, so a
/// crowded row keeps those. [labelPx] is the height of a label.
List<PlacedY> amplitudeTicks(
  QnfrRow row, {
  required double rowPx,
  required double insetPx,
  required double labelPx,
  bool withZero = true,
}) {
  if (!isTimeSeries(row) || rowPx < amplitudeLabelMinPx) return const [];
  double? at(double value) =>
      valueY(row, value, rowPx: rowPx, insetPx: insetPx);
  return placeVerticalRanked(
    [
      if (at(row.yMax) case final y?) (y: y, text: scaleTick(row.yMax)),
      if (at(row.yMin) case final y?) (y: y, text: scaleTick(row.yMin)),
      if (withZero && row.yMin < 0 && row.yMax > 0)
        if (at(0) case final y?) (y: y, text: '0'),
    ],
    top: 0,
    bottom: rowPx,
    height: labelPx,
  );
}

/// `100`, `12.5`, or a dash without one.
String rateText(double rate) => !rate.isFinite || rate <= 0
    ? '—'
    : rate == rate.truncateToDouble()
    ? '${rate.toInt()}'
    : rate.toStringAsFixed(1);

/// A row's scale and rate for the label column: `±3.5k counts`, which a row
/// without an amplitude axis has not, and `20 Hz`.
({String? scale, String rate}) rowMeta(QnfrRow row, String unit) => (
  scale: isTimeSeries(row)
      ? '±${formatScale((row.yMax - row.yMin).abs() / 2)} $unit'
      : null,
  rate: '${rateText(row.rate)} Hz',
);
