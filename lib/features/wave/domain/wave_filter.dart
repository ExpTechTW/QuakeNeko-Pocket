/// Display filter applied before a row is drawn.
///
/// Butterworth, tagged by `kind`. [defaultFilterOrder] and `zero_phase: false`
/// are left out of [WaveFilter.toJson], matching `qn_engine::WaveFilter`.
library;

/// Default Butterworth order. `1` through `20` are what the engine accepts.
const int defaultFilterOrder = 4;

/// `none`, `highpass`, `lowpass`, or `bandpass`.
sealed class WaveFilter {
  const WaveFilter();

  /// Tagged object. Default order and a false `zero_phase` are omitted.
  Map<String, Object?> toJson();
}

/// Raw samples.
final class NoFilter extends WaveFilter {
  /// No display filter.
  const NoFilter();

  @override
  Map<String, Object?> toJson() => const {'kind': 'none'};

  @override
  bool operator ==(Object other) => other is NoFilter;

  @override
  int get hashCode => identityHashCode(NoFilter);
}

/// Passes above [lowHz].
final class HighpassFilter extends WaveFilter {
  /// [order] defaults to [defaultFilterOrder]. [zeroPhase] defaults to false.
  const HighpassFilter(
    this.lowHz, {
    this.order = defaultFilterOrder,
    this.zeroPhase = false,
  });

  /// Corner, hertz.
  final double lowHz;

  /// Butterworth order.
  final int order;

  /// Forward-backward filtering. The engine only honours this on a fixed window.
  final bool zeroPhase;

  @override
  Map<String, Object?> toJson() => _filterJson(
    'highpass',
    {'low_hz': lowHz},
    order: order,
    zeroPhase: zeroPhase,
  );

  @override
  bool operator ==(Object other) =>
      other is HighpassFilter &&
      other.lowHz == lowHz &&
      other.order == order &&
      other.zeroPhase == zeroPhase;

  @override
  int get hashCode => Object.hash(HighpassFilter, lowHz, order, zeroPhase);
}

/// Passes below [highHz].
final class LowpassFilter extends WaveFilter {
  /// [order] defaults to [defaultFilterOrder]. [zeroPhase] defaults to false.
  const LowpassFilter(
    this.highHz, {
    this.order = defaultFilterOrder,
    this.zeroPhase = false,
  });

  /// Corner, hertz.
  final double highHz;

  /// Butterworth order.
  final int order;

  /// Forward-backward filtering.
  final bool zeroPhase;

  @override
  Map<String, Object?> toJson() => _filterJson(
    'lowpass',
    {'high_hz': highHz},
    order: order,
    zeroPhase: zeroPhase,
  );

  @override
  bool operator ==(Object other) =>
      other is LowpassFilter &&
      other.highHz == highHz &&
      other.order == order &&
      other.zeroPhase == zeroPhase;

  @override
  int get hashCode => Object.hash(LowpassFilter, highHz, order, zeroPhase);
}

/// Passes between [lowHz] and [highHz].
final class BandpassFilter extends WaveFilter {
  /// [order] defaults to [defaultFilterOrder]. [zeroPhase] defaults to false.
  const BandpassFilter(
    this.lowHz,
    this.highHz, {
    this.order = defaultFilterOrder,
    this.zeroPhase = false,
  });

  /// Lower corner, hertz.
  final double lowHz;

  /// Upper corner, hertz.
  final double highHz;

  /// Butterworth order.
  final int order;

  /// Forward-backward filtering.
  final bool zeroPhase;

  @override
  Map<String, Object?> toJson() => _filterJson(
    'bandpass',
    {'low_hz': lowHz, 'high_hz': highHz},
    order: order,
    zeroPhase: zeroPhase,
  );

  @override
  bool operator ==(Object other) =>
      other is BandpassFilter &&
      other.lowHz == lowHz &&
      other.highHz == highHz &&
      other.order == order &&
      other.zeroPhase == zeroPhase;

  @override
  int get hashCode =>
      Object.hash(BandpassFilter, lowHz, highHz, order, zeroPhase);
}

Map<String, Object?> _filterJson(
  String kind,
  Map<String, Object?> corners, {
  required int order,
  required bool zeroPhase,
}) {
  final json = <String, Object?>{'kind': kind, ...corners};
  if (order != defaultFilterOrder) json['order'] = order;
  if (zeroPhase) json['zero_phase'] = true;
  return json;
}
