import 'dart:ui';

import 'package:flutter/painting.dart' show EdgeInsets;
import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/shared/map/map_geo.dart';

const taiwan = MapBounds(south: 21.9, west: 120, north: 25.3, east: 122);

void main() {
  test('boxes the finite points', () {
    expect(
      MapBounds.of(const [
        (lat: 24, lon: 121),
        (lat: double.nan, lon: 0),
        (lat: 23, lon: 122),
      ]),
      const MapBounds(south: 23, west: 121, north: 24, east: 122),
    );
    expect(MapBounds.of(const []), isNull);
    expect(taiwan.contains((lat: 23.5, lon: 121)), isTrue);
    expect(taiwan.contains((lat: 26, lon: 121)), isFalse);
  });

  test('a fit shows the whole box inside the padding, and no less', () {
    const size = Size(300, 200);
    const padding = EdgeInsets.fromLTRB(28, 20, 60, 10);
    final camera = fitCamera(taiwan, size: size, padding: padding)!;
    final projection = MapProjection(camera, size);
    final topLeft = projection.offsetOf((lat: 25.3, lon: 120));
    final bottomRight = projection.offsetOf((lat: 21.9, lon: 122));
    // Taiwan is taller than wide: the height decides.
    expect(topLeft.dy, closeTo(20, 1e-6));
    expect(bottomRight.dy, closeTo(190, 1e-6));
    // The spare width is on both sides of the box, inside the padding.
    expect(topLeft.dx - 28, closeTo(240 - bottomRight.dx, 1e-6));
    expect(topLeft.dx, greaterThan(28));
  });

  test('a fit keeps to its closest zoom, and one place is no fault', () {
    const size = Size(300, 200);
    expect(fitCamera(taiwan, size: size, maxZoom: 5)!.zoom, 5);
    const place = MapBounds(south: 24, west: 121, north: 24, east: 121);
    final camera = fitCamera(place, size: size, maxZoom: 6.8)!;
    expect(camera.zoom, 6.8);
    expect(camera.center.lat, closeTo(24, 1e-9));
    expect(camera.center.lon, closeTo(121, 1e-9));
    expect(fitCamera(taiwan, size: Size.zero), isNull);
    expect(
      fitCamera(taiwan, size: size, padding: const EdgeInsets.all(120)),
      isNull,
    );
  });

  test('a pixel and its place are one another', () {
    const projection = MapProjection(
      MapCamera((lat: 23.65, lon: 121), 6.5),
      Size(400, 300),
    );
    expect(projection.offsetOf((lat: 23.65, lon: 121)), const Offset(200, 150));
    const at = (lat: 24.97, lon: 121.5);
    final back = projection.placeAt(projection.offsetOf(at));
    expect(back.lat, closeTo(at.lat, 1e-9));
    expect(back.lon, closeTo(at.lon, 1e-9));
    // One degree of longitude at zoom 0 is 512 / 360 px.
    const world = MapProjection(MapCamera((lat: 0, lon: 0), 0), Size(512, 512));
    expect(
      world.distance((lat: 0, lon: 0), (lat: 0, lon: 1)),
      closeTo(512 / 360, 1e-9),
    );
  });

  test('zooming keeps the place under the pointer', () {
    const projection = MapProjection(
      MapCamera((lat: 23.65, lon: 121), 6.5),
      Size(300, 200),
    );
    const at = Offset(260, 30);
    final place = projection.placeAt(at);
    final next = MapProjection(
      projection.zoomedAround(at, 8),
      const Size(300, 200),
    );
    expect(next.camera.zoom, 8);
    expect(next.offsetOf(place).dx, closeTo(at.dx, 1e-6));
    expect(next.offsetOf(place).dy, closeTo(at.dy, 1e-6));
  });

  test('a wheel zooms out when it turns down, a trackpad more', () {
    expect(wheelZoomStep(0), 0);
    // 2 / (1 + e^(-100 / 450)) times as large.
    expect(wheelZoomStep(-100), closeTo(0.152, 0.001));
    expect(wheelZoomStep(100), -wheelZoomStep(-100));
    expect(wheelZoomStep(-10, trackpad: true), closeTo(0.0704, 0.001));
    // One turn is never more than twice as close.
    expect(wheelZoomStep(-1e6), closeTo(1, 1e-9));
  });

  test('the scale is a round distance that fits', () {
    for (final (zoom, label) in const [
      (1.4, '2000 km'),
      (6.5, '50 km'),
      (9.0, '10 km'),
      (14.0, '300 m'),
    ]) {
      final camera = MapCamera((lat: 23.65, lon: 121), zoom);
      final bar = scaleBar(camera);
      expect(bar.label, label, reason: 'zoom $zoom');
      expect(bar.width, inInclusiveRange(96 / 2.5, 96), reason: 'zoom $zoom');
    }
  });
}
