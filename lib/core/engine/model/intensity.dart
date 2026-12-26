/// The seismic intensity map (`intensity_map`).
library;

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quakeneko_pocket/core/engine/model/wire.dart';

part 'intensity.freezed.dart';

/// The engine's answer to a request a newer one replaced. Not a failure: the
/// page keeps what it shows and waits for the newer answer.
const String intensitySuperseded = 'superseded';

/// The engine's answer to a window longer than it reads (30 min).
const String intensityWindowTooLong = 'window_too_long';

/// The scale the map's intensity mode draws.
enum IntensityScaleId implements WireEnum {
  /// Taiwan CWA, 2020.
  cwa('cwa'),

  /// Taiwan CWA, until 2019-12-31.
  cwaOld('cwa_old'),

  /// JMA.
  jma('jma'),

  /// Long-period ground motion.
  lpgm('lpgm'),

  /// Modified Mercalli.
  mmi('mmi'),

  /// China GB/T 17742.
  csis('csis');

  const IntensityScaleId(this.wire);

  @override
  final String wire;
}

/// Why a station has no reading, or [ok].
enum IntensityStatus implements WireEnum {
  /// Read.
  ok('ok'),

  /// Its data could not be cut into one overlapping span. Also what an unknown
  /// status reads as.
  noData('no_data'),

  /// No instrument has a response at the window's time.
  noResponse('no_response'),

  /// The data in the window is shorter than the deconvolution needs.
  tooShort('too_short');

  const IntensityStatus(this.wire);

  @override
  final String wire;
}

/// One scale's reading at a station.
@wireModel
abstract class ScaleReading with _$ScaleReading {
  /// [value] is the scale's number (`Sva` in cm/s for LPGM). [label] is the
  /// class: `0`…`7` with `5-`…`6+` (CWA, JMA), `0`…`7` (CWA before 2020),
  /// `0`…`4` (LPGM), `I`…`XII` (MMI, CSIS). [level] is the index in the
  /// 10-step scale (CWA, JMA), the class (CWA before 2020, LPGM) or the level
  /// 1–12 (MMI, CSIS); the wire calls the label `class`.
  const factory ScaleReading({
    required double value,
    required String label,
    required int level,
  }) = _ScaleReading;

  /// Reads one reading.
  factory ScaleReading.fromJson(Object? json) {
    final wire = Wire(json);
    return ScaleReading(
      value: wire.number('value'),
      label: wire.text('class'),
      level: wire.integer('level'),
    );
  }
}

/// Every scale's reading at one station.
@wireModel
abstract class StationScales with _$StationScales {
  /// [csis] is null when the sample rate is too low for its band-pass.
  /// [pgaGal] is the 10 Hz low-passed vector, [pgaAxisGal] the largest
  /// single-axis peak, unfiltered: what CWA before 2020 reads.
  const factory StationScales({
    required ScaleReading cwa,
    required ScaleReading cwaOld,
    required ScaleReading jma,
    required ScaleReading lpgm,
    required ScaleReading mmi,
    required ScaleReading? csis,
    required double pgaGal,
    required double pgaAxisGal,
    required double pgvCmS,
  }) = _StationScales;

  const StationScales._();

  /// Reads one station's scales.
  factory StationScales.fromJson(Object? json) {
    final wire = Wire(json);
    return StationScales(
      cwa: ScaleReading.fromJson(wire['cwa']),
      cwaOld: ScaleReading.fromJson(wire['cwa_old']),
      jma: ScaleReading.fromJson(wire['jma']),
      lpgm: ScaleReading.fromJson(wire['lpgm']),
      mmi: ScaleReading.fromJson(wire['mmi']),
      csis: wire.object('csis', ScaleReading.fromJson),
      pgaGal: wire.number('pga_gal'),
      pgaAxisGal: wire.number('pga_axis_gal'),
      pgvCmS: wire.number('pgv_cm_s'),
    );
  }

  /// The reading on [scale]; null when that scale could not be computed.
  ScaleReading? on(IntensityScaleId scale) => switch (scale) {
    IntensityScaleId.cwa => cwa,
    IntensityScaleId.cwaOld => cwaOld,
    IntensityScaleId.jma => jma,
    IntensityScaleId.lpgm => lpgm,
    IntensityScaleId.mmi => mmi,
    IntensityScaleId.csis => csis,
  };
}

/// One station of the intensity map.
@wireModel
abstract class StationIntensity with _$StationIntensity {
  /// [station] is `NET.STA`. [instrument] is the one read, `NET.STA.LOC.` plus
  /// band and instrument letters. [start]–[end] is the span read. [scales] is
  /// present when [status] is `ok`.
  const factory StationIntensity({
    required String station,
    required String name,
    required double lat,
    required double lon,
    required String instrument,
    required IntensityStatus status,
    required double start,
    required double end,
    required bool triaxial,
    required StationScales? scales,
  }) = _StationIntensity;

  /// Reads one station.
  factory StationIntensity.fromJson(Object? json) {
    final wire = Wire(json);
    return StationIntensity(
      station: wire.text('station'),
      name: wire.text('name'),
      lat: wire.number('lat', double.nan),
      lon: wire.number('lon', double.nan),
      instrument: wire.text('instrument'),
      status: wire.choice(
        'status',
        IntensityStatus.values,
        IntensityStatus.noData,
      ),
      start: wire.number('start'),
      end: wire.number('end'),
      triaxial: wire.flag('triaxial'),
      scales: wire.object('scales', StationScales.fromJson),
    );
  }
}

/// Every station with data in the window and a place, by code. A station
/// without data is not listed.
@wireModel
abstract class IntensityMapView with _$IntensityMapView {
  /// [total] stations are listed, [measured] of them read. [cached]: answered
  /// from the engine's cache.
  const factory IntensityMapView({
    required int id,
    required double t0,
    required double t1,
    required int total,
    required int measured,
    required bool cached,
    required List<StationIntensity> stations,
  }) = _IntensityMapView;

  /// Reads one map.
  factory IntensityMapView.fromJson(Object? json) {
    final wire = Wire(json);
    return IntensityMapView(
      id: wire.integer('id'),
      t0: wire.number('t0'),
      t1: wire.number('t1'),
      total: wire.integer('total'),
      measured: wire.integer('measured'),
      cached: wire.flag('cached'),
      stations: wire.objects('stations', StationIntensity.fromJson),
    );
  }
}

/// The look of a rendered report or map image.
enum ReportTheme implements WireEnum {
  /// Dark. The default.
  dark('dark'),

  /// Light.
  light('light');

  const ReportTheme(this.wire);

  @override
  final String wire;
}
