/// The display filters the page offers, and what the custom filter form
/// accepts.
///
/// The engine does the filtering. The app only decides which filter to ask for.
library;

import 'package:quakeneko_pocket/core/engine/model/viewport.dart';

export 'package:quakeneko_pocket/core/engine/model/viewport.dart'
    show
        BandpassFilter,
        HighpassFilter,
        LowpassFilter,
        NoFilter,
        WaveFilter,
        defaultFilterOrder;

/// Lowest order the form accepts.
const int minFilterOrder = 1;

/// Highest order the form accepts.
const int maxFilterOrder = 20;

/// The orders the form offers.
const List<int> filterOrderPresets = [2, 4, 6, 8];

/// Which side of its corners a filter keeps.
enum FilterKind {
  /// Raw samples.
  none,

  /// Above the low corner.
  highpass,

  /// Below the high corner.
  lowpass,

  /// Between both corners.
  bandpass,
}

/// What the filter key turns on before the user has chosen a filter.
const WaveFilter defaultLastFilter = BandpassFilter(lowHz: 1, highHz: 10);

/// The filter menu, in its order.
const List<WaveFilter> filterPresets = [
  NoFilter(),
  HighpassFilter(lowHz: 1),
  HighpassFilter(lowHz: 2),
  BandpassFilter(lowHz: 1, highHz: 10),
  BandpassFilter(lowHz: 2, highHz: 8),
  BandpassFilter(lowHz: 0.5, highHz: 5),
  LowpassFilter(highHz: 5),
];

/// A filter by its parts, as the menu's label and the form read it.
extension WaveFilterParts on WaveFilter {
  /// Which side of the corners it keeps.
  FilterKind get kind => switch (this) {
    NoFilter() => FilterKind.none,
    HighpassFilter() => FilterKind.highpass,
    LowpassFilter() => FilterKind.lowpass,
    BandpassFilter() => FilterKind.bandpass,
  };

  /// The corners, hertz; null where the kind has none.
  ({double? low, double? high}) get corners => switch (this) {
    NoFilter() => (low: null, high: null),
    HighpassFilter(:final lowHz) => (low: lowHz, high: null),
    LowpassFilter(:final highHz) => (low: null, high: highHz),
    BandpassFilter(:final lowHz, :final highHz) => (low: lowHz, high: highHz),
  };

  /// Butterworth order.
  int get filterOrder => switch (this) {
    NoFilter() => defaultFilterOrder,
    HighpassFilter(:final order) ||
    LowpassFilter(:final order) ||
    BandpassFilter(:final order) => order,
  };

  /// Forward and backward, so nothing is delayed. The engine only does this on
  /// a fixed window: the backward pass needs samples that a live one lacks.
  bool get isZeroPhase => switch (this) {
    NoFilter() => false,
    HighpassFilter(:final zeroPhase) ||
    LowpassFilter(:final zeroPhase) ||
    BandpassFilter(:final zeroPhase) => zeroPhase,
  };

  /// Whether samples are drawn as they came.
  bool get isNone => this is NoFilter;

  /// Whether the filter menu lists it.
  bool get isPreset => filterPresets.contains(this);
}

/// A filter from a stored layout, null when it is none.
///
/// Stricter than [WaveFilter.fromJson], which reads what the engine wrote: a
/// layout may come from an imported file. Corners have to be positive and in
/// order, and an order outside 1 to 12 reads as the default, as on the desktop.
WaveFilter? readStoredFilter(Object? value) {
  final filter = WaveFilter.fromJson(value);
  if (filter.isNone) {
    return value is Map && value['kind'] == 'none' ? filter : null;
  }
  final (:low, :high) = filter.corners;
  if ((low != null && low <= 0) ||
      (high != null && high <= 0) ||
      (low != null && high != null && low >= high)) {
    return null;
  }
  final raw = (value! as Map)['order'];
  final valid =
      raw is num && raw == raw.roundToDouble() && raw >= 1 && raw <= 12;
  if (valid) return filter;
  return switch (filter) {
    NoFilter() => filter,
    HighpassFilter() => filter.copyWith(order: defaultFilterOrder),
    LowpassFilter() => filter.copyWith(order: defaultFilterOrder),
    BandpassFilter() => filter.copyWith(order: defaultFilterOrder),
  };
}

/// A corner frequency as the filter menu writes it: at most two decimals.
String filterHz(double value) {
  final text = value.toStringAsFixed(2);
  return text.replaceFirst(RegExp(r'\.?0+$'), '');
}

/// Why the custom filter form was refused.
enum CustomFilterError {
  /// A corner that the kind needs is empty.
  empty,

  /// A corner is not a positive number.
  number,

  /// The low corner is not below the high one.
  order,

  /// The Butterworth order is not a whole number in range.
  filterOrder,
}

/// What the custom filter form makes of its text.
///
/// Without a [kind] the corners that are filled in decide it. Either the filter
/// or the error is set, never both.
({WaveFilter? filter, CustomFilterError? error}) customFilter(
  String lowText,
  String highText, {
  FilterKind? kind,
  String? orderText,
  bool zeroPhase = false,
}) {
  ({WaveFilter? filter, CustomFilterError? error}) refuse(
    CustomFilterError error,
  ) => (filter: null, error: error);

  final order = _parseOrder(orderText);
  if (order == null) return refuse(CustomFilterError.filterOrder);
  final needLow = kind == null || kind != FilterKind.lowpass;
  final needHigh = kind == null || kind != FilterKind.highpass;
  final low = needLow ? _corner(lowText) : const (value: null, bad: false);
  final high = needHigh ? _corner(highText) : const (value: null, bad: false);
  if (low.bad || high.bad) return refuse(CustomFilterError.number);
  final (l, h) = (low.value, high.value);
  if (l == null && h == null) return refuse(CustomFilterError.empty);
  if (kind == FilterKind.bandpass && (l == null || h == null)) {
    return refuse(CustomFilterError.empty);
  }
  if (l != null && h != null && l >= h) return refuse(CustomFilterError.order);
  final filter = switch ((l, h)) {
    (final l?, final h?) => WaveFilter.bandpass(
      lowHz: l,
      highHz: h,
      order: order,
      zeroPhase: zeroPhase,
    ),
    (final l?, _) => WaveFilter.highpass(
      lowHz: l,
      order: order,
      zeroPhase: zeroPhase,
    ),
    (_, final h?) => WaveFilter.lowpass(
      highHz: h,
      order: order,
      zeroPhase: zeroPhase,
    ),
    _ => const WaveFilter.none(),
  };
  return (filter: filter, error: null);
}

({double? value, bool bad}) _corner(String text) {
  // A comma is the decimal mark on half the keyboards this runs on.
  final trimmed = text.trim().replaceFirst(',', '.');
  if (trimmed.isEmpty) return (value: null, bad: false);
  final value = double.tryParse(trimmed);
  return value != null && value.isFinite && value > 0
      ? (value: value, bad: false)
      : (value: null, bad: true);
}

int? _parseOrder(String? text) {
  if (text == null || text.trim().isEmpty) return defaultFilterOrder;
  final value = num.tryParse(text.trim());
  return value != null &&
          value == value.roundToDouble() &&
          value >= minFilterOrder &&
          value <= maxFilterOrder
      ? value.toInt()
      : null;
}

/// What the custom filter form starts with for [filter].
({FilterKind kind, String low, String high, String order, bool zeroPhase})
filterFormState(WaveFilter filter) => (
  kind: filter.isNone ? FilterKind.bandpass : filter.kind,
  low: _plain(filter.corners.low ?? 1),
  high: _plain(filter.corners.high ?? 10),
  order: '${filter.filterOrder}',
  zeroPhase: filter.isZeroPhase,
);

String _plain(double value) => value == value.roundToDouble()
    ? value.toStringAsFixed(0)
    : value.toString();
