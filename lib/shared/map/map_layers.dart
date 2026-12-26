/// What a feature draws over the base map: GeoJSON, the layers that style it
/// and the images they name. All of it is data, so it is tested without a map.
library;

import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:quakeneko_pocket/shared/map/map_geo.dart';

/// A GeoJSON object: a feature collection or one of its features.
typedef GeoJson = Map<String, Object?>;

/// One layer of the style, in the MapLibre style language.
typedef StyleLayer = Map<String, Object?>;

/// A feature collection of [features].
GeoJson featureCollection([Iterable<GeoJson> features = const []]) => {
  'type': 'FeatureCollection',
  'features': features.toList(),
};

/// No features.
final GeoJson emptyCollection = featureCollection();

GeoJson _feature(
  String type,
  Object coordinates,
  Map<String, Object?> properties,
) => {
  'type': 'Feature',
  'geometry': {'type': type, 'coordinates': coordinates},
  'properties': properties,
};

List<double> _position(LatLon at) => [at.lon, at.lat];

/// A point at [at].
GeoJson pointFeature(LatLon at, [Map<String, Object?> properties = const {}]) =>
    _feature('Point', _position(at), properties);

/// A line through [points].
GeoJson lineFeature(
  Iterable<LatLon> points, [
  Map<String, Object?> properties = const {},
]) => _feature('LineString', [...points.map(_position)], properties);

/// The area inside [ring], whose last point is its first.
GeoJson polygonFeature(
  Iterable<LatLon> ring, [
  Map<String, Object?> properties = const {},
]) => _feature('Polygon', [
  [...ring.map(_position)],
], properties);

/// An image that a symbol layer names in `icon-image`, drawn here in logical
/// pixels.
@immutable
class MapImage {
  /// The image [name] of [size], drawn by [paint] with the origin at its top
  /// left corner. [version] says when it has to be drawn again: put in it
  /// whatever the drawing depends on, a theme for one.
  const MapImage({
    required this.name,
    required this.size,
    required this.paint,
    this.version = 0,
  });

  /// Its name in the style.
  final String name;

  /// Its size in logical pixels.
  final ui.Size size;

  /// Draws it.
  final void Function(ui.Canvas canvas, ui.Size size) paint;

  /// What the drawing depends on.
  final Object version;

  /// The image as a PNG for a screen of [devicePixelRatio]. Both platforms
  /// read an added image at the screen's own density, so an `icon-size` of 1
  /// shows it in its logical size.
  Future<Uint8List> encode(double devicePixelRatio) async {
    final recorder = ui.PictureRecorder();
    final canvas = ui.Canvas(recorder)..scale(devicePixelRatio);
    paint(canvas, size);
    final picture = recorder.endRecording();
    final image = await picture.toImage(
      (size.width * devicePixelRatio).ceil(),
      (size.height * devicePixelRatio).ceil(),
    );
    picture.dispose();
    try {
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      return data!.buffer.asUint8List();
    } finally {
      image.dispose();
    }
  }

  @override
  bool operator ==(Object other) =>
      other is MapImage &&
      other.name == name &&
      other.size == size &&
      other.version == version;

  @override
  int get hashCode => Object.hash(name, size, version);
}

/// Everything one feature draws over the base.
///
/// [layers] and the keys of [sources] belong to the style: another list builds
/// the style again, which blinks. Make them once per theme, and change what is
/// shown by changing the data in [sources], which is cheap. A source that a
/// layer names has to be in [sources], empty while there is nothing to show.
@immutable
class MapOverlay {
  /// The [layers], bottom to top, over their [sources] and [images].
  const MapOverlay({
    this.layers = const [],
    this.sources = const {},
    this.images = const [],
  });

  /// Nothing.
  static const MapOverlay none = MapOverlay();

  /// The layers, bottom to top.
  final List<StyleLayer> layers;

  /// The data of every source, by the id its layers name. A source is written
  /// to the map when its value is another object, so build a collection once
  /// and keep it while nothing in it changes.
  final Map<String, GeoJson> sources;

  /// The images of the symbol layers.
  final List<MapImage> images;

  /// Both, with [other] drawn on top.
  MapOverlay operator +(MapOverlay other) => MapOverlay(
    layers: [...layers, ...other.layers],
    sources: {...sources, ...other.sources},
    images: [...images, ...other.images],
  );
}
