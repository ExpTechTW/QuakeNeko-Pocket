/// Where things are on the map: cameras, the box around some points, the
/// camera that shows it, and the pixels of a place.
///
/// Worked out here and not asked of the native map. A fit through the plugin
/// can abort the process on iOS while the view has no size, and a tap can be
/// matched to a mark without a round trip.
library;

import 'dart:math' as math;
import 'dart:ui' show Offset, Size;

import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart' show EdgeInsets;
import 'package:quakeneko_pocket/core/display/channels.dart' show LatLon;

export 'package:quakeneko_pocket/core/display/channels.dart' show LatLon;

/// The side of the whole world at zoom 0, px.
const double _world = 512;

/// The latitude where Web Mercator ends.
const double _maxLat = 85.051129;

/// What the map looks at. North is always up and the map is never tilted.
@immutable
class MapCamera {
  /// The place [center] in the middle, at [zoom].
  const MapCamera(this.center, this.zoom);

  /// The place in the middle.
  final LatLon center;

  /// MapLibre's zoom: the world is 512 * 2^zoom px wide.
  final double zoom;

  @override
  bool operator ==(Object other) =>
      other is MapCamera && other.center == center && other.zoom == zoom;

  @override
  int get hashCode => Object.hash(center, zoom);

  @override
  String toString() => 'MapCamera(${center.lat}, ${center.lon}, z$zoom)';
}

/// A box of places.
@immutable
class MapBounds {
  /// From the south-west to the north-east corner.
  const MapBounds({
    required this.south,
    required this.west,
    required this.north,
    required this.east,
  });

  /// The box around [points]; null without any that is finite.
  static MapBounds? of(Iterable<LatLon> points) {
    var south = double.infinity;
    var west = double.infinity;
    var north = double.negativeInfinity;
    var east = double.negativeInfinity;
    for (final (:lat, :lon) in points) {
      if (!lat.isFinite || !lon.isFinite) continue;
      south = math.min(south, lat);
      north = math.max(north, lat);
      west = math.min(west, lon);
      east = math.max(east, lon);
    }
    if (!south.isFinite) return null;
    return MapBounds(south: south, west: west, north: north, east: east);
  }

  /// The southern edge, degrees.
  final double south;

  /// The western edge, degrees.
  final double west;

  /// The northern edge, degrees.
  final double north;

  /// The eastern edge, degrees.
  final double east;

  /// Whether [at] is inside, the edges included.
  bool contains(LatLon at) =>
      at.lat >= south && at.lat <= north && at.lon >= west && at.lon <= east;

  @override
  bool operator ==(Object other) =>
      other is MapBounds &&
      other.south == south &&
      other.west == west &&
      other.north == north &&
      other.east == east;

  @override
  int get hashCode => Object.hash(south, west, north, east);

  @override
  String toString() => 'MapBounds($south, $west, $north, $east)';
}

/// The camera that shows all of [bounds] in a map of [size] with [padding]
/// left free, no closer than [maxZoom]. Null while the map has no room.
MapCamera? fitCamera(
  MapBounds bounds, {
  required Size size,
  EdgeInsets padding = EdgeInsets.zero,
  double maxZoom = 22,
  double minZoom = 0,
}) {
  final width = size.width - padding.horizontal;
  final height = size.height - padding.vertical;
  if (width <= 0 || height <= 0) return null;
  final west = _x(bounds.west);
  final east = _x(bounds.east);
  final top = _y(bounds.north);
  final bottom = _y(bounds.south);
  final scale = math.min(
    width / ((east - west) * _world),
    height / ((bottom - top) * _world),
  );
  // One point has no extent: the scale is infinite, and the zoom its limit.
  final fitted = scale.isFinite ? math.log(scale) / math.ln2 : maxZoom;
  final zoom = fitted.clamp(minZoom, maxZoom);
  final world = _world * math.pow(2, zoom);
  // The box goes in the middle of what the padding leaves.
  final dx = (padding.right - padding.left) / 2 / world;
  final dy = (padding.bottom - padding.top) / 2 / world;
  return MapCamera((
    lat: _lat((top + bottom) / 2 + dy),
    lon: _lon((west + east) / 2 + dx),
  ), zoom);
}

/// The pixels of places, for one camera and one map size.
@immutable
class MapProjection {
  /// What a map of [size] shows with [camera].
  const MapProjection(this.camera, this.size);

  /// What the map looks at.
  final MapCamera camera;

  /// The map's size.
  final Size size;

  double get _scale => _world * math.pow(2, camera.zoom);

  /// Where [at] is, from the map's top left corner.
  Offset offsetOf(LatLon at) => Offset(
    size.width / 2 + (_x(at.lon) - _x(camera.center.lon)) * _scale,
    size.height / 2 + (_y(at.lat) - _y(camera.center.lat)) * _scale,
  );

  /// The place under [offset].
  LatLon placeAt(Offset offset) => (
    lat: _lat(_y(camera.center.lat) + (offset.dy - size.height / 2) / _scale),
    lon: _lon(_x(camera.center.lon) + (offset.dx - size.width / 2) / _scale),
  );

  /// How far apart two places are, px.
  double distance(LatLon a, LatLon b) =>
      Offset(_x(a.lon) - _x(b.lon), _y(a.lat) - _y(b.lat)).distance * _scale;

  /// The camera at [zoom] that keeps the place under [at] where it is.
  MapCamera zoomedAround(Offset at, double zoom) {
    final next = MapProjection(MapCamera(camera.center, zoom), size);
    final moved = next.offsetOf(placeAt(at)) - at;
    return MapCamera(next.placeAt(size.center(Offset.zero) + moved), zoom);
  }
}

/// How much closer the map gets when a wheel turns [delta] px, positive down,
/// or two fingers on a [trackpad] do. As MapLibre GL has it on the desktop.
double wheelZoomStep(double delta, {bool trackpad = false}) {
  final turned = delta.abs() / (trackpad ? 100 : 450);
  final step = 1 - math.log(1 + math.exp(-turned)) / math.ln2;
  return delta > 0 ? -step : step;
}

/// Metres per px at the latitude [lat].
double metresPerPixel(double lat, double zoom) =>
    2 *
    math.pi *
    6378137 *
    math.cos(lat * math.pi / 180) /
    (_world * math.pow(2, zoom));

/// A scale bar: a round distance and how wide it is.
typedef ScaleBar = ({double width, String label});

/// The widest bar of a round distance that fits [maxWidth] at [camera].
ScaleBar scaleBar(MapCamera camera, {double maxWidth = 96}) {
  final perPixel = metresPerPixel(camera.center.lat, camera.zoom);
  final widest = perPixel * maxWidth;
  if (!widest.isFinite || widest <= 0) return (width: maxWidth, label: '');
  final metres = _roundBelow(widest);
  final label = metres >= 1000
      ? '${_trim(metres / 1000)} km'
      : '${_trim(metres)} m';
  return (width: metres / perPixel, label: label);
}

String _trim(double value) => value == value.roundToDouble()
    ? value.toStringAsFixed(0)
    : value.toStringAsPrecision(1);

/// 1, 2, 3, 5 or 10 times a power of ten, no more than [value].
double _roundBelow(double value) {
  final power = math.pow(10, (math.log(value) / math.ln10).floor()).toDouble();
  final lead = value / power;
  final digit = lead >= 10
      ? 10
      : lead >= 5
      ? 5
      : lead >= 3
      ? 3
      : lead >= 2
      ? 2
      : 1;
  return power * digit;
}

double _x(double lon) => (lon + 180) / 360;

double _lon(double x) => x * 360 - 180;

double _y(double lat) {
  final phi = lat.clamp(-_maxLat, _maxLat) * math.pi / 180;
  return 0.5 - math.log(math.tan(math.pi / 4 + phi / 2)) / (2 * math.pi);
}

double _lat(double y) =>
    (2 * math.atan(math.exp((1 - 2 * y) * math.pi)) - math.pi / 2) *
    180 /
    math.pi;
