/// When the review desk locates by itself.
library;

import 'package:quakeneko_pocket/core/display/event_panel.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';

/// How long the inputs of a location must stay unchanged before the desk
/// locates. A quick series of edits locates once, this long after the last.
const Duration locateSettle = Duration(seconds: 5);

/// The settings a `locate` of [event] would run with: station terms only where
/// the model has them.
LocateSettings effectiveLocate(
  LocateSettings settings,
  List<VelocityModelView> models,
) => settings.copyWith(
  stationTerms:
      settings.stationTerms && hasStationTerms(models, settings.model),
);

/// Everything a location of [event] depends on, as one text: the event, the
/// model, its station terms and every pick. [settings] are [effectiveLocate].
String locateInputKey(EventView event, LocateSettings settings) {
  final picks = [
    for (final pick in event.picks)
      '${pick.id}:${pick.nslc}:${pick.phase}:'
          '${pick.time.toStringAsFixed(4)}:${pick.weight}',
  ]..sort();
  return '${event.currentId}|${settings.model}|${settings.stationTerms}|'
      '${picks.join(',')}';
}

/// Whether an origin that names [originModel] is what locating with [settings]
/// ([effectiveLocate]) gives.
///
/// Besides the model itself that is one the engine puts in its place when the
/// picks fit it clearly better, or when the chosen one does not cover the
/// stations: a global table, or the model of another region. Such a stand-in
/// has no station terms and is never 3-D.
bool locatedWith(
  String originModel,
  LocateSettings settings,
  List<VelocityModelView> models,
) {
  final LocateSettings(:model, :stationTerms) = settings;
  if (originModel == model) return true;
  final chosen = velocityModel(models, model);
  if (chosen != null &&
      originModel == '${chosen.name}${stationTerms ? termsSuffix : ''}') {
    return true;
  }
  for (final located in models) {
    if (located.name != originModel) continue;
    return located.kind != VelocityModelKind.grid3d &&
        switch (located.scope) {
          VelocityModelScope.global => true,
          VelocityModelScope.regional => located.region != chosen?.region,
          _ => false,
        };
  }
  return false;
}

/// The key of the location [event] is due for with [settings]
/// ([effectiveLocate]), or null when none is due.
///
/// One is due without an origin, after an edit, and after the solver was
/// changed. The inputs that were tried last, [lastAttempt], are not tried
/// again: they failed, or they are the ones the origin has.
String? dueLocate(
  EventView? event,
  LocateSettings settings,
  List<VelocityModelView> models, {
  required String? lastAttempt,
}) {
  if (event == null ||
      event.pending != null ||
      event.prerequisites.locate != null) {
    return null;
  }
  final origin = event.origin;
  final due =
      origin == null ||
      event.originStale ||
      !locatedWith(origin.velocityModel, settings, models);
  if (!due) return null;
  final key = locateInputKey(event, settings);
  return key == lastAttempt ? null : key;
}
