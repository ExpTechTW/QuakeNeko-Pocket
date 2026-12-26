import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/app/theme/qn_theme.dart';
import 'package:quakeneko_pocket/shared/map/map_view.dart';

import '../../support/fake_map.dart';

const start = MapCamera((lat: 23.65, lon: 121), 6.5);
const layer = <String, Object?>{
  'id': 'dots',
  'type': 'symbol',
  'source': 'dots',
};

GeoJson dots(String code) => featureCollection([
  pointFeature((lat: 24, lon: 121), {'code': code}),
]);

MapOverlay overlayOf(GeoJson data) => MapOverlay(
  layers: const [layer],
  sources: {'dots': data},
  images: [MapImage(name: 'mark', size: const Size(9, 9), paint: (_, _) {})],
);

void main() {
  late FakeMap native;
  late QnMapController controller;

  setUp(() => controller = QnMapController(start));
  tearDown(() => controller.dispose());

  Future<void> pump(
    WidgetTester tester, {
    MapOverlay overlay = MapOverlay.none,
    MapBase base = MapBase.standard,
    bool visible = true,
    Brightness theme = Brightness.dark,
    ValueChanged<MapTouch>? onTap,
  }) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: qnThemeData(brightness: theme),
        home: Center(
          child: SizedBox(
            width: 300,
            height: 200,
            child: QnMap(
              controller: controller,
              base: base,
              overlay: overlay,
              visible: visible,
              onTap: onTap,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('writes the images, then the data, and only what is new', (
    tester,
  ) async {
    native = useFakeMap();
    final first = dots('A');
    await pump(tester, overlay: overlayOf(first));
    expect(native.layers.last, 'dots');
    expect(native.images.keys, ['mark']);
    expect(native.features('dots'), [
      {'code': 'A'},
    ]);
    await pump(tester, overlay: overlayOf(first));
    expect(native.writes, ['dots']);
    await pump(tester, overlay: overlayOf(dots('B')));
    expect(native.writes, ['dots', 'dots']);
    expect(native.features('dots').single['code'], 'B');
  });

  testWidgets('gives a new style everything again', (tester) async {
    native = useFakeMap();
    final overlay = overlayOf(dots('A'));
    await pump(tester, overlay: overlay);
    await pump(tester, overlay: overlay, base: MapBase.terrain);
    expect(native.layers, contains('terrain-hillshade'));
    expect(native.features('dots').single['code'], 'A');
    expect(native.images.keys, ['mark']);
    await pump(
      tester,
      overlay: overlay,
      base: MapBase.terrain,
      theme: Brightness.light,
    );
    // The theme's own transition builds the page several times.
    expect(native.writes, ['dots', 'dots', 'dots']);
  });

  testWidgets('leaves a hidden map alone and catches up once', (tester) async {
    native = useFakeMap();
    await pump(tester, overlay: overlayOf(dots('A')));
    await pump(tester, overlay: overlayOf(dots('B')), visible: false);
    expect(native.paused, isTrue);
    await pump(tester, overlay: overlayOf(dots('C')), visible: false);
    expect(native.writes, ['dots']);
    await pump(tester, overlay: overlayOf(dots('D')));
    expect(native.paused, isFalse);
    expect(native.writes, ['dots', 'dots']);
    expect(native.features('dots').single['code'], 'D');
  });

  testWidgets('stops drawing while the app is in the background', (
    tester,
  ) async {
    native = useFakeMap();
    await pump(tester);
    for (final state in [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
    await tester.pump();
    expect(native.paused, isTrue);
    for (final state in [
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
    await tester.pump();
    expect(native.paused, isFalse);
  });

  testWidgets('a fit waits for the size, and moves at once when hidden', (
    tester,
  ) async {
    native = useFakeMap();
    const bounds = MapBounds(south: 22, west: 120, north: 25, east: 122);
    controller.fit(bounds, duration: const Duration(milliseconds: 400));
    await pump(tester);
    final camera = fitCamera(
      bounds,
      size: const Size(300, 200),
      padding: const EdgeInsets.all(28),
    )!;
    expect(native.moves, [(camera, const Duration(milliseconds: 400))]);
    expect(controller.camera.value, camera);
    await pump(tester, visible: false);
    controller.move(start, duration: const Duration(milliseconds: 600));
    await tester.pump();
    expect(native.moves.last, (start, Duration.zero));
  });

  testWidgets('a tap comes with the pixels of the map', (tester) async {
    native = useFakeMap();
    MapTouch? touch;
    await pump(tester, onTap: (it) => touch = it);
    native.tap(start.center);
    expect(touch!.at, start.center);
    expect(touch!.projection.offsetOf(start.center), const Offset(150, 100));
  });

  testWidgets('shows the scale and who made the data', (tester) async {
    native = useFakeMap();
    await pump(tester, base: MapBase.streets);
    expect(find.text('50 km'), findsOneWidget);
    expect(find.textContaining('OpenStreetMap'), findsOneWidget);
    native.pan(const MapCamera((lat: 23.65, lon: 121), 9));
    await tester.pump();
    expect(find.text('10 km'), findsOneWidget);
  });
}
