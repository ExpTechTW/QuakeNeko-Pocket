/// The display filter of the wave pane: its value, its presets, and what the
/// custom filter form accepts.
///
/// The engine does the filtering. The app only decides which filter to ask for.
library;

import 'package:flutter/foundation.dart' show immutable;

/// Butterworth order a filter has when it names none.
const int defaultFilterOrder = 4;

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

/// One display filter. Two filters are equal when they do the same thing.
@immutable
final class WaveFilter {
  const WaveFilter._(
    this.kind, {
    this.lowHz,
    this.highHz,
    this.order = defaultFilterOrder,
    this.zeroPhase = false,
  });

  /// Keeps what is above [lowHz].
  const WaveFilter.highpass(
    double lowHz, {
    int order = defaultFilterOrder,
    bool zeroPhase = false,
  }) : this._(
         FilterKind.highpass,
         lowHz: lowHz,
         order: order,
         zeroPhase: zeroPhase,
       );

  /// Keeps what is below [highHz].
  const WaveFilter.lowpass(
    double highHz, {
    int order = defaultFilterOrder,
    bool zeroPhase = false,
  }) : this._(
         FilterKind.lowpass,
         highHz: highHz,
         order: order,
         zeroPhase: zeroPhase,
       );

  /// Keeps what is between [lowHz] and [highHz].
  const WaveFilter.bandpass(
    double lowHz,
    double highHz, {
    int order = defaultFilterOrder,
    bool zeroPhase = false,
  }) : this._(
         FilterKind.bandpass,
         lowHz: lowHz,
         highHz: highHz,
         order: order,
         zeroPhase: zeroPhase,
       );

  /// Raw samples.
  static const WaveFilter none = WaveFilter._(FilterKind.none);

  /// What the filter key turns on before the user has chosen a filter.
  static const WaveFilter defaultLast = WaveFilter.bandpass(1, 10);

  /// The filter menu, in its order.
  static const List<WaveFilter> presets = [
    none,
    WaveFilter.highpass(1),
    WaveFilter.highpass(2),
    WaveFilter.bandpass(1, 10),
    WaveFilter.bandpass(2, 8),
    WaveFilter.bandpass(0.5, 5),
    WaveFilter.lowpass(5),
  ];

  /// Which side of the corners it keeps.
  final FilterKind kind;

  /// Low corner, hertz; null when the kind has none.
  final double? lowHz;

  /// High corner, hertz; null when the kind has none.
  final double? highHz;

  /// Butterworth order.
  final int order;

  /// Forward and backward, so nothing is delayed. The engine only does this on
  /// a fixed window: the backward pass needs samples that a live one lacks.
  final bool zeroPhase;

  /// Whether samples are drawn as they came.
  bool get isNone => kind == FilterKind.none;

  /// Whether the filter menu lists it.
  bool get isPreset => presets.contains(this);

  /// Reads the engine's tagged object. Null when it is not a filter.
  ///
  /// An order outside 1 to 12 reads as the default, as on the desktop.
  static WaveFilter? fromJson(Object? value) {
    if (value is! Map) return null;
    final low = _hz(value['low_hz']);
    final high = _hz(value['high_hz']);
    final rawOrder = value['order'];
    final order =
        rawOrder is num &&
            rawOrder == rawOrder.roundToDouble() &&
            rawOrder >= 1 &&
            rawOrder <= 12
        ? rawOrder.toInt()
        : defaultFilterOrder;
    final zeroPhase = value['zero_phase'] == true;
    switch (value['kind']) {
      case 'none':
        return none;
      case 'highpass' when low != null:
        return WaveFilter.highpass(low, order: order, zeroPhase: zeroPhase);
      case 'lowpass' when high != null:
        return WaveFilter.lowpass(high, order: order, zeroPhase: zeroPhase);
      case 'bandpass' when low != null && high != null && low < high:
        return WaveFilter.bandpass(
          low,
          high,
          order: order,
          zeroPhase: zeroPhase,
        );
      default:
        return null;
    }
  }

  /// The engine's tagged object. A default order and one-way filtering are left
  /// out, as the desktop does.
  Map<String, Object?> toJson() => {
    'kind': kind.name,
    'low_hz': ?lowHz,
    'high_hz': ?highHz,
    if (!isNone && order != defaultFilterOrder) 'order': order,
    if (zeroPhase) 'zero_phase': true,
  };

  @override
  bool operator ==(Object other) =>
      other is WaveFilter &&
      other.kind == kind &&
      other.lowHz == lowHz &&
      other.highHz == highHz &&
      other.order == order &&
      other.zeroPhase == zeroPhase;

  @override
  int get hashCode => Object.hash(kind, lowHz, highHz, order, zeroPhase);

  @override
  String toString() => 'WaveFilter(${toJson()})';
}

double? _hz(Object? value) =>
    value is num && value.isFinite && value > 0 ? value.toDouble() : null;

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
      l,
      h,
      order: order,
      zeroPhase: zeroPhase,
    ),
    (final l?, _) => WaveFilter.highpass(l, order: order, zeroPhase: zeroPhase),
    (_, final h?) => WaveFilter.lowpass(h, order: order, zeroPhase: zeroPhase),
    _ => WaveFilter.none,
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
  low: _plain(filter.lowHz ?? 1),
  high: _plain(filter.highHz ?? 10),
  order: '${filter.order}',
  zeroPhase: filter.zeroPhase,
);

String _plain(double value) => value == value.roundToDouble()
    ? value.toStringAsFixed(0)
    : value.toString();
