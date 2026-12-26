/// The station tree as a list of rows: what is shown, in which order, and
/// what is folded.
library;

import 'package:quakeneko_pocket/core/display/channels.dart';
import 'package:quakeneko_pocket/core/display/station_health.dart';
import 'package:quakeneko_pocket/core/engine/model/sources.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';

/// One row of the tree.
sealed class TreeRow {
  const TreeRow(this.key);

  /// Unique in the tree, and the same after a refresh.
  final String key;
}

/// Says that the stations are ordered by distance.
final class DistanceHeading extends TreeRow {
  /// The heading.
  const DistanceHeading() : super('by-distance');
}

/// One source and how its link is.
final class SourceHeading extends TreeRow {
  /// The heading of the source [id].
  SourceHeading({
    required this.id,
    required this.name,
    required this.phase,
    required this.count,
    required this.open,
  }) : super('source $id');

  /// The source.
  final String id;

  /// Its name.
  final String name;

  /// Its link.
  final LinkPhase phase;

  /// How many of its stations are listed.
  final int count;

  /// Whether they are shown.
  final bool open;
}

/// One network, under a source or on its own.
final class NetworkHeading extends TreeRow {
  /// The heading of [net].
  NetworkHeading({
    required this.netKey,
    required this.net,
    required this.count,
    required this.open,
    required this.nested,
  }) : super('net $netKey');

  /// What [TreeFolds.toggleNet] takes.
  final String netKey;

  /// The network code.
  final String net;

  /// How many of its stations are listed.
  final int count;

  /// Whether they are shown.
  final bool open;

  /// Whether it stands under a source.
  final bool nested;
}

/// One station.
final class StationRow extends TreeRow {
  /// The row of [station].
  StationRow({
    required this.station,
    required this.treeKey,
    required this.open,
    required this.nested,
    this.health,
    this.km,
  }) : super('station $treeKey');

  /// The station, with the channels its source streams.
  final Station station;

  /// What [TreeFolds.toggleStation] takes.
  final String treeKey;

  /// Whether its instruments are shown.
  final bool open;

  /// Whether it stands under a source.
  final bool nested;

  /// Its health, on the monitor wall.
  final StationHealth? health;

  /// Its epicentral distance, when the list is ordered by it.
  final double? km;
}

/// One instrument of an open station.
final class InstrumentRow extends TreeRow {
  /// The row of [instrument].
  InstrumentRow({
    required this.station,
    required this.instrument,
    required this.nested,
    required String treeKey,
  }) : super('instrument $treeKey ${instrument.loc}.${instrument.band}');

  /// The station it belongs to.
  final Station station;

  /// The instrument.
  final Instrument instrument;

  /// Whether it stands under a source.
  final bool nested;
}

/// Starts the streams a server offers for the search.
final class ServerHeading extends TreeRow {
  /// The heading over [count] streams.
  const ServerHeading({required this.count, required this.divided})
    : super('server');

  /// How many streams.
  final int count;

  /// Whether stations stand above it.
  final bool divided;
}

/// One station a server offers and the app does not subscribe to.
final class ServerStationRow extends TreeRow {
  /// The row of [group].
  ServerStationRow(this.group) : super('server ${group.code}');

  /// Its streams.
  final ServerStreams group;
}

/// The streams of one station that a server offers.
class ServerStreams {
  /// The [streams] of [code].
  const ServerStreams({required this.code, required this.streams});

  /// `NET.STA`.
  final String code;

  /// The channel keys, as the server listed them.
  final List<String> streams;

  /// What to draw after subscribing them all: the verticals, else the first.
  List<String> get shown => verticalChannelsOf(streams);

  /// `00.BHZ`, or `BHZ` without a location.
  static String labelOf(String nslc) {
    final parts = nslc.split('.');
    final loc = parts.length > 2 ? parts[2] : '';
    final cha = parts.length > 3 ? parts[3] : '';
    return loc.isEmpty ? cha : '$loc.$cha';
  }
}

/// [streams] by station, in the order the stations first appear.
List<ServerStreams> serverStreamsByStation(Iterable<String> streams) {
  final groups = <String, List<String>>{};
  for (final nslc in streams) {
    final parts = nslc.split('.');
    final code = '${parts.first}.${parts.length > 1 ? parts[1] : ''}';
    (groups[code] ??= []).add(nslc);
  }
  return [
    for (final MapEntry(key: code, value: list) in groups.entries)
      ServerStreams(code: code, streams: list),
  ];
}

/// What the user folded and unfolded.
///
/// Only the user does, after the first list: a station whose last chip was
/// turned off stays open, so the chip does not vanish from under the finger.
class TreeFolds {
  /// Sources and networks start open, stations closed.
  const TreeFolds({
    this.openStations = const {},
    this.closedSources = const {},
    this.closedNets = const {},
  });

  /// Tree keys, and the codes of the stations that started open.
  final Set<String> openStations;

  /// Source ids.
  final Set<String> closedSources;

  /// `NetworkHeading.netKey`s.
  final Set<String> closedNets;

  /// Whether the station [code] at [treeKey] is open.
  bool isOpen(String treeKey, String code) =>
      openStations.contains(treeKey) || openStations.contains(code);

  /// Opens the station [code] at [treeKey], or closes it.
  TreeFolds toggleStation(String treeKey, String code) => TreeFolds(
    openStations: isOpen(treeKey, code)
        ? openStations.difference({treeKey, code})
        : {...openStations, treeKey},
    closedSources: closedSources,
    closedNets: closedNets,
  );

  /// Folds the source [id], or unfolds it.
  TreeFolds toggleSource(String id) => TreeFolds(
    openStations: openStations,
    closedSources: _toggled(closedSources, id),
    closedNets: closedNets,
  );

  /// Folds the network [netKey], or unfolds it.
  TreeFolds toggleNet(String netKey) => TreeFolds(
    openStations: openStations,
    closedSources: closedSources,
    closedNets: _toggled(closedNets, netKey),
  );

  static Set<String> _toggled(Set<String> set, String item) =>
      set.contains(item) ? set.difference({item}) : {...set, item};
}

/// What the tree is built from.
class TreeInput {
  /// [sources] are the live engine's; a desk's stations are its loaded data
  /// and never one of theirs, so it passes none. [health] is null on the desk,
  /// and [level] keeps the stations of one level. [epicentre] orders the
  /// stations by distance.
  const TreeInput({
    required this.stations,
    this.sources = const [],
    this.query = '',
    this.health,
    this.level,
    this.epicentre,
    this.streams = const [],
    this.folds = const TreeFolds(),
  });

  /// Every station of the window.
  final List<Station> stations;

  /// The live sources.
  final List<SourceStatusView> sources;

  /// The text in the search field.
  final String query;

  /// The health of each station by code.
  final Map<String, StationHealth>? health;

  /// The level to keep.
  final StatusLevel? level;

  /// Where the current event is.
  final LatLon? epicentre;

  /// The streams a server offers for [query].
  final List<String> streams;

  /// What is folded.
  final TreeFolds folds;

  /// Whether the user looks for something.
  bool get searching => query.trim().isNotEmpty;

  /// Whether the list is cut down: then every group is open.
  bool get narrowing => searching || (health != null && level != null);
}

/// The rows of the tree for [input]; empty when nothing is left to show.
List<TreeRow> stationTree(TreeInput input) {
  final TreeInput(:stations, :health, :epicentre, :folds, :searching) = input;
  final narrowing = input.narrowing;
  final level = health == null ? null : input.level;

  List<Station> kept(List<Station> found) =>
      health == null ? found : filterByHealth(found, health, level);

  final rows = <TreeRow>[];
  void station(
    Station station, {
    required String treeKey,
    bool nested = false,
    double? km,
  }) {
    final open = searching || folds.isOpen(treeKey, station.code);
    rows.add(
      StationRow(
        station: station,
        treeKey: treeKey,
        open: open,
        nested: nested,
        health: health?[station.code],
        km: km,
      ),
    );
    if (!open) return;
    for (final instrument in instrumentsOf(station)) {
      rows.add(
        InstrumentRow(
          station: station,
          instrument: instrument,
          nested: nested,
          treeKey: treeKey,
        ),
      );
    }
  }

  void networks(List<Station> found, {String? source}) {
    for (final (:net, stations: members) in networksOf(found)) {
      final netKey = source == null ? net : '$source/$net';
      final open = narrowing || !folds.closedNets.contains(netKey);
      rows.add(
        NetworkHeading(
          netKey: netKey,
          net: net,
          count: members.length,
          open: open,
          nested: source != null,
        ),
      );
      if (!open) continue;
      for (final item in members) {
        station(
          item,
          treeKey: source == null ? item.code : '$source/${item.code}',
          nested: source != null,
        );
      }
    }
  }

  final groups = sourcesOf(stations, input.sources);
  if (groups.isNotEmpty) {
    final needle = input.query.trim().toLowerCase();
    for (final group in groups) {
      // A search that names the source keeps all of it.
      final found = kept(
        group.name.toLowerCase().contains(needle)
            ? group.stations
            : filterStations(group.stations, needle),
      );
      if (found.isEmpty) continue;
      final open = narrowing || !folds.closedSources.contains(group.id);
      rows.add(
        SourceHeading(
          id: group.id,
          name: group.name,
          phase: group.phase,
          count: found.length,
          open: open,
        ),
      );
      if (open) networks(found, source: group.id);
    }
  } else {
    final found = kept(filterStations(stations, input.query));
    if (found.isNotEmpty && epicentre != null) {
      rows.add(const DistanceHeading());
      for (final (station: item, :km) in stationsByDistance(found, epicentre)) {
        station(item, treeKey: item.code, km: km);
      }
    } else {
      networks(found);
    }
  }

  if (searching && input.streams.isNotEmpty) {
    rows
      ..add(
        ServerHeading(count: input.streams.length, divided: rows.isNotEmpty),
      )
      ..addAll(serverStreamsByStation(input.streams).map(ServerStationRow.new));
  }
  return rows;
}

/// The codes of [stations] that have a channel in [shown]: the ones that
/// start open.
Set<String> stationsWithRows(Iterable<Station> stations, Set<String> shown) => {
  for (final station in stations)
    if (station.nslcKeys.any(shown.contains)) station.code,
};

/// The most stations one server advertises.
int availableStationCount(Iterable<SourceStatusView> sources) => sources.fold(
  0,
  (most, source) =>
      source.availableStations > most ? source.availableStations : most,
);
