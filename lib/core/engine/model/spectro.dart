/// Spectrogram display settings: palettes, colour range, window length.
library;

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quakeneko_pocket/core/engine/model/wire.dart';

part 'spectro.freezed.dart';

/// The spectrogram colour maps, in the order the settings list them.
enum SpectroPalette implements WireEnum {
  /// Inferno. The default.
  inferno('inferno'),

  /// Swarm's own map.
  swarm('swarm'),

  /// Viridis.
  viridis('viridis'),

  /// Magma.
  magma('magma'),

  /// Plasma.
  plasma('plasma'),

  /// Turbo.
  turbo('turbo'),

  /// Grayscale.
  grayscale('grayscale');

  const SpectroPalette(this.wire);

  @override
  final String wire;
}

/// How the colour range is chosen.
enum SpectroDbMode implements WireEnum {
  /// Per channel, by the engine.
  auto('auto'),

  /// The bounds the user set.
  manual('manual');

  const SpectroDbMode(this.wire);

  @override
  final String wire;
}

/// Lowest bound a colour range accepts, dB.
const double spectroDbMinLimit = -240;

/// Highest bound a colour range accepts, dB.
const double spectroDbMaxLimit = 240;

/// Default window length, seconds.
const double defaultSpectroWindowS = 5;

/// Shortest window, seconds.
const double minSpectroWindowS = 0.25;

/// Longest window, seconds.
const double maxSpectroWindowS = 64;

/// The window lengths the settings offer, seconds.
const List<double> spectroWindowPresets = [0.5, 1, 2, 5, 10, 20];

/// A spectrogram's colour range, dB.
@wireModel
abstract class SpectroDbRange with _$SpectroDbRange {
  /// [min] and [max] apply when [mode] is manual.
  const factory SpectroDbRange({
    @Default(SpectroDbMode.auto) SpectroDbMode mode,
    @Default(0) double min,
    @Default(100) double max,
  }) = _SpectroDbRange;

  const SpectroDbRange._();

  /// Reads a range, clamping the bounds. Bounds that are missing, or not in
  /// order, are [fallback]'s.
  factory SpectroDbRange.fromJson(
    Object? json, {
    SpectroDbRange fallback = const SpectroDbRange(),
  }) {
    if (json is! Map) return fallback;
    final wire = Wire(json);
    return SpectroDbRange(
      mode: wire.choice('mode', SpectroDbMode.values, fallback.mode),
      min: wire.number('min', double.nan),
      max: wire.number('max', double.nan),
    ).normalized(fallback: fallback);
  }

  /// The range with its bounds inside the limits, or [fallback]'s bounds when
  /// they are not numbers or not in order.
  SpectroDbRange normalized({
    SpectroDbRange fallback = const SpectroDbRange(),
  }) {
    final low = min.isFinite
        ? min.clamp(spectroDbMinLimit, spectroDbMaxLimit)
        : fallback.min;
    final high = max.isFinite
        ? max.clamp(spectroDbMinLimit, spectroDbMaxLimit)
        : fallback.max;
    return high > low
        ? SpectroDbRange(mode: mode, min: low, max: high)
        : SpectroDbRange(mode: mode, min: fallback.min, max: fallback.max);
  }

  /// The range to draw a row with, given what the engine chose for it.
  (double, double) resolve(double autoMin, double autoMax) =>
      mode == SpectroDbMode.manual && min.isFinite && max.isFinite && max > min
      ? (min, max)
      : (autoMin, autoMax);

  /// The object the settings take.
  JsonMap toJson() => {'mode': mode.wire, 'min': min, 'max': max};
}

/// Clamps a window length and rounds it to two decimals; [fallback] when it is
/// not a positive number.
double normalizeSpectroWindowS(
  num? value, {
  double fallback = defaultSpectroWindowS,
}) {
  if (value == null || !value.isFinite || value <= 0) return fallback;
  final clamped = value.toDouble().clamp(minSpectroWindowS, maxSpectroWindowS);
  return (clamped * 100).round() / 100;
}
