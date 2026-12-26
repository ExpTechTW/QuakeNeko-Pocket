/// The history query's station selection, and what it asks each archive for.
///
/// A selected station is a key, `<source id>|NET.STA`: the same station of two
/// archives is two choices.
library;

import 'package:quakeneko_pocket/core/engine/model/history.dart';
import 'package:quakeneko_pocket/core/engine/model/sources.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';

/// The key of the station [code] (`NET.STA`) of source [sourceId].
String historyStationKey(String sourceId, String code) => '$sourceId|$code';

/// The source id of a key, empty when it names none.
String historyKeySource(String key) {
  final bar = key.indexOf('|');
  return bar < 0 ? '' : key.substring(0, bar);
}

/// The `NET.STA` of a key.
String historyKeyStation(String key) => key.substring(key.indexOf('|') + 1);

/// The keys of [selected] whose source is in [sources].
///
/// The keys of a disabled source stay selected for when it is enabled again,
/// but are neither counted nor fetched.
Set<String> listedHistoryKeys(
  List<HistorySourceOption> sources,
  Iterable<String> selected,
) {
  final ids = {for (final source in sources) source.id};
  return {
    for (final key in selected)
      if (ids.contains(historyKeySource(key))) key,
  };
}

/// One target per source, in the sources' order.
///
/// It names the channels of the selected stations [catalogs] lists, and
/// `NET.STA.*.*` for a selected station the catalogue of an FDSN source does
/// not list: the engine then asks that archive's station service for the
/// window. A channel goes to the first source that names it, and a source left
/// with none is dropped.
List<HistoryFetchTarget> buildHistoryTargets(
  List<HistorySourceOption> sources,
  Map<String, HistorySourceCatalog> catalogs,
  Set<String> selected,
) {
  final claimed = <String>{};
  final targets = <HistoryFetchTarget>[];
  for (final source in sources) {
    final channels = <String>[];
    void claim(String nslc) {
      if (claimed.add(nslc)) channels.add(nslc);
    }

    final listed = <String>{};
    for (final station in catalogs[source.id]?.stations ?? const <Station>[]) {
      listed.add(station.code);
      if (selected.contains(historyStationKey(source.id, station.code))) {
        station.nslcKeys.forEach(claim);
      }
    }
    if (source.protocol == SourceProtocol.fdsn) {
      for (final key in selected) {
        if (!key.startsWith('${source.id}|')) continue;
        final code = key.substring(source.id.length + 1);
        if (!listed.contains(code) && code.contains('.')) claim('$code.*.*');
      }
    }
    if (channels.isNotEmpty) {
      targets.add(HistoryFetchTarget(sourceId: source.id, channels: channels));
    }
  }
  return targets;
}

/// The first FDSN archive of [sources], where a hand-off's stations are asked
/// for; the engine knows the fallbacks. Null without one.
String? firstArchive(List<HistorySourceOption> sources) {
  for (final source in sources) {
    if (source.protocol == SourceProtocol.fdsn) return source.id;
  }
  return null;
}

/// [held] with the stations of [found] added, by source.
///
/// A station found again replaces the one held, and each list is in the order
/// of its codes. Gives back [held] itself when nothing was found, so that an
/// empty answer redraws nothing.
Map<String, HistorySourceCatalog> mergeCatalogs(
  Map<String, HistorySourceCatalog> held,
  List<HistorySourceCatalog> found,
) {
  if (found.every((catalog) => catalog.stations.isEmpty)) return held;
  final next = {...held};
  for (final catalog in found) {
    if (catalog.stations.isEmpty) continue;
    final byCode = {
      for (final station in next[catalog.id]?.stations ?? const <Station>[])
        station.code: station,
      for (final station in catalog.stations) station.code: station,
    };
    final codes = byCode.keys.toList()..sort();
    next[catalog.id] = HistorySourceCatalog(
      id: catalog.id,
      stations: List.unmodifiable([for (final code in codes) byCode[code]!]),
      error: null,
    );
  }
  return Map.unmodifiable(next);
}

/// Whether [station] of the source called [sourceName] matches the search
/// [query], which is trimmed and lower-case. An empty one matches all.
bool stationMatches(String query, String sourceName, Station station) =>
    query.isEmpty ||
    [
      sourceName,
      station.code,
      station.name,
      for (final channel in station.channels) channel.cha,
    ].join(' ').toLowerCase().contains(query);
