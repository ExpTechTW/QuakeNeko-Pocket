import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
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
    ValueChanged<MapTouch>? onLongPress,
    ValueChanged<MapTouch?>? onHover,
    ValueChanged<Rect>? onBox,
    bool boxing = false,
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
              onLongPress: onLongPress,
              onHover: onHover,
              onBox: onBox,
              boxing: boxing,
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
    expect(touch!.mouse, isFalse);
  });

  group('with a mouse', () {
    Offset at(WidgetTester tester, Offset local) =>
        tester.getTopLeft(find.byType(QnMap)) + local;

    Future<void> wheel(WidgetTester tester, Offset local, double dy) async {
      final mouse = TestPointer(9, PointerDeviceKind.mouse)
        ..hover(at(tester, local));
      await tester.sendEventToBinding(mouse.scroll(Offset(0, dy)));
      await tester.pump();
    }

    testWidgets('a wheel zooms around the pointer', (tester) async {
      native = useFakeMap();
      await pump(tester);
      const local = Offset(250, 40);
      final place = controller.projection!.placeAt(local);
      await wheel(tester, local, -100);
      final (camera, duration) = native.moves.last;
      expect(camera.zoom, closeTo(6.5 + wheelZoomStep(-100), 1e-9));
      expect(duration, Duration.zero);
      expect(controller.projection!.offsetOf(place).dx, closeTo(250, 1e-6));
      expect(controller.projection!.offsetOf(place).dy, closeTo(40, 1e-6));
      await wheel(tester, local, 1e6);
      expect(controller.camera.value.zoom, closeTo(5.65, 0.01));
    });

    testWidgets('a camera that is past does not take a turn back', (
      tester,
    ) async {
      native = useFakeMap();
      await pump(tester);
      await wheel(tester, const Offset(150, 100), -100);
      // The native map answers the first turn after the second was sent.
      native.pan(start);
      await wheel(tester, const Offset(150, 100), -100);
      expect(
        controller.camera.value.zoom,
        closeTo(6.5 + 2 * wheelZoomStep(-100), 1e-9),
      );
    });

    testWidgets('two fingers on a trackpad zoom, and the list around it '
        'stays', (tester) async {
      native = useFakeMap();
      final scroll = ScrollController();
      addTearDown(scroll.dispose);
      await tester.pumpWidget(
        MaterialApp(
          theme: qnThemeData(brightness: Brightness.dark),
          home: ListView(
            controller: scroll,
            children: [
              SizedBox(height: 300, child: QnMap(controller: controller)),
              const SizedBox(height: 2000),
            ],
          ),
        ),
      );
      await tester.pumpAndSettle();
      Future<TestGesture> fingers() async {
        final fingers = await tester.createGesture(
          kind: PointerDeviceKind.trackpad,
        );
        await fingers.panZoomStart(const Offset(200, 150));
        return fingers;
      }

      var swipe = await fingers();
      await swipe.panZoomUpdate(
        const Offset(200, 150),
        pan: const Offset(0, -40),
      );
      await swipe.panZoomEnd();
      await tester.pump();
      expect(controller.camera.value.zoom, lessThan(6.5));
      expect(scroll.offset, 0);

      // The native map has the pinch.
      final before = controller.camera.value;
      swipe = await fingers();
      await swipe.panZoomUpdate(
        const Offset(200, 150),
        pan: const Offset(0, -4),
        scale: 1.4,
      );
      await swipe.panZoomEnd();
      await tester.pump();
      expect(controller.camera.value, before);
    });

    testWidgets('it says where it stands, and that it has left', (
      tester,
    ) async {
      native = useFakeMap();
      final hovers = <MapTouch?>[];
      MapTouch? touch;
      await pump(tester, onHover: hovers.add, onTap: (it) => touch = it);
      final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
      await mouse.addPointer(location: Offset.zero);
      addTearDown(mouse.removePointer);
      await mouse.moveTo(at(tester, const Offset(150, 100)));
      expect(hovers.last!.at.lat, closeTo(start.center.lat, 1e-6));
      expect(hovers.last!.mouse, isTrue);
      await mouse.down(at(tester, const Offset(150, 100)));
      native.tap(start.center);
      expect(touch!.mouse, isTrue);
      await mouse.up();
      // A finger is not where the mouse is.
      final finger = await tester.startGesture(
        at(tester, const Offset(20, 20)),
      );
      expect(hovers.last, isNull);
      native.tap(start.center);
      expect(touch!.mouse, isFalse);
      await finger.up();
      await mouse.moveTo(at(tester, const Offset(150, 100)));
      expect(hovers.last, isNotNull);
      await mouse.moveTo(Offset.zero);
      expect(hovers.last, isNull);
    });

    testWidgets('the second button is a long press', (tester) async {
      native = useFakeMap();
      final pressed = <MapTouch>[];
      await pump(tester, onLongPress: pressed.add);
      await tester.tapAt(
        at(tester, const Offset(150, 100)),
        kind: PointerDeviceKind.mouse,
        buttons: kSecondaryButton,
      );
      expect(pressed.single.at.lat, closeTo(start.center.lat, 1e-6));
      expect(pressed.single.mouse, isTrue);
      await tester.tapAt(
        at(tester, const Offset(150, 100)),
        kind: PointerDeviceKind.mouse,
      );
      expect(pressed, hasLength(1));
    });

    testWidgets('a drag with Shift draws a box, or zooms to it', (
      tester,
    ) async {
      native = useFakeMap();
      Future<void> drag({PointerDeviceKind kind = PointerDeviceKind.mouse}) =>
          tester.dragFrom(
            at(tester, const Offset(50, 50)),
            const Offset(100, 50),
            kind: kind,
          );
      await pump(tester);
      await drag();
      expect(native.moves, isEmpty);
      await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
      await drag(kind: PointerDeviceKind.touch);
      expect(native.moves, isEmpty);
      final middle = controller.projection!.placeAt(const Offset(100, 75));
      await drag();
      await tester.pump();
      final (camera, _) = native.moves.single;
      expect(camera.center.lon, closeTo(middle.lon, 1e-6));
      // 300 px for the 100 that were in the box.
      expect(camera.zoom, closeTo(6.5 + 1.585, 0.001));

      final boxes = <Rect>[];
      await pump(tester, onBox: boxes.add);
      await drag();
      await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
      expect(boxes, [const Rect.fromLTRB(50, 50, 150, 100)]);
      expect(native.moves, hasLength(1));
    });

    testWidgets('it still zooms while a drag draws boxes', (tester) async {
      native = useFakeMap();
      final boxes = <Rect>[];
      await pump(tester, boxing: true, onBox: boxes.add);
      await wheel(tester, const Offset(150, 100), -100);
      expect(controller.camera.value.zoom, greaterThan(6.5));
      for (final kind in [PointerDeviceKind.touch, PointerDeviceKind.mouse]) {
        await tester.dragFrom(
          at(tester, const Offset(50, 50)),
          const Offset(100, 50),
          kind: kind,
        );
      }
      expect(boxes, hasLength(2));
      expect(boxes.toSet(), hasLength(1));
    });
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
