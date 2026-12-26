/// The channel lists behind the station tree, the presets and the map: which
/// instruments a station has, which channels an action takes, and how the
/// stations are grouped, searched and ordered.
library;

import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:quakeneko_pocket/core/engine/model/nslc.dart';
import 'package:quakeneko_pocket/core/engine/model/sources.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';

/// A point on the map, degrees.
typedef LatLon = ({double lat, double lon});

/// The place [lat], [lon]; null unless both are finite.
LatLon? placeOf(double? lat, double? lon) =>
    lat != null && lon != null && lat.isFinite && lon.isFinite
    ? (lat: lat, lon: lon)
    : null;

/// Where [station] stands; null when its coordinates are not known.
LatLon? latLonOf(Station station) => placeOf(station.lat, station.lon);

/// Great-circle distance in km, on a sphere of 6371 km.
double distanceKm(LatLon a, LatLon b) {
  const rad = math.pi / 180;
  final sinLat = math.sin((b.lat - a.lat) * rad / 2);
  final sinLon = math.sin((b.lon - a.lon) * rad / 2);
  final h =
      sinLat * sinLat +
      math.cos(a.lat * rad) * math.cos(b.lat * rad) * sinLon * sinLon;
  return 2 * 6371 * math.asin(math.min(1, math.sqrt(h)));
}

/// `9 km`, `128 km`: an epicentral distance in whole kilometres.
String distanceText(double km) => '${km.round()} km';

/// One component of an instrument.
@immutable
class Component {
  /// [code] is what follows the band and instrument codes (`Z`, `N`, `E`,
  /// `1`, `2`), `?` when nothing does; [nslc] the whole channel key.
  const Component({required this.code, required this.nslc});

  /// The last letter of the channel code.
  final String code;

  /// `NET.STA.LOC.CHA`.
  final String nslc;

  @override
  bool operator ==(Object other) =>
      other is Component && other.code == code && other.nslc == nslc;

  @override
  int get hashCode => Object.hash(code, nslc);

  @override
  String toString() => 'Component($code, $nslc)';
}

/// One sensor of a station: a location with a band and instrument code.
@immutable
class Instrument {
  /// The sensor at [loc] whose channels start with [band].
  const Instrument({
    required this.loc,
    required this.band,
    required this.components,
  });

  /// The location code, empty when there is none.
  final String loc;

  /// The first two letters of its channel codes.
  final String band;

  /// Z, N, E, 1, 2, 3 first, then the others as the station lists them.
  final List<Component> components;

  /// `00 BH`, or `HH` without a location.
  String get label => loc.isEmpty ? band : '$loc $band';

  /// Its vertical channel.
  String? get vertical {
    for (final item in components) {
      if (item.code == 'Z') return item.nslc;
    }
    return null;
  }

  /// The key of every component.
  List<String> get nslcs => [for (final item in components) item.nslc];

  @override
  bool operator ==(Object other) =>
      other is Instrument &&
      other.loc == loc &&
      other.band == band &&
      listEquals(other.components, components);

  @override
  int get hashCode => Object.hash(loc, band, Object.hashAll(components));

  @override
  String toString() => 'Instrument($label, $components)';
}

const _componentOrder = ['Z', 'N', 'E', '1', '2', '3'];

int _componentRank(String code) {
  final index = _componentOrder.indexOf(code);
  return index < 0 ? _componentOrder.length : index;
}

/// The instruments of [station] in the order it lists them.
List<Instrument> instrumentsOf(Station station) {
  final found = <(String, String), List<Component>>{};
  for (final nslc in station.nslcs) {
    final Nslc(:loc, :cha, :key) = nslc;
    final band = cha.length > 2 ? cha.substring(0, 2) : cha;
    final code = cha.length > 2 ? cha.substring(2) : '?';
    final components = found[(loc, band)] ??= [];
    if (!components.any((item) => item.nslc == key)) {
      components.add(Component(code: code, nslc: key));
    }
  }
  return [
    for (final MapEntry(key: (loc, band), value: components) in found.entries)
      Instrument(loc: loc, band: band, components: _byComponent(components)),
  ];
}

/// Dart's sort is not stable, so equal ranks keep their place by index.
List<Component> _byComponent(List<Component> components) {
  final order = [for (final (i, item) in components.indexed) (i, item)]
    ..sort((a, b) {
      final byRank = _componentRank(a.$2.code) - _componentRank(b.$2.code);
      return byRank != 0 ? byRank : a.$1 - b.$1;
    });
  return List.unmodifiable([for (final (_, item) in order) item]);
}

/// The vertical channel of the first instrument that has one, or nothing.
List<String> verticalsOf(Station station) {
  for (final instrument in instrumentsOf(station)) {
    final vertical = instrument.vertical;
    if (vertical != null) return [vertical];
  }
  return const [];
}

/// The channels a tap on a station toggles: its vertical, else the first
/// channel it has, so that every station with channels does something.
List<String> stationClickChannels(Station station) {
  final verticals = verticalsOf(station);
  return verticals.isNotEmpty
      ? verticals
      : channelsOf(station).take(1).toList();
}

/// The broadband and short-period seismic channels of [channels], to subscribe
/// to a whole station; all of them when it has none.
List<String> preferredChannelsForStation(Iterable<String> channels) {
  final seismic = [
    for (final nslc in channels)
      if (_seismicCode.hasMatch(_channelCode(nslc))) nslc,
  ];
  return seismic.isNotEmpty ? seismic : [...channels];
}

final _seismicCode = RegExp(r'^[BHES][HLN].$', caseSensitive: false);

String _channelCode(String nslc) {
  final parts = nslc.split('.');
  return parts.length > 3 ? parts[3] : '';
}

/// Every channel that ends in `Z` in either case, else the first one.
List<String> verticalChannelsOf(Iterable<String> channels) {
  final verticals = [
    for (final nslc in channels)
      if (nslc.toUpperCase().endsWith('Z')) nslc,
  ];
  return verticals.isNotEmpty ? verticals : channels.take(1).toList();
}

/// Every component of the first instrument.
List<String> threeComponentsOf(Station station) =>
    instrumentsOf(station).firstOrNull?.nslcs ?? const [];

/// Every channel of [station].
List<String> channelsOf(Station station) => [
  for (final instrument in instrumentsOf(station)) ...instrument.nslcs,
];

/// Every channel of [stations] once, a station's Z, N and E first.
List<String> allChannelsOf(Iterable<Station> stations) =>
    {for (final station in stations) ...channelsOf(station)}.toList();

/// One vertical channel per station, its first channel when it has none.
List<String> allVerticalsOf(Iterable<Station> stations) =>
    {for (final station in stations) ...stationClickChannels(station)}.toList();

/// The first instrument of every station.
List<String> allPrimaryThreeOf(Iterable<Station> stations) =>
    {for (final station in stations) ...threeComponentsOf(station)}.toList();

/// Every component of [stations] that is not vertical.
List<String> allHorizontalsOf(Iterable<Station> stations) => {
  for (final station in stations)
    for (final instrument in instrumentsOf(station))
      for (final item in instrument.components)
        if (item.code.toUpperCase() != 'Z') item.nslc,
}.toList();

/// Every velocity channel of [stations].
List<String> allVelocityOf(Iterable<Station> stations) => selectChannels(
  stations,
  const ChannelFilterSpec(sensor: ChannelSensor.velocity),
);

/// Every accelerometer channel of [stations].
List<String> allAccelOf(Iterable<Station> stations) => selectChannels(
  stations,
  const ChannelFilterSpec(sensor: ChannelSensor.accel),
);

/// Which components a channel filter takes.
enum ChannelComponent {
  /// Every one.
  all,

  /// The vertical.
  z,

  /// Everything but the vertical.
  horizontal,
}

/// What an instrument measures, read from its second code letter.
enum ChannelSensor {
  /// `H`: BH, HH, SH, EH.
  velocity,

  /// `N` or `L`: a strong-motion instrument.
  accel;

  /// The sensor of an instrument's [band] code.
  static ChannelSensor? of(String band) =>
      switch (band.length > 1 ? band[1].toUpperCase() : '') {
        'H' => velocity,
        'N' || 'L' => accel,
        _ => null,
      };
}

/// How an instrument is sampled, read from its first code letter.
enum ChannelBand {
  /// `B`.
  broadband,

  /// `H`.
  high,

  /// `S` or `E`.
  short;

  /// The band of an instrument's [band] code.
  static ChannelBand? of(String band) =>
      switch (band.isEmpty ? '' : band[0].toUpperCase()) {
        'B' => broadband,
        'H' => high,
        'S' || 'E' => short,
        _ => null,
      };
}

/// The channels a composed preset takes. A null [sensor] or [band] takes every
/// one.
@immutable
class ChannelFilterSpec {
  /// Everything, unless a part is given.
  const ChannelFilterSpec({
    this.component = ChannelComponent.all,
    this.sensor,
    this.band,
    this.primaryOnly = false,
  });

  /// The components it takes.
  final ChannelComponent component;

  /// The sensors it takes.
  final ChannelSensor? sensor;

  /// The bands it takes.
  final ChannelBand? band;

  /// Whether it stops at the first instrument of a station that gives any.
  final bool primaryOnly;

  @override
  bool operator ==(Object other) =>
      other is ChannelFilterSpec &&
      other.component == component &&
      other.sensor == sensor &&
      other.band == band &&
      other.primaryOnly == primaryOnly;

  @override
  int get hashCode => Object.hash(component, sensor, band, primaryOnly);
}

/// The channels of [stations] that [spec] takes, each once.
List<String> selectChannels(
  Iterable<Station> stations,
  ChannelFilterSpec spec,
) {
  final out = <String>{};
  for (final station in stations) {
    for (final instrument in instrumentsOf(station)) {
      final ChannelFilterSpec(:sensor, :band) = spec;
      if (sensor != null && ChannelSensor.of(instrument.band) != sensor) {
        continue;
      }
      if (band != null && ChannelBand.of(instrument.band) != band) continue;
      var added = false;
      for (final item in instrument.components) {
        final vertical = item.code.toUpperCase() == 'Z';
        final wanted = switch (spec.component) {
          ChannelComponent.all => true,
          ChannelComponent.z => vertical,
          ChannelComponent.horizontal => !vertical,
        };
        if (wanted && out.add(item.nslc)) added = true;
      }
      if (spec.primaryOnly && added) break;
    }
  }
  return out.toList();
}

/// The sensors that [stations] have, in the order of [ChannelSensor].
List<ChannelSensor> availableSensorsOf(Iterable<Station> stations) {
  final found = {
    for (final station in stations)
      for (final instrument in instrumentsOf(station))
        ChannelSensor.of(instrument.band),
  };
  return [...ChannelSensor.values.where(found.contains)];
}

/// The bands that [stations] have, in the order of [ChannelBand].
List<ChannelBand> availableBandsOf(Iterable<Station> stations) {
  final found = {
    for (final station in stations)
      for (final instrument in instrumentsOf(station))
        ChannelBand.of(instrument.band),
  };
  return [...ChannelBand.values.where(found.contains)];
}

/// The stations with at least one channel in [rows].
List<Station> shownStationsOf(
  Iterable<WaveRow> rows,
  Iterable<Station> stations,
) {
  final shown = {for (final row in rows) row.nslc};
  if (shown.isEmpty) return const [];
  return [
    for (final station in stations)
      if (station.nslcKeys.any(shown.contains)) station,
  ];
}

/// Whether [rows] shows exactly the channels of [target].
bool sameChannelSet(List<WaveRow> rows, List<String> target) {
  if (rows.length != target.length) return false;
  final shown = {for (final row in rows) row.nslc};
  return target.every(shown.contains);
}

/// Whether [rows] shows every channel [stations] have. Without any channel
/// there is nothing to show, so it does not.
bool allChannelsShown(Iterable<WaveRow> rows, Iterable<Station> stations) {
  final all = allChannelsOf(stations);
  final shown = {for (final row in rows) row.nslc};
  return all.isNotEmpty && all.every(shown.contains);
}

/// The stations of one network.
typedef NetworkGroup = ({String net, List<Station> stations});

/// [stations] by network, in the order the networks first appear.
List<NetworkGroup> networksOf(Iterable<Station> stations) {
  final groups = <String, List<Station>>{};
  for (final station in stations) {
    (groups[station.net] ??= []).add(station);
  }
  return [
    for (final MapEntry(key: net, value: list) in groups.entries)
      (net: net, stations: list),
  ];
}

/// The stations one source streams.
typedef SourceStationGroup = ({
  String id,
  String name,
  LinkPhase phase,
  List<Station> stations,
});

/// [stations] by the source that streams them. A source keeps only the
/// channels it streams, with the station's name and coordinates; what no
/// source has claimed yet goes to the first group, so that no channel is ever
/// missing from the tree. Empty when no source lists a stream, as offline.
List<SourceStationGroup> sourcesOf(
  List<Station> stations,
  Iterable<SourceStatusView> sources,
) {
  final claimed = <String>{};
  final groups = <SourceStationGroup>[];
  for (final source in sources) {
    final allowed = source.streams.toSet();
    if (allowed.isEmpty) continue;
    final list = <Station>[];
    for (final station in stations) {
      final kept = _keepChannels(station, allowed.contains);
      if (kept == null) continue;
      claimed.addAll(kept.nslcKeys);
      list.add(kept);
    }
    if (list.isNotEmpty) {
      groups.add((
        id: source.id,
        name: source.name,
        phase: source.phase,
        stations: list,
      ));
    }
  }
  if (groups.isEmpty) return const [];

  final first = groups.first.stations;
  final where = {for (final (i, station) in first.indexed) station.code: i};
  for (final station in stations) {
    final extra = _keepChannels(station, (key) => !claimed.contains(key));
    if (extra == null) continue;
    final at = where[extra.code];
    if (at == null) {
      first.add(extra);
    } else {
      first[at] = first[at].copyWith(
        channels: [...first[at].channels, ...extra.channels],
      );
    }
  }
  return groups;
}

/// [station] with the channels whose key [keep] takes; null when none is left.
Station? _keepChannels(Station station, bool Function(String key) keep) {
  final channels = [
    for (final (i, key) in station.nslcKeys.indexed)
      if (keep(key)) station.channels[i],
  ];
  if (channels.isEmpty) return null;
  return channels.length == station.channels.length
      ? station
      : station.copyWith(channels: channels);
}

/// The stations whose `NET.STA`, name or channel holds [query]; the same list
/// when it is blank.
List<Station> filterStations(List<Station> stations, String query) {
  final needle = query.trim().toLowerCase();
  if (needle.isEmpty) return stations;
  bool holds(String text) => text.toLowerCase().contains(needle);
  return [
    for (final station in stations)
      if (holds(station.code) ||
          holds(station.name) ||
          station.channels.any(
            (channel) => holds('${channel.loc} ${channel.cha}'),
          ))
        station,
  ];
}

/// A station with its epicentral distance, null without coordinates.
typedef StationDistance = ({Station station, double? km});

/// [stations] nearest to [epicentre] first. Equal distances go by code;
/// stations without coordinates come last, in the order given.
List<StationDistance> stationsByDistance(
  Iterable<Station> stations,
  LatLon epicentre,
) {
  final measured = <(int, StationDistance)>[];
  for (final (index, station) in stations.indexed) {
    final at = latLonOf(station);
    measured.add((
      index,
      (station: station, km: at == null ? null : distanceKm(epicentre, at)),
    ));
  }
  measured.sort((a, b) {
    final (ai, ad) = a;
    final (bi, bd) = b;
    if (ad.km == null || bd.km == null) {
      if (ad.km == null && bd.km == null) return ai - bi;
      return ad.km == null ? 1 : -1;
    }
    final byKm = ad.km!.compareTo(bd.km!);
    if (byKm != 0) return byKm;
    final byCode = ad.station.code.compareTo(bd.station.code);
    return byCode != 0 ? byCode : ai - bi;
  });
  return [for (final (_, item) in measured) item];
}
