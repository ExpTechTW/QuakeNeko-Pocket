/// Magnitudes of an event: the rows, the headline, and why one is missing.
library;

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quakeneko_pocket/core/engine/model/message.dart';
import 'package:quakeneko_pocket/core/engine/model/wire.dart';

part 'magnitude.freezed.dart';

/// Why a magnitude is only a lower bound. `qn_engine` decides; the page has
/// one sentence per value.
enum MagnitudeBoundReason implements WireEnum {
  /// The Brune spectral Mw reached 6.0.
  spectralSaturation('spectral_saturation'),

  /// The fitted Mw corner is at most twice the lowest usable frequency.
  cornerBelowBand('corner_below_band'),

  /// The implied stress drop exceeds 100 MPa, so the corner is not the
  /// source's.
  stressDropImplausible('stress_drop_implausible'),

  /// The lowest fitted frequency sits at the 0.2 Hz floor at most stations.
  plateauBelowBand('plateau_below_band'),

  /// The 3 s P-window Pd saturates at Mpd 6.0.
  pdSaturation('pd_saturation'),

  /// Wood-Anderson ML and ML* saturate at 6.5.
  mlSaturation('ml_saturation'),

  /// The 5 s displacement Mj saturates at 8.0.
  mjSaturation('mj_saturation'),

  /// mb saturates at 6.0.
  mbSaturation('mb_saturation'),

  /// mB_BB saturates at 8.0.
  mbBbSaturation('mb_bb_saturation'),

  /// Ms_20 saturates at 8.0.
  ms20Saturation('ms_20_saturation'),

  /// Ms_BB saturates at 8.0.
  msBbSaturation('ms_bb_saturation'),

  /// The P-wave moment magnitude Mwp saturates at 7.5.
  mwpSaturation('mwp_saturation'),

  /// A reason this build has no sentence for.
  unknown('');

  const MagnitudeBoundReason(this.wire);

  @override
  final String wire;

  /// Null when the engine gave no reason.
  static MagnitudeBoundReason? parse(Object? raw) =>
      raw is String ? wireEnum(values, raw, unknown) : null;
}

/// An event's one magnitude, as the event list, the monitor and the role chip
/// show it.
@wireModel
abstract class HeadlineMagnitude with _$HeadlineMagnitude {
  /// [lowerBound] means the method saturates here and the true magnitude may
  /// be larger (`≥6.6`). [warnings] say why the value may be inaccurate; an
  /// automatic event has none, the engine sends them for the workspace only.
  const factory HeadlineMagnitude({
    required double value,
    required String type,
    @Default(false) bool lowerBound,
    @Default(<MessageView>[]) List<MessageView> warnings,
  }) = _HeadlineMagnitude;

  /// Reads one headline.
  factory HeadlineMagnitude.fromJson(Object? json) {
    final wire = Wire(json);
    return HeadlineMagnitude(
      value: wire.number('value'),
      type: wire.text('type'),
      lowerBound: wire.flag('lower_bound'),
      warnings: wire.objects('warnings', MessageView.fromJson),
    );
  }

  /// The headline of an object's field, null when the field is not an object
  /// or carries no number: an `M 0.0` nobody measured must not be shown.
  static HeadlineMagnitude? of(Wire wire, String key) {
    final json = jsonMapOrNull(wire[key]);
    if (json == null || doubleOrNull(json['value']) == null) return null;
    return HeadlineMagnitude.fromJson(json);
  }
}

/// One magnitude scale's row (`EventView.magnitudes`).
@wireModel
abstract class MagnitudeView with _$MagnitudeView {
  /// [value] is null when it could not be determined. [stations] are the
  /// deduplicated `NET.STA` codes used. [outOfRegion]: the epicentre is
  /// outside the region the scale was calibrated on. [deepSource]: Mj only,
  /// the focus is below the formula's 60 km. [preferred] is null when the
  /// sender did not say; read it through [preferredMagnitude].
  const factory MagnitudeView({
    required String magType,
    required double? value,
    required double? uncertainty,
    required int nUsed,
    @Default(<String>[]) List<String> stations,
    @Default(false) bool lowerBound,
    @Default(false) bool outOfRegion,
    @Default(false) bool deepSource,
    MagnitudeBoundReason? boundReason,
    @Default(<MessageView>[]) List<MessageView> warnings,
    bool? preferred,
  }) = _MagnitudeView;

  /// Reads one row.
  factory MagnitudeView.fromJson(Object? json) {
    final wire = Wire(json);
    final preferred = wire['preferred'];
    return MagnitudeView(
      magType: wire.text('mag_type'),
      value: wire.numberOrNull('value'),
      uncertainty: wire.numberOrNull('uncertainty'),
      nUsed: wire.integer('n_used'),
      stations: wire.texts('stations'),
      lowerBound: wire.flag('lower_bound'),
      outOfRegion: wire.flag('out_of_region'),
      deepSource: wire.flag('deep_source'),
      boundReason: MagnitudeBoundReason.parse(wire['bound_reason']),
      warnings: wire.objects('warnings', MessageView.fromJson),
      preferred: preferred is bool ? preferred : null,
    );
  }
}

/// The event's headline magnitude: the row the engine marked, else, from a
/// sender that marks none, the first with a value. Null when none has one.
MagnitudeView? preferredMagnitude(List<MagnitudeView> magnitudes) {
  final marked = magnitudes.any((mag) => mag.preferred != null);
  for (final mag in magnitudes) {
    if (mag.value == null) continue;
    if (!marked || mag.preferred == true) return mag;
  }
  return null;
}

/// Why a magnitude scale has no value.
///
/// [MagnitudeDiagnosticView.reason] keeps the engine's code: the set grows
/// with every scale and the page looks its label up by code. The two below are
/// the ones whose detail is structured.
abstract final class MagnitudeReasons {
  /// No usable response; the detail counts stations by why.
  static const noResponse = 'no_response';

  /// Too few stations; the detail counts the ones left out by why.
  static const tooFewStations = 'too_few_stations';
}

/// Why an uncomputed magnitude could not be determined.
@wireModel
abstract class MagnitudeDiagnosticView with _$MagnitudeDiagnosticView {
  /// [detail]'s form depends on [reason]: a range (`≤150 km`, `20°–100°`), a
  /// count list (`no_poles_zeros=8;gaps=2`), an epoch second or an error text.
  const factory MagnitudeDiagnosticView({
    required String magType,
    required String reason,
    required String? detail,
    required int nValid,
    required int minStations,
  }) = _MagnitudeDiagnosticView;

  /// Reads one diagnostic.
  factory MagnitudeDiagnosticView.fromJson(Object? json) {
    final wire = Wire(json);
    return MagnitudeDiagnosticView(
      magType: wire.text('mag_type'),
      reason: wire.text('reason'),
      detail: wire.textOrNull('detail'),
      nValid: wire.integer('n_valid'),
      minStations: wire.integer('min_stations'),
    );
  }
}
