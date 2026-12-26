/// What the waves show when another event is opened: the vertical channels of
/// its stations, nearest first, over the event's scope.
library;

import 'dart:math' as math;

import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/nslc.dart';
import 'package:quakeneko_pocket/core/engine/model/pick.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';
import 'package:quakeneko_pocket/core/workspace/review.dart';

/// One channel per instrument (`NET.STA.LOC` with band and instrument code):
/// its `Z`, else its first. Instruments keep the order they first appear in.
List<String> verticalChannels(Iterable<String> channels) {
  final chosen = <String, String>{};
  for (final nslc in channels) {
    final id = Nslc.tryParse(nslc);
    if (id == null) continue;
    final band = id.cha.substring(0, id.cha.length - 1);
    chosen.update(
      '${id.net}.${id.sta}.${id.loc}.$band',
      (current) =>
          !current.endsWith('Z') && id.cha.endsWith('Z') ? nslc : current,
      ifAbsent: () => nslc,
    );
  }
  return chosen.values.toList();
}

/// The catalogue's epicentre, else the located one, else null.
({double lat, double lon})? epicentreOf(EventView event) {
  if (event.reference case EventReference(:final lat, :final lon)
      when lat.isFinite && lon.isFinite) {
    return (lat: lat, lon: lon);
  }
  if (event.origin case OriginView(:final lat?, :final lon?)
      when lat.isFinite && lon.isFinite) {
    return (lat: lat, lon: lon);
  }
  return null;
}

/// Great-circle distance, km.
double distanceKm(double lat1, double lon1, double lat2, double lon2) {
  const rad = math.pi / 180;
  final dLat = (lat2 - lat1) * rad;
  final dLon = (lon2 - lon1) * rad;
  final a =
      math.pow(math.sin(dLat / 2), 2) +
      math.cos(lat1 * rad) *
          math.cos(lat2 * rad) *
          math.pow(math.sin(dLon / 2), 2);
  return 2 * 6371 * math.asin(math.min(1, math.sqrt(a)));
}

/// [channels] by their station's distance from [epicentre]; without one, by the
/// station's first pick. Stations with neither go last, in their given order.
List<String> sortChannels(
  List<String> channels,
  List<Station> stations,
  ({double lat, double lon})? epicentre, [
  List<PickItem> picks = const [],
]) {
  final rank = <String, double>{};
  if (epicentre != null) {
    for (final station in stations) {
      if (station case Station(:final lat?, :final lon?)
          when lat.isFinite && lon.isFinite) {
        rank[station.code] = distanceKm(epicentre.lat, epicentre.lon, lat, lon);
      }
    }
  } else {
    for (final pick in picks) {
      if (!pick.time.isFinite) continue;
      rank.update(
        stationKey(pick.nslc),
        (first) => math.min(first, pick.time),
        ifAbsent: () => pick.time,
      );
    }
  }
  double rankOf(int index) =>
      rank[stationKey(channels[index])] ?? double.infinity;
  // List.sort is not stable.
  final order = [for (var i = 0; i < channels.length; i += 1) i]
    ..sort((a, b) {
      final byRank = rankOf(a).compareTo(rankOf(b));
      return byRank != 0 ? byRank : a - b;
    });
  return [for (final index in order) channels[index]];
}

/// The rows of an opened event, nearest first; empty before its scope has
/// channels.
List<String> eventRows(EventView event, List<Station> stations) => sortChannels(
  verticalChannels(event.scope?.channels ?? const []),
  stations,
  epicentreOf(event),
  event.picks,
);

/// The window an opened event fixes the waves on: its scope, else the review
/// window around the catalogue time, else null.
({double t0, double t1})? loadWindow(EventView event) {
  if (event.scope case EventScope(:final t0, :final t1) when t1 > t0) {
    return (t0: t0, t1: t1);
  }
  final time = event.reference?.time;
  return time != null && time.isFinite ? reviewWindow(time) : null;
}
