/// The stations the history query's map draws.
library;

import 'package:quakeneko_pocket/core/display/channels.dart' show LatLon;
import 'package:quakeneko_pocket/core/engine/model/sources.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';
import 'package:quakeneko_pocket/features/review/domain/history_targets.dart';

/// One station on the map.
final class PickerStation {
  /// [station] of the archive called [sourceName], selected by [key].
  const PickerStation({
    required this.key,
    required this.station,
    required this.at,
    required this.sourceName,
    required this.selected,
  });

  /// What a tap selects.
  final String key;

  /// The station.
  final Station station;

  /// Where it is.
  final LatLon at;

  /// The archive's name.
  final String sourceName;

  /// Whether the query asks for it.
  final bool selected;
}

/// One mark for each station the archives have and [search] finds, in the
/// order of [sources].
///
/// Two archives with the same station share a mark: the selected one's, else
/// the first's. A selected station stays whatever is searched for, and one
/// without coordinates has no mark.
List<PickerStation> pickerStations({
  required List<HistorySourceOption> sources,
  required Map<String, HistorySourceCatalog> catalogs,
  required Set<String> keys,
  String search = '',
}) {
  final needle = search.trim().toLowerCase();
  final byCode = <String, PickerStation>{};
  for (final source in sources) {
    for (final station in catalogs[source.id]?.stations ?? const <Station>[]) {
      final (lat, lon) = (station.lat, station.lon);
      if (lat == null || lon == null || !lat.isFinite || !lon.isFinite) {
        continue;
      }
      final code = station.code;
      final key = historyStationKey(source.id, code);
      final selected = keys.contains(key);
      if (needle.isNotEmpty &&
          !selected &&
          !'${source.name} $code ${station.name}'.toLowerCase().contains(
            needle,
          )) {
        continue;
      }
      final held = byCode[code];
      if (held != null && (held.selected || !selected)) continue;
      byCode[code] = PickerStation(
        key: key,
        station: station,
        at: (lat: lat, lon: lon),
        sourceName: source.name,
        selected: selected,
      );
    }
  }
  return List.unmodifiable(byCode.values);
}
