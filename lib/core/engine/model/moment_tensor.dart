/// Moment tensors: the regional waveform inversion and the W phase.
library;

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quakeneko_pocket/core/engine/model/wire.dart';

part 'moment_tensor.freezed.dart';

/// One nodal plane, degrees.
@wireModel
abstract class FocalPlaneView with _$FocalPlaneView {
  /// Strike, dip and rake.
  const factory FocalPlaneView({
    @Default(0) double strike,
    @Default(0) double dip,
    @Default(0) double rake,
  }) = _FocalPlaneView;

  /// Reads one plane.
  factory FocalPlaneView.fromJson(Object? json) {
    final wire = Wire(json);
    return FocalPlaneView(
      strike: wire.number('strike'),
      dip: wire.number('dip'),
      rake: wire.number('rake'),
    );
  }
}

/// One station's waveform fit. Every list has three entries, `[N, E, Z]`; an
/// entry is null when that component was not used.
@wireModel
abstract class CmtFitView with _$CmtFitView {
  /// [cc] are correlation coefficients; [obs] and [syn] downsampled
  /// displacement traces over the window.
  const factory CmtFitView({
    required String station,
    required String loc,
    required double distKm,
    required double azDeg,
    required double shiftS,
    required double windowFromS,
    required double windowLenS,
    required List<double?> cc,
    required List<List<double>?> obs,
    required List<List<double>?> syn,
  }) = _CmtFitView;

  /// Reads one fit.
  factory CmtFitView.fromJson(Object? json) {
    final wire = Wire(json);
    return CmtFitView(
      station: wire.text('station'),
      loc: wire.text('loc'),
      distKm: wire.number('dist_km'),
      azDeg: wire.number('az_deg'),
      shiftS: wire.number('shift_s'),
      windowFromS: wire.number('window_from_s'),
      windowLenS: wire.number('window_len_s'),
      cc: _three(wire['cc'], doubleOrNull),
      obs: _three(wire['obs'], _trace),
      syn: _three(wire['syn'], _trace),
    );
  }
}

/// A moment tensor solution.
///
/// The W phase is the same shape with [misfit] set: there `mw` is Mww,
/// `depthKm` the centroid depth its search chose, `shiftS` the centroid delay
/// and the band the W passband.
@wireModel
abstract class CmtView with _$CmtView {
  /// [mt] are the six components in the engine's order. [vr] is the variance
  /// reduction, [dc] the double-couple share. [bandLo] and [bandHi] are Hz.
  /// [misfit] is the RMS residual over the RMS data, 0–1, null for the
  /// regional inversion.
  const factory CmtView({
    required double lat,
    required double lon,
    required double depthKm,
    required double shiftS,
    required List<double> mt,
    required double m0,
    required double? mw,
    required double dc,
    required FocalPlaneView plane1,
    required FocalPlaneView plane2,
    required double? vr,
    required int nSta,
    required int nComp,
    required double? gapDeg,
    required double bandLo,
    required double bandHi,
    required String quality,
    @Default(<CmtFitView>[]) List<CmtFitView> fits,
    double? misfit,
  }) = _CmtView;

  /// Reads a `CmtView` or a `WphaseView`.
  factory CmtView.fromJson(Object? json) {
    final wire = Wire(json);
    final mt = wire.samples('mt');
    return CmtView(
      lat: wire.number('lat'),
      lon: wire.number('lon'),
      depthKm: wire.number('depth_km'),
      shiftS: wire.number('shift_s'),
      // A beach ball reads all six by index.
      mt: mt.length == 6 ? mt : const [0, 0, 0, 0, 0, 0],
      m0: wire.number('m0'),
      mw: wire.numberOrNull('mw'),
      dc: wire.number('dc'),
      plane1:
          wire.object('plane1', FocalPlaneView.fromJson) ??
          const FocalPlaneView(),
      plane2:
          wire.object('plane2', FocalPlaneView.fromJson) ??
          const FocalPlaneView(),
      vr: wire.numberOrNull('vr'),
      nSta: wire.integer('n_sta'),
      nComp: wire.integer('n_comp'),
      gapDeg: wire.numberOrNull('gap_deg'),
      bandLo: wire.number('band_lo'),
      bandHi: wire.number('band_hi'),
      quality: wire.text('quality'),
      fits: wire.objects('fits', CmtFitView.fromJson),
      misfit: wire.numberOrNull('misfit'),
    );
  }
}

List<double>? _trace(Object? raw) => raw is List ? samplesOf(raw) : null;

List<T?> _three<T>(Object? raw, T? Function(Object?) read) =>
    List<T?>.unmodifiable([
      for (var i = 0; i < 3; i++)
        raw is List && i < raw.length ? read(raw[i]) : null,
    ]);
