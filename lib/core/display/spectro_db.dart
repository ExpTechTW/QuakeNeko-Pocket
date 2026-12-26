/// The arithmetic of the spectrogram's colour range and window length, as the
/// toolbar control, the settings page and a channel's own settings use it.
library;

import 'dart:math' as math;

import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/core/engine/model/spectro.dart';

/// A colour range in whole decibels, [min] below [max].
typedef DbBounds = ({int min, int max});

/// The ends of the sliders while the range is inside them. A range beyond an
/// end moves that end out to the next multiple of 20, up to the hard limits.
const double _sliderMinDefault = -160;
const double _sliderMaxDefault = 180;

/// [low] to [high] rounded outwards; null when they are no range.
DbBounds? dbBounds(double low, double high) =>
    low.isFinite && high.isFinite && high > low
    ? (min: low.floor(), max: high.ceil())
    : null;

/// The range the user asked for, rounded and brought inside the limits; null
/// when that leaves none.
DbBounds? clampDbBounds(double min, double max) {
  if (!min.isFinite || !max.isFinite) return null;
  final low = min.round().clamp(
    spectroDbMinLimit.toInt(),
    spectroDbMaxLimit.toInt() - 1,
  );
  final high = max.round().clamp(
    spectroDbMinLimit.toInt() + 1,
    spectroDbMaxLimit.toInt(),
  );
  return high > low ? (min: low, max: high) : null;
}

/// Where the sliders for the range [min] to [max] begin and end.
({double min, double max}) dbSliderEnds(double min, double max) => (
  min: math.max(
    spectroDbMinLimit,
    math.min(_sliderMinDefault, (min / 20).floor() * 20.0),
  ),
  max: math.min(
    spectroDbMaxLimit,
    math.max(_sliderMaxDefault, (max / 20).ceil() * 20.0),
  ),
);

/// What a frame says about its spectrogram rows: the range the engine chose
/// for each, and each row's sample rate. Keyed by the row's label.
final class SpectroRanges {
  const SpectroRanges._(this.byRow, this.rates, this.all);

  /// Reads [frame]; nothing for null.
  factory SpectroRanges.of(QnfrFrame? frame) {
    if (frame == null) return none;
    final byRow = <String, DbBounds>{};
    final rates = <String, double>{};
    var low = double.infinity;
    var high = double.negativeInfinity;
    for (final row in frame.rows) {
      if (row.rate.isFinite && row.rate > 0) rates[row.label] = row.rate;
      final grid = row.grid;
      if (row.mode != QnfrMode.spectrogram || grid == null) continue;
      final bounds = dbBounds(grid.dbMin, grid.dbMax);
      if (bounds == null) continue;
      byRow[row.label] = bounds;
      low = math.min(low, grid.dbMin);
      high = math.max(high, grid.dbMax);
    }
    return SpectroRanges._(byRow, rates, dbBounds(low, high));
  }

  /// Of no frame.
  static const SpectroRanges none = SpectroRanges._({}, {}, null);

  /// The engine's range for each spectrogram row.
  final Map<String, DbBounds> byRow;

  /// The sample rate of each row, hertz.
  final Map<String, double> rates;

  /// What covers every row's range; null without a spectrogram.
  final DbBounds? all;

  /// Whether a page showing this would look the same with [other].
  bool same(SpectroRanges other) =>
      all == other.all &&
      _sameMap(byRow, other.byRow) &&
      _sameMap(rates, other.rates);
}

bool _sameMap<V>(Map<String, V> a, Map<String, V> b) =>
    a.length == b.length &&
    a.entries.every((entry) => b[entry.key] == entry.value);

/// The samples of one window of [windowS] seconds at [rate], and how far apart
/// the frequencies it resolves are: `500 pts · Δf 0.20 Hz`. Null without a
/// rate.
///
/// The engine takes between 8 and 4096 samples whatever the setting says, and
/// this is where the user sees it.
String? spectroWindowHint(double windowS, double? rate) {
  if (rate == null || !rate.isFinite || rate <= 0) return null;
  final points = (windowS * rate).round().clamp(8, 4096);
  final step = rate / points;
  return '$points pts · Δf ${step.toStringAsFixed(step >= 1 ? 1 : 2)} Hz';
}
