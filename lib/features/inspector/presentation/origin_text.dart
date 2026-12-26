/// How an origin is written on its card, in its details and on the clipboard.
library;

import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/display/event_panel.dart';
import 'package:quakeneko_pocket/core/display/monitor_format.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

/// [value] with its [unit], or a dash without one.
String quantity(double? value, int digits, String unit) {
  final text = fixed(value, digits);
  return text == dash ? text : '$text$unit';
}

/// `23.9520°N 121.6040°E`.
String originPlace(OriginView origin) {
  String degrees(double? value, String positive, String negative) =>
      value == null || !value.isFinite
      ? dash
      : '${fixed(value.abs(), 4)}°${value < 0 ? negative : positive}';
  return '${degrees(origin.lat, 'N', 'S')} ${degrees(origin.lon, 'E', 'W')}';
}

/// The quality letter with its two halves.
String originQuality(OriginView origin) => qualityText(
  quality: origin.quality,
  fit: origin.qualityFit,
  geometry: origin.qualityGeometry,
);

/// Under the depth: its error, `±1.2 km`; where a held depth came from, which
/// has none; both for one from depth phases.
String? depthNote(AppLocalizations l10n, OriginView origin) {
  final mark = DepthMark.of(
    origin.depthSource,
    depthFixed: origin.depthFixed,
  )?.short(l10n);
  final error = depthErrorKm(origin.erzKm, depthFixed: origin.depthFixed);
  final parts = [?mark, if (error != null) '±${fixed(error, 1)} km'];
  return parts.isEmpty ? null : parts.join(' ');
}

/// Why the location is unreliable, null when it is not.
String? originWarning(AppLocalizations l10n, OriginView origin) =>
    !origin.unreliable
    ? null
    : (origin.rms ?? 0) > 3
    ? l10n.inspectorUnreliableRms
    : l10n.inspectorUnreliableErrors;

/// The event in one line, for the clipboard.
String copiedSummary(
  AppLocalizations l10n,
  EventView event,
  OriginView origin, {
  required num offsetSeconds,
}) {
  final magnitude = preferredMagnitude(event.magnitudes);
  return [
    originTime(origin.time, offsetSeconds),
    originPlace(origin),
    l10n.eventpanelDepth(
      depth: depthText(
        l10n,
        origin.depthKm,
        depthFixed: origin.depthFixed,
        source: origin.depthSource,
        digits: 1,
      ),
    ),
    if (magnitude != null)
      magnitudeLabel(
        magnitude.value,
        magnitude.magType,
        lowerBound: magnitude.lowerBound,
      ),
    'RMS ${quantity(origin.rms, 3, ' s')}',
    l10n.eventpanelCopyPhases(p: origin.nP, s: origin.nS, n: origin.nStations),
    originQuality(origin),
  ].join(' · ');
}

/// The catalogue entry the event came from.
String referenceText(
  AppLocalizations l10n,
  EventReference reference, {
  required num offsetSeconds,
}) {
  final depth = reference.depthKm;
  final parts = [
    magnitudeLabel(reference.magnitude, reference.magType),
    localStamp(reference.time, offsetSeconds).split(' ').last,
    reference.place,
    if (depth != null)
      l10n.eventpanelDepth(depth: depthKm(depth, depthFixed: false, digits: 0)),
  ];
  return '${l10n.eventpanelReference} ${parts.join(' · ')}';
}

/// A value of the details, and what its name stands for.
typedef OriginDetail = ({String label, String? hint, String value});

/// Everything the locator says about its result.
List<OriginDetail> originDetails(
  AppLocalizations l10n,
  OriginView origin,
  List<VelocityModelView> models,
) => [
  (
    label: 'ERH',
    hint: l10n.inspectorErh,
    value: quantity(origin.erhKm, 2, ' km'),
  ),
  // A held depth has no error; the locator's 0 is none.
  if (origin.depthFixed)
    (
      label: 'ERZ',
      hint: depthHint(
        l10n,
        depthFixed: true,
        source: origin.depthSource,
        summary: origin.depthPhases,
      ),
      value: l10n.eventpanelDepthFixedShort,
    )
  else
    (
      label: 'ERZ',
      hint: l10n.inspectorErz,
      value: quantity(origin.erzKm, 2, ' km'),
    ),
  (
    label: 'GAP',
    hint: l10n.inspectorGap,
    value: quantity(origin.gapDeg, 0, '°'),
  ),
  (
    label: 'DMIN',
    hint: l10n.inspectorDmin,
    value: quantity(origin.dminKm, 1, ' km'),
  ),
  (
    label: l10n.inspectorPhases,
    hint: null,
    value: '${origin.nP} P / ${origin.nS} S',
  ),
  (label: l10n.inspectorStations, hint: null, value: '${origin.nStations}'),
  (label: l10n.inspectorQuality, hint: null, value: originQuality(origin)),
  (
    label: l10n.inspectorVelocityModel,
    hint: null,
    value: modelLabel(l10n, models, origin.velocityModel),
  ),
];
