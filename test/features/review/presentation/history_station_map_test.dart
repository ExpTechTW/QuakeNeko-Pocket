import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/review/presentation/history_query.dart';
import 'package:quakeneko_pocket/features/review/presentation/history_station_map.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/map/map_box_select.dart';
import 'package:quakeneko_pocket/shared/map/map_view.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

import '../../../support/fake_map.dart';
import '../../../support/window_harness.dart';
import '../review_harness.dart';

const String _es = 'earthscope-tw-fdsn';

Map<String, Object?> _station(String sta, double lat, double lon) => {
  'id': {'net': 'TW', 'sta': sta},
  'name': 'Station $sta',
  'lat': lat,
  'lon': lon,
  'elev_m': 0,
  'channels': [
    {'loc': '', 'cha': 'BHZ', 'rate': 100},
  ],
};

List<Object?> _answer(List<Map<String, Object?>> stations) => [
  {'id': _es, 'stations': stations, 'error': null},
];

void main() {
  late FakeMap map;
  late FakeWindow window;
  late HistoryQuery query;

  setUp(() => map = useFakeMap());

  /// The map as the picker shows it, with an answer of three stations.
  Future<AppLocalizations> open(
    WidgetTester tester, {
    Size size = const Size(844, 390),
    AppLanguage language = AppLanguage.en,
    Size? room,
    List<String> selection = const [],
  }) async {
    window = FakeWindow(
      mode: WindowMode.desk,
      stored: {
        'stations': {'history_selection': selection, 'picker_mode': 'map'},
      },
    );
    window.engine.answers['probe_history_region'] = _answer([
      _station('NACB', 24.17, 121.59),
      _station('YULB', 23.39, 121.3),
      _station('TPUB', 23.3, 120.63),
    ]);
    query = HistoryQuery(window.scope);
    addTearDown(query.dispose);
    final l10n = await pumpInWindow(
      tester,
      window,
      ListenableBuilder(
        listenable: query,
        builder: (context, _) => Center(
          child: SizedBox.fromSize(
            size: room,
            child: HistoryStationMap(query: query),
          ),
        ),
      ),
      size: size,
      language: language,
    );
    await pumpWork(tester);
    return l10n;
  }

  Future<void> rest(WidgetTester tester) async {
    await tester.pump(const Duration(milliseconds: 320));
    await pumpWork(tester);
  }

  List<Map<String, Object?>> probes() => [
    for (final (name, args) in window.engine.calls)
      if (name == 'probe_history_region') args,
  ];

  List<Object?> dots(String source) => [
    for (final dot in map.features(source)) dot['sta'],
  ];

  Offset at(WidgetTester tester, double lat, double lon) {
    final camera = map.moves.isEmpty ? null : map.moves.last.$1;
    final box = tester.getRect(find.byType(QnMap));
    final widget = tester.widget<QnMap>(find.byType(QnMap));
    final projection = MapProjection(
      camera ?? widget.controller.camera.value,
      box.size,
    );
    return box.topLeft + projection.offsetOf((lat: lat, lon: lon));
  }

  testOnScreens('draws what the archives have where it looks', (
    tester,
    size,
    language,
  ) async {
    final l10n = await open(tester, size: size, language: language);
    // Not before the camera has rested.
    expect(probes(), isEmpty);
    await rest(tester);
    expect(tester.takeException(), isNull);
    expect(probes(), hasLength(1));
    // All of Taiwan, whatever the shape of the map.
    final asked = probes().single;
    expect(asked['source_ids'], contains(_es));
    expect(asked['min_lat'], lessThan(21.8));
    expect(asked['max_lat'], greaterThan(25.4));
    expect(asked['min_lon'], lessThan(119.9));
    expect(asked['max_lon'], greaterThan(122.1));
    expect(dots('picker-available'), ['NACB', 'TPUB', 'YULB']);
    expect(find.text(l10n.historyMapLegendVerified(n: '3')), findsOneWidget);
    expect(find.text(l10n.reviewDeskMapHint), findsOneWidget);
    expect(find.text(l10n.historyMapScanning), findsNothing);
  });

  testWidgets('a tap selects the nearest station and takes it back', (
    tester,
  ) async {
    final l10n = await open(tester);
    await rest(tester);
    map.tap((lat: 24.15, lon: 121.62));
    await pumpWork(tester);
    expect(query.keys, {'$_es|TW.NACB'});
    expect(dots('picker-selected'), ['NACB']);
    expect(dots('picker-available'), ['TPUB', 'YULB']);
    expect(
      find.textContaining('Station NACB', findRichText: true),
      findsOneWidget,
    );
    expect(find.widgetWithText(QnChip, 'TW.NACB'), findsOneWidget);
    map.tap((lat: 24.17, lon: 121.59));
    await pumpWork(tester);
    expect(query.keys, isEmpty);
    // The open sea is no station.
    map.tap((lat: 22, lon: 124.5));
    await pumpWork(tester);
    expect(query.keys, isEmpty);
    expect(find.text(l10n.reviewDeskMapHint), findsOneWidget);
    // Nothing of this asked the archives again.
    expect(probes(), hasLength(1));
  });

  testWidgets('a box adds what is in it', (tester) async {
    final l10n = await open(tester, selection: ['$_es|TW.NACB']);
    await rest(tester);
    await tester.tap(find.text(l10n.historyMapBoxSelect));
    await tester.pump();
    expect(find.text(l10n.historyMapHintBox), findsOneWidget);
    final from = at(tester, 23.6, 120.3);
    final to = at(tester, 23, 121.6);
    await tester.timedDragFrom(
      from,
      to - from,
      const Duration(milliseconds: 200),
    );
    await pumpWork(tester);
    expect(query.keys, {'$_es|TW.NACB', '$_es|TW.YULB', '$_es|TW.TPUB'});
  });

  testWidgets('a mouse names the station it stands on, and draws a box with '
      'Shift', (tester) async {
    final l10n = await open(tester);
    await rest(tester);
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: at(tester, 22, 124.5));
    addTearDown(mouse.removePointer);
    await mouse.moveTo(at(tester, 24.17, 121.59));
    await tester.pump();
    expect(
      find.textContaining('Station NACB', findRichText: true),
      findsOneWidget,
    );
    await mouse.moveTo(at(tester, 22, 124.5));
    await tester.pump();
    expect(find.text(l10n.reviewDeskMapHint), findsOneWidget);

    await tester.sendKeyDownEvent(LogicalKeyboardKey.shiftLeft);
    await mouse.down(at(tester, 23.6, 120.3));
    await mouse.moveTo(at(tester, 23, 121.6));
    await tester.pump();
    expect(find.byType(MapBox), findsOneWidget);
    await mouse.up();
    await tester.sendKeyUpEvent(LogicalKeyboardKey.shiftLeft);
    await pumpWork(tester);
    expect(find.byType(MapBox), findsNothing);
    expect(query.keys, {'$_es|TW.YULB', '$_es|TW.TPUB'});
  });

  testWidgets('selects every station on the map, and only those', (
    tester,
  ) async {
    final l10n = await open(tester);
    await rest(tester);
    map.pan(const MapCamera((lat: 23.3, lon: 120.9), 8.5));
    await tester.pump();
    await tester.tap(find.text(l10n.historyMapSelectAvailable(n: '3')));
    await pumpWork(tester);
    expect(query.keys, {'$_es|TW.YULB', '$_es|TW.TPUB'});
  });

  testWidgets('asks again where the camera rests, once for each area', (
    tester,
  ) async {
    await open(tester);
    await rest(tester);
    final start = tester
        .widget<QnMap>(find.byType(QnMap))
        .controller
        .camera
        .value;
    for (final lon in [130.0, 135.0, 138.0]) {
      map.pan(MapCamera((lat: 36, lon: lon), 6));
      await tester.pump(const Duration(milliseconds: 100));
    }
    expect(probes(), hasLength(1));
    await rest(tester);
    expect(probes(), hasLength(2));
    // Back where it was: the answer is still held.
    map.pan(start);
    await rest(tester);
    expect(probes(), hasLength(2));
    expect(dots('picker-available'), hasLength(3));

    // A refresh drops everything, and so does another window.
    query.refresh();
    await pumpWork(tester);
    expect(dots('picker-available'), isEmpty);
    await rest(tester);
    expect(probes(), hasLength(3));
    query.step(forward: false);
    await rest(tester);
    expect(probes(), hasLength(4));
    expect(probes().last['t0'], isNot(probes().first['t0']));
  });

  testWidgets('says why there is nothing', (tester) async {
    final l10n = await open(tester);
    await rest(tester);
    window.engine.answers['probe_history_region'] = _answer(const []);
    query.refresh();
    await rest(tester);
    expect(find.text(l10n.historyMapScanNone), findsOneWidget);

    window.engine.answers['probe_history_region'] =
        const EngineCommandException('offline');
    query.refresh();
    await rest(tester);
    expect(find.text(l10n.reviewDeskProbeFailed), findsOneWidget);
    // An area that failed is not an answer.
    window.engine.answers['probe_history_region'] = _answer([
      _station('NACB', 24.17, 121.59),
    ]);
    query.refresh();
    await rest(tester);
    expect(find.text(l10n.reviewDeskProbeFailed), findsNothing);
    expect(dots('picker-available'), ['NACB']);

    // The archives are not asked for half the world.
    final before = probes().length;
    map.pan(const MapCamera((lat: 23, lon: 121), 2));
    await rest(tester);
    expect(find.text(l10n.historyMapZoomInHint), findsOneWidget);
    expect(probes(), hasLength(before));
  });

  testWidgets('goes to Japan, and shows stations there on any map', (
    tester,
  ) async {
    final l10n = await open(tester, room: const Size(560, 180));
    await rest(tester);
    await tester.tap(find.text(l10n.historyMapViewJapan));
    await tester.pump();
    final (camera, duration) = map.moves.single;
    expect(camera.zoom, greaterThanOrEqualTo(3.2));
    expect(camera.center.lon, closeTo(137.25, 0.01));
    expect(duration, isNot(Duration.zero));
    await rest(tester);
    expect(find.text(l10n.historyMapZoomInHint), findsNothing);
    expect(probes(), hasLength(2));
  });

  testWidgets('jumps to a station that was searched for', (tester) async {
    await open(tester);
    await rest(tester);
    window.engine.answers['search_global_stations'] = [
      {
        'net': 'IU',
        'sta': 'MAJO',
        'lat': 36.55,
        'lon': 138.2,
        'elev_m': 0,
        'name': 'Matsushiro',
        'active': true,
        'end_year': null,
      },
    ];
    query
      ..pickerOpen = true
      ..search = 'majo';
    await tester.pump(const Duration(milliseconds: 120));
    await pumpWork(tester);
    // The search also filters the marks.
    expect(dots('picker-available'), isEmpty);
    await tester.tap(find.text('IU.MAJO · Matsushiro'));
    await tester.pump();
    expect(map.moves.single.$1.center, (lat: 36.55, lon: 138.2));
    expect(map.moves.single.$1.zoom, 6.2);
    await rest(tester);
  });

  testWidgets('leaves nothing behind when it closes while it asks', (
    tester,
  ) async {
    await open(tester);
    window.engine.answers['probe_history_region'] = Completer<Object?>().future;
    await tester.pump(const Duration(milliseconds: 320));
    await tester.pumpWidget(const SizedBox());
    expect(tester.takeException(), isNull);
  });

  test('an area across the date line goes from west to east', () {
    const size = Size(400, 200);
    final here = visibleRegion(
      const MapProjection(MapCamera((lat: 0, lon: 179), 5), size),
    );
    expect(here.minLon, inInclusiveRange(170, 179));
    expect(here.maxLon, inInclusiveRange(-180, -170));
    expect(here.minLat, lessThan(0));
    expect(here.maxLat, greaterThan(0));
    final world = visibleRegion(
      const MapProjection(MapCamera((lat: 0, lon: 0), 1), Size(1200, 200)),
    );
    expect((world.minLon, world.maxLon), (-180, 180));
  });
}
