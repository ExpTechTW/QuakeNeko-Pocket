/// When the review desk builds 3-D travel-time tables by itself.
library;

import 'package:quakeneko_pocket/core/display/event_panel.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/nslc.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';

/// How long the picked stations must stay the same before their tables are
/// asked for.
///
/// Shorter than `locateSettle`: the location that follows the same edit then
/// finds the tables that were on the disk already, which load at once.
const Duration tablesSettle = Duration(seconds: 2);

/// The most stations whose tables are built without a question, counted from
/// the app's start and over every desk.
///
/// What bounds it is memory. The engine never lets go of a finished table: each
/// holds 8.2 MB until the app ends, so 30 hold 250 MB. The one being built takes
/// about 300 MB more. A process that built 30 peaked at 740 MB on a Mac, whose
/// allocator keeps freed blocks; with 200 it would hold 1.6 GB, and iOS ends an
/// app for less. The time is the smaller matter: 6 s a station on a fast core of
/// an M4 Max and 22 s on a slow one, one station after the other. None of it was
/// measured on a phone.
///
/// It bounds what the desk asks for, not what the engine does. On a desk whose
/// tables were asked for once, by the switch or the button, the engine asks for
/// the picked stations of every later 3-D location, however many they are.
const int autoTablesLimit = 30;

/// Whether the engine builds a table for [station]: it knows where it is, and
/// it is in the tables' domain or within a degree of it (`Domain::default` and
/// `TableBuilder::inside` in the engine).
bool _hasTables(Station station) {
  final Station(:lat, :lon, :elevM) = station;
  return lat != null &&
      lon != null &&
      elevM != null &&
      lat >= 19.5 &&
      lat <= 28 &&
      lon >= 117 &&
      lon <= 126;
}

/// The stations to build tables for now, by `NET.STA`: all that [event] has
/// picks on, or none when nothing is due.
///
/// Due is a set with a station that this desk has not [asked] for, once the
/// event can be located and no job holds it. Never more than [autoTablesLimit]
/// with those already [held]. [stations] are the ones the engine knows. When it
/// knows none of the picked ones it would build for every station of the data,
/// so then nothing is due either.
Set<String> dueTables(
  EventView? event,
  LocateSettings settings,
  List<VelocityModelView> models,
  List<Station> stations, {
  required Set<String> asked,
  required Set<String> held,
}) {
  if (event == null ||
      event.pending != null ||
      event.prerequisites.locate != null ||
      !buildsTables(models, settings.model)) {
    return const {};
  }
  final picks = {for (final pick in event.picks) stationKey(pick.nslc)};
  final picked = {
    for (final station in stations)
      if (picks.contains(station.code) && _hasTables(station)) station.code,
  };
  return asked.containsAll(picked) ||
          held.union(picked).length > autoTablesLimit
      ? const {}
      : picked;
}
