/// What the map draws, as plain data: the stations, the earthquakes and the
/// circles, each in the order it is drawn, the last on top.
///
/// A place that is not known draws nothing. Every number is the engine's.
library;

import 'dart:math' as math;

import 'package:quakeneko_pocket/core/display/channels.dart';
import 'package:quakeneko_pocket/core/display/status_level.dart';
import 'package:quakeneko_pocket/core/engine/model/catalog.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/magnitude.dart';
import 'package:quakeneko_pocket/core/engine/model/monitor.dart';
import 'package:quakeneko_pocket/core/engine/model/nslc.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';
import 'package:quakeneko_pocket/core/engine/model/workspace_event.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';

/// The place [lat], [lon]; null unless both are finite.
LatLon? placeOf(double? lat, double? lon) =>
    lat != null && lon != null && lat.isFinite && lon.isFinite
    ? (lat: lat, lon: lon)
    : null;

/// Where the event's origin is.
LatLon? originPlace(EventView? event) =>
    placeOf(event?.origin?.lat, event?.origin?.lon);

/// Where the catalogue put the event.
LatLon? referencePlace(EventView? event) =>
    placeOf(event?.reference?.lat, event?.reference?.lon);

/// What the event on the map made of a station, from the bottom to the top of
/// the drawing.
enum StationUse {
  /// Nothing.
  unused,

  /// Its location; or it has a wave row while no event is on the map.
  used,

  /// Its magnitude.
  magnitude,

  /// A quality fault keeps it out.
  excluded,
}

/// A station on the map. [shown]: a channel of it is in the waves. [located]:
/// the event used it for the location only.
typedef StationMark = ({
  String code,
  LatLon at,
  bool shown,
  StatusLevel health,
  StationUse use,
  bool located,
});

/// `NET.STA` of every station with a wave row.
Set<String> shownStations(Iterable<WaveRow> rows) => {
  for (final row in rows) stationOf(row.nslc),
};

/// The stations that located the event on the map: the open event's used
/// arrivals, or its picks while it lists no arrival; without an origin those of
/// the monitor's newest event.
Set<String> locateStations(EventView? event, MonitorCirclesView? monitor) {
  if (originPlace(event) == null) {
    return {...?monitor?.circles.map((circle) => circle.station)};
  }
  final arrivals = event!.origin!.arrivals;
  return arrivals.isEmpty
      ? {for (final pick in event.picks) stationOf(pick.nslc)}
      : {
          for (final arrival in arrivals)
            if (arrival.used) stationOf(arrival.nslc),
        };
}

/// The stations behind the event's headline magnitude, or behind any of its
/// magnitudes when the headline names none; without an origin those of the
/// monitor's newest event.
Set<String> magnitudeStations(EventView? event, MonitorCirclesView? monitor) {
  if (originPlace(event) == null) return {...?monitor?.magnitudeStations};
  final magnitudes = event!.magnitudes;
  final headline = preferredMagnitude(magnitudes)?.stations ?? const [];
  return headline.isNotEmpty
      ? headline.toSet()
      : {
          for (final magnitude in magnitudes)
            if (magnitude.value?.isFinite ?? false) ...magnitude.stations,
        };
}

/// The located [stations]. [qc] is the quality reason of a station; only a
/// fault keeps one out.
List<StationMark> stationMarks(
  Iterable<Station> stations, {
  Set<String> shown = const {},
  Set<String> forMagnitude = const {},
  Set<String> forLocation = const {},
  Map<String, String> qc = const {},
  Map<String, StatusLevel> health = const {},
}) {
  final hasEvent = forLocation.isNotEmpty || forMagnitude.isNotEmpty;
  final byUse = {for (final use in StationUse.values) use: <StationMark>[]};
  for (final station in stations) {
    final at = latLonOf(station);
    if (at == null) continue;
    final code = station.code;
    final inWaves = shown.contains(code);
    final use = isQcFault(qc[code])
        ? StationUse.excluded
        : forMagnitude.contains(code)
        ? StationUse.magnitude
        : (hasEvent ? forLocation.contains(code) : inWaves)
        ? StationUse.used
        : StationUse.unused;
    byUse[use]!.add((
      code: code,
      at: at,
      shown: inWaves,
      health: health[code] ?? StatusLevel.none,
      use: use,
      located: hasEvent && use == StationUse.used,
    ));
  }
  return [for (final marks in byUse.values) ...marks];
}

/// The radius of an earthquake of [magnitude], px: 4 at M3 and below, 3 more
/// for each unit, 18 at most.
double magnitudeRadius(double? magnitude) =>
    magnitude == null || !magnitude.isFinite
    ? 4
    : (4 + 3 * (magnitude - 3)).clamp(4, 18).toDouble();

/// The magnitudes of the legend's size key.
const List<double> magnitudeKey = [3, 5, 7];

/// A catalogue earthquake. [loaded]: the open event came from it.
typedef CatalogMark = ({String id, LatLon at, double radius, bool loaded});

/// The catalogue's [items].
List<CatalogMark> catalogMarks(
  Iterable<CatalogItem> items, {
  String? loadedId,
}) => [
  for (final item in items)
    if (placeOf(item.lat, item.lon) case final at?)
      (
        id: item.id,
        at: at,
        radius: magnitudeRadius(item.magnitude),
        loaded: item.id == loadedId,
      ),
];

/// How far back the map draws automatic events, seconds.
const double autoWindowS = 86400;

/// An automatic event. [newest]: the last one drawn. [opened]: the open event
/// came from it.
typedef AutoMark = ({
  String id,
  LatLon at,
  double radius,
  bool finished,
  bool newest,
  bool opened,
});

/// The automatic events of the 24 hours before [now], the engine's clock or a
/// replay's, oldest first. Without a clock there is no window and nothing is
/// drawn.
List<AutoMark> autoMarks(
  Iterable<AutoEventItem> items, {
  required double? now,
  String? openedId,
}) {
  if (now == null || !now.isFinite) return const [];
  final drawn = [
    for (final item in items)
      if (item.status != AutoEventStatus.withdrawn &&
          placeOf(item.origin.lat, item.origin.lon) != null &&
          item.origin.time.isFinite &&
          item.origin.time >= now - autoWindowS)
        item,
  ]..sort((a, b) => a.origin.time.compareTo(b.origin.time));
  return [
    for (final item in drawn)
      (
        id: item.id,
        at: (lat: item.origin.lat, lon: item.origin.lon),
        radius: magnitudeRadius(item.magnitude?.value),
        finished: item.status == AutoEventStatus.finished,
        newest: identical(item, drawn.last),
        opened: item.id == openedId,
      ),
  ];
}

/// An event of the workspace, `#number`.
typedef WorkspaceMark = ({
  String id,
  LatLon at,
  double radius,
  int number,
  bool current,
});

/// The located [events], the current one last.
List<WorkspaceMark> workspaceMarks(
  Iterable<WorkspaceEvent> events, {
  String? currentId,
}) {
  final marks = <WorkspaceMark>[
    for (final event in events)
      if (placeOf(event.lat, event.lon) case final at?)
        (
          id: event.id,
          at: at,
          radius: magnitudeRadius(event.magnitude?.value),
          number: event.number,
          current: event.id == currentId,
        ),
  ];
  return [
    ...marks.where((mark) => !mark.current),
    ...marks.where((mark) => mark.current),
  ];
}

/// The circle of an arrival: how far from its station the event can be.
/// [dense]: there are so many that each is drawn fainter.
typedef ArrivalCircle = ({
  String station,
  LatLon at,
  bool isP,
  double radiusKm,
  bool dense,
});

/// More circles than this are drawn fainter.
const int denseCircles = 25;

/// The circles of the event on the map, S first so that P lies on top: one per
/// station and phase that located the open event, or without an origin those of
/// the monitor's newest event, with that one's error circle.
({List<ArrivalCircle> circles, ({LatLon at, double radiusKm})? erh})
arrivalCircles(
  EventView? event,
  Map<String, Station> stations,
  MonitorCirclesView? monitor,
) {
  final found = <({String station, LatLon at, bool isP, double radiusKm})>[];
  ({LatLon at, double radiusKm})? erh;
  if (originPlace(event) != null) {
    final seen = <(String, bool)>{};
    for (final arrival in event!.origin!.arrivals) {
      final isP = _isP(arrival.phase);
      if (!arrival.used || isP == null) continue;
      final radius =
          _positive(arrival.radiusKm) ?? _positive(arrival.distanceKm);
      final code = stationOf(arrival.nslc);
      final station = stations[code];
      final at = station == null ? null : latLonOf(station);
      if (radius == null || at == null || !seen.add((code, isP))) continue;
      found.add((station: code, at: at, isP: isP, radiusKm: radius));
    }
  } else if (monitor != null) {
    for (final circle in monitor.circles) {
      final isP = _isP(circle.phase);
      final at = placeOf(circle.lat, circle.lon);
      final radius = _positive(circle.radiusKm);
      if (isP == null || at == null || radius == null) continue;
      found.add((station: circle.station, at: at, isP: isP, radiusKm: radius));
    }
    final at = placeOf(monitor.lat, monitor.lon);
    final radius = _positive(monitor.erhKm);
    if (at != null && radius != null) erh = (at: at, radiusKm: radius);
  }
  found.sort((a, b) {
    if (a.isP != b.isP) return a.isP ? 1 : -1;
    return a.station.compareTo(b.station);
  });
  final dense = found.length > denseCircles;
  return (
    circles: [
      for (final (:station, :at, :isP, :radiusKm) in found)
        (station: station, at: at, isP: isP, radiusKm: radiusKm, dense: dense),
    ],
    erh: erh,
  );
}

bool? _isP(String? phase) => switch (phase) {
  'P' => true,
  'S' => false,
  _ => null,
};

double? _positive(double? value) =>
    value != null && value.isFinite && value > 0 ? value : null;

/// The error circle of the open event's origin, km.
double? originErhKm(EventView? event) =>
    originPlace(event) == null ? null : _positive(event?.origin?.erhKm);

const double _earthKm = 6371;

/// A closed ring at [radiusKm] around [centre] along great circles, of [steps]
/// points from north to east, the first one again at the end.
List<LatLon> circleRing(LatLon centre, double radiusKm, {int steps = 64}) {
  const degrees = 180 / math.pi;
  final angular = radiusKm / _earthKm;
  final phi = centre.lat / degrees;
  final lambda = centre.lon / degrees;
  final sinPhi = math.sin(phi);
  final cosPhi = math.cos(phi);
  final sinAngular = math.sin(angular);
  final cosAngular = math.cos(angular);
  final ring = <LatLon>[];
  for (var i = 0; i < steps; i++) {
    final bearing = 2 * math.pi * i / steps;
    final phi2 = math.asin(
      sinPhi * cosAngular + cosPhi * sinAngular * math.cos(bearing),
    );
    final lambda2 =
        lambda +
        math.atan2(
          math.sin(bearing) * sinAngular * cosPhi,
          cosAngular - sinPhi * math.sin(phi2),
        );
    ring.add((lat: phi2 * degrees, lon: lambda2 * degrees));
  }
  return [...ring, ring.first];
}

/// The outline of a five-pointed star around ([x], [y]), the first tip up.
List<({double x, double y})> starPoints(
  double x,
  double y, {
  required double outer,
  required double inner,
}) => [
  for (var i = 0; i < 10; i++)
    (
      x: x + (i.isEven ? outer : inner) * math.cos(math.pi * (i / 5 - 0.5)),
      y: y + (i.isEven ? outer : inner) * math.sin(math.pi * (i / 5 - 0.5)),
    ),
];
