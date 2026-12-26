/// What the page asks the engine to draw: rows, a time window, a filter.
library;

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quakeneko_pocket/core/engine/model/nslc.dart';
import 'package:quakeneko_pocket/core/engine/model/wire.dart';

part 'viewport.freezed.dart';

/// The id the helicorder's frames come back with.
const String helicorderId = 'helicorder';

/// The most lines a helicorder draws.
const int maxHelicorderLines = 288;

/// The order of a display filter that names none.
const int defaultFilterOrder = 4;

/// What a row draws.
enum RowKind implements WireEnum {
  /// Waveform.
  wave('wave'),

  /// Spectrogram.
  spectrogram('spectrogram'),

  /// Power spectrum.
  spectra('spectra'),

  /// Particle motion.
  particleMotion('particle_motion');

  const RowKind(this.wire);

  @override
  final String wire;
}

/// One row of a viewport.
@wireModel
abstract class RowSpec with _$RowSpec {
  /// [spectroWindowS] is this row's spectrogram window, seconds; null lets the
  /// engine use its own.
  const factory RowSpec({
    required Nslc nslc,
    @Default(RowKind.wave) RowKind kind,
    double? spectroWindowS,
  }) = _RowSpec;

  const RowSpec._();

  /// The object `set_viewport` takes.
  JsonMap toJson() => {
    'nslc': nslc.toJson(),
    'kind': kind.wire,
    'spectro_window_s': ?spectroWindowS,
  };
}

/// The time span a viewport shows.
@wireModel
sealed class TimeWindow with _$TimeWindow {
  /// The last [spanS] seconds, following now.
  const factory TimeWindow.live(double spanS) = LiveWindow;

  /// From [t0] to [t1]. The engine shifts one that would end after now.
  const factory TimeWindow.fixed(double t0, double t1) = FixedWindow;

  const TimeWindow._();

  /// Reads a tagged window, null when it is neither kind.
  static TimeWindow? tryParse(Object? json) {
    final wire = Wire(json);
    switch (wire['kind']) {
      case 'live':
        final span = wire.numberOrNull('span_s');
        return span == null ? null : TimeWindow.live(span);
      case 'fixed':
        final t0 = wire.numberOrNull('t0');
        final t1 = wire.numberOrNull('t1');
        return t0 == null || t1 == null ? null : TimeWindow.fixed(t0, t1);
    }
    return null;
  }

  /// The tagged object.
  JsonMap toJson() => switch (this) {
    LiveWindow(:final spanS) => {'kind': 'live', 'span_s': spanS},
    FixedWindow(:final t0, :final t1) => {'kind': 'fixed', 't0': t0, 't1': t1},
  };
}

/// Butterworth display filter, corners in Hz.
///
/// Causal unless [zeroPhase], so an onset gets no precursor. Order and phase
/// are written only when they are not the default, as the engine writes them:
/// a filter that comes back in a frame equals the one that was asked for.
@wireModel
sealed class WaveFilter with _$WaveFilter {
  /// Raw samples.
  const factory WaveFilter.none() = NoFilter;

  /// Passes above [lowHz].
  const factory WaveFilter.highpass({
    required double lowHz,
    @Default(defaultFilterOrder) int order,
    @Default(false) bool zeroPhase,
  }) = HighpassFilter;

  /// Passes below [highHz].
  const factory WaveFilter.lowpass({
    required double highHz,
    @Default(defaultFilterOrder) int order,
    @Default(false) bool zeroPhase,
  }) = LowpassFilter;

  /// Passes between [lowHz] and [highHz].
  const factory WaveFilter.bandpass({
    required double lowHz,
    required double highHz,
    @Default(defaultFilterOrder) int order,
    @Default(false) bool zeroPhase,
  }) = BandpassFilter;

  const WaveFilter._();

  /// Reads a tagged filter. An unknown kind or a missing corner is no filter.
  factory WaveFilter.fromJson(Object? json) {
    final wire = Wire(json);
    final low = wire.numberOrNull('low_hz');
    final high = wire.numberOrNull('high_hz');
    final order = wire.integer('order', defaultFilterOrder);
    final zeroPhase = wire.flag('zero_phase');
    return switch (wire['kind']) {
      'highpass' when low != null => WaveFilter.highpass(
        lowHz: low,
        order: order,
        zeroPhase: zeroPhase,
      ),
      'lowpass' when high != null => WaveFilter.lowpass(
        highHz: high,
        order: order,
        zeroPhase: zeroPhase,
      ),
      'bandpass' when low != null && high != null => WaveFilter.bandpass(
        lowHz: low,
        highHz: high,
        order: order,
        zeroPhase: zeroPhase,
      ),
      _ => const WaveFilter.none(),
    };
  }

  /// The tagged object.
  JsonMap toJson() => switch (this) {
    NoFilter() => {'kind': 'none'},
    HighpassFilter(:final lowHz, :final order, :final zeroPhase) => {
      'kind': 'highpass',
      'low_hz': lowHz,
      ..._options(order, zeroPhase),
    },
    LowpassFilter(:final highHz, :final order, :final zeroPhase) => {
      'kind': 'lowpass',
      'high_hz': highHz,
      ..._options(order, zeroPhase),
    },
    BandpassFilter(
      :final lowHz,
      :final highHz,
      :final order,
      :final zeroPhase,
    ) =>
      {
        'kind': 'bandpass',
        'low_hz': lowHz,
        'high_hz': highHz,
        ..._options(order, zeroPhase),
      },
  };
}

JsonMap _options(int order, bool zeroPhase) => {
  if (order != defaultFilterOrder) 'order': order,
  if (zeroPhase) 'zero_phase': true,
};

/// How a viewport is drawn.
@wireModel
abstract class DisplayOptions with _$DisplayOptions {
  /// [utcOffsetSecs] is seconds east of UTC, for the day lines. [axisPxWidth]
  /// is the plot's width in logical pixels, which tick spacing uses when it is
  /// above zero.
  const factory DisplayOptions({
    required int utcOffsetSecs,
    @Default(NoFilter()) WaveFilter filter,
    double? axisPxWidth,
  }) = _DisplayOptions;

  const DisplayOptions._();

  /// The object the two specs carry.
  JsonMap toJson() => {
    'utc_offset_secs': utcOffsetSecs,
    'filter': filter.toJson(),
    'axis_px_width': ?axisPxWidth,
  };
}

/// One `set_viewport` payload.
@wireModel
abstract class ViewportSpec with _$ViewportSpec {
  /// [id] comes back in the frames. [rows] are in paint order. [pxWidth] is
  /// device pixels.
  const factory ViewportSpec({
    required String id,
    required List<RowSpec> rows,
    required TimeWindow window,
    required double pxWidth,
    required DisplayOptions display,
  }) = _ViewportSpec;

  const ViewportSpec._();

  /// The object the command takes.
  JsonMap toJson() => {
    'id': id,
    'rows': [for (final row in rows) row.toJson()],
    'window': window.toJson(),
    'px_width': pxWidth,
    'display': display.toJson(),
  };
}

/// One `set_helicorder` payload.
@wireModel
abstract class HelicorderSpec with _$HelicorderSpec {
  /// [lineS] seconds per line, [lines] at most [maxHelicorderLines]. [end] of
  /// null follows now.
  const factory HelicorderSpec({
    @Default(helicorderId) String id,
    required Nslc nslc,
    required double lineS,
    required int lines,
    required double? end,
    required double pxWidth,
    required DisplayOptions display,
    @Default(RowKind.wave) RowKind kind,
    double? spectroWindowS,
  }) = _HelicorderSpec;

  const HelicorderSpec._();

  /// The object the command takes.
  JsonMap toJson() => {
    'id': id,
    'nslc': nslc.toJson(),
    'line_s': lineS,
    'lines': lines,
    'end': end,
    'px_width': pxWidth,
    'display': display.toJson(),
    'kind': kind.wire,
    'spectro_window_s': ?spectroWindowS,
  };
}

/// Adds a wave row unless that channel is already in the view.
List<RowSpec> addRow(List<RowSpec> rows, Nslc nslc) =>
    rows.any((row) => row.nslc == nslc) ? rows : [...rows, RowSpec(nslc: nslc)];

/// Drops the matching row. An unknown channel leaves the list as it was.
List<RowSpec> removeRow(List<RowSpec> rows, Nslc nslc) {
  final next = [
    for (final row in rows)
      if (row.nslc != nslc) row,
  ];
  return next.length == rows.length ? rows : next;
}

/// The eight Taiwan vertical channels a first view asks for.
const List<RowSpec> taiwanBhzRows = [
  RowSpec(
    nslc: Nslc(net: 'TW', sta: 'KMNB', loc: '', cha: 'BHZ'),
  ),
  RowSpec(
    nslc: Nslc(net: 'TW', sta: 'NACB', loc: '', cha: 'BHZ'),
  ),
  RowSpec(
    nslc: Nslc(net: 'TW', sta: 'SSLB', loc: '', cha: 'BHZ'),
  ),
  RowSpec(
    nslc: Nslc(net: 'TW', sta: 'TPUB', loc: '', cha: 'BHZ'),
  ),
  RowSpec(
    nslc: Nslc(net: 'TW', sta: 'TWGB', loc: '', cha: 'BHZ'),
  ),
  RowSpec(
    nslc: Nslc(net: 'TW', sta: 'YHNB', loc: '', cha: 'BHZ'),
  ),
  RowSpec(
    nslc: Nslc(net: 'TW', sta: 'YULB', loc: '', cha: 'BHZ'),
  ),
  RowSpec(
    nslc: Nslc(net: 'IU', sta: 'TATO', loc: '00', cha: 'BHZ'),
  ),
];
