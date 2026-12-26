import 'package:flutter/gestures.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/map/presentation/locate_overlay.dart';
import 'package:quakeneko_pocket/features/map/presentation/map_legend.dart';
import 'package:quakeneko_pocket/features/map/presentation/map_tab.dart';
import 'package:quakeneko_pocket/features/map/presentation/map_tip.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/map/map_mode.dart';
import 'package:quakeneko_pocket/shared/map/map_view.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

import '../../../core/engine/notices.dart';
import '../../../support/fake_map.dart';
import '../../../support/window_harness.dart';
import '../map_fixtures.dart';

const LatLon _nacb = (lat: 24.17, lon: 121.6);
const LatLon _bare = (lat: 22.5, lon: 119.5);

/// A mode with one source, and every slot filled.
class _Mode extends StatelessWidget {
  const _Mode({required this.page, required this.onTap});

  final Widget Function(BuildContext context, MapModeView mode) page;
  final ValueChanged<MapTouch> onTap;

  static final MapOverlay overlay = MapOverlay(
    layers: const [
      {'id': 'shaking', 'type': 'circle', 'source': 'shaking'},
    ],
    sources: {'shaking': emptyCollection},
  );

  @override
  Widget build(BuildContext context) {
    final config = context.read<WindowScope>().config;
    return ValueListenableBuilder(
      valueListenable: config.map,
      builder: (context, map, _) => page(
        context,
        MapModeView(
          active: map.mode == MapMode.intensity,
          overlay: overlay,
          onTap: onTap,
          picker: MapTool(
            child: const Text('PGA'),
            entries: (_) => [QnMenuItem(label: 'PGA', onPressed: () {})],
          ),
          action: MapTool(
            child: const Text('Share it'),
            entries: (_) => [QnMenuItem(label: 'Share it', onPressed: () {})],
          ),
          tip: (at: _nacb, child: const Text('12 gal')),
          caption: const Text('Measured'),
          legend: const Text('Classes'),
        ),
      ),
    );
  }
}

void main() {
  late FakeMap map;
  late List<String> opened;
  late List<LatLon> modeTaps;
  setUp(() {
    opened = [];
    modeTaps = [];
  });

  Widget tab({bool visible = true, bool intensity = false}) => Scaffold(
    body: MapTab(
      visible: visible,
      onOpenAnalysis: (nslc) => opened.add('analysis $nslc'),
      onOpenHelicorder: (nslc) => opened.add('helicorder $nslc'),
      intensity: intensity
          ? (context, {required map, required visible, required page}) =>
                _Mode(page: page, onTap: (touch) => modeTaps.add(touch.at))
          : null,
    ),
  );

  void push(FakeWindow window, String type, Map<String, Object?> data) =>
      window.engine.addNotice(notice(type, data));

  void pushEvent(FakeWindow window, [Map<String, Object?> over = const {}]) =>
      push(window, 'event', {'event': eventView(over)});

  void pushAuto(FakeWindow window, List<Map<String, Object?>> items) =>
      push(window, 'auto_events', {'items': items});

  Future<AppLocalizations> pump(
    WidgetTester tester,
    FakeWindow window, {
    Size size = const Size(844, 390),
    AppLanguage language = AppLanguage.en,
    bool visible = true,
    bool intensity = false,
    List<String> rows = const [],
  }) async {
    map = useFakeMap();
    window.scope.workspace.applyPreset(rows);
    push(window, 'stations', {
      'stations': [nacbJson, yhnbJson, kmnbJson, sslbJson],
    });
    final l10n = await pumpInWindow(
      tester,
      window,
      tab(visible: visible, intensity: intensity),
      size: size,
      language: language,
    );
    await tester.pumpAndSettle();
    return l10n;
  }

  /// Pumps [tab] again in the same place, as the page does when it folds.
  Future<void> show(
    WidgetTester tester,
    FakeWindow window, {
    required bool visible,
  }) async {
    await pumpInWindow(tester, window, tab(visible: visible));
    await tester.pumpAndSettle();
  }

  List<String> rowsOf(FakeWindow window) => [
    for (final row in window.scope.workspace.state.rows) row.nslc,
  ];

  List<Object?> commandsOf(FakeWindow window) => [
    for (final (name, args) in window.engine.calls)
      if (name == 'event_command') args['cmd'],
  ];

  Future<void> tap(WidgetTester tester, LatLon at) async {
    map.tap(at);
    await tester.pumpAndSettle();
  }

  testWidgets('a tap on a station shows and hides its vertical, and says what '
      'it is', (tester) async {
    final window = FakeWindow();
    await pump(tester, window);
    expect(map.features(MapSource.stations), hasLength(3));

    await tap(tester, _nacb);
    expect(rowsOf(window), isNotEmpty);
    expect(rowsOf(window), everyElement(startsWith('TW.NACB.')));
    expect(find.byType(StationTip), findsOneWidget);
    expect(
      map
          .features(MapSource.stations)
          .firstWhere((item) => item['code'] == 'TW.NACB')['shown'],
      isTrue,
    );

    await tap(tester, _nacb);
    expect(rowsOf(window), isEmpty);
    expect(find.byType(StationTip), findsOneWidget);

    await tap(tester, _bare);
    expect(find.byType(StationTip), findsNothing);
    expect(rowsOf(window), isEmpty);
  });

  testWidgets('a station without channels is named and adds nothing', (
    tester,
  ) async {
    final window = FakeWindow();
    final l10n = await pump(tester, window);
    await tap(tester, (lat: 24.46, lon: 118.39));
    expect(rowsOf(window), isEmpty);
    expect(find.text(l10n.mapNoChannels), findsOneWidget);
  });

  testWidgets('a long press on a station opens its menu', (tester) async {
    final window = FakeWindow();
    final l10n = await pump(tester, window);
    map.longPress(_bare);
    await tester.pumpAndSettle();
    expect(find.byType(QnMenuItem), findsNothing);
    expect(find.text(l10n.stationShowMap), findsNothing);

    map.longPress(_nacb);
    await tester.pumpAndSettle();
    expect(find.text(l10n.stationShowMap), findsOneWidget);
    expect(rowsOf(window), isEmpty);
  });

  testWidgets('a mouse has the tip of what it stands on, and clicks that', (
    tester,
  ) async {
    final window = FakeWindow();
    final l10n = await pump(tester, window);
    final box = tester.getRect(find.byType(QnMap));
    final projection = tester
        .widget<QnMap>(find.byType(QnMap))
        .controller
        .projection!;
    final station = box.topLeft + projection.offsetOf(_nacb);
    Future<void> click(Offset at, {int buttons = kPrimaryButton}) async {
      await tester.tapAt(at, kind: PointerDeviceKind.mouse, buttons: buttons);
      if (buttons == kPrimaryButton) {
        // What the native map says a moment later.
        map.tap(projection.placeAt(at - box.topLeft));
      }
      await tester.pumpAndSettle();
    }

    MouseCursor? cursor() =>
        RendererBinding.instance.mouseTracker.debugDeviceActiveCursor(1);
    final mouse = await tester.createGesture(kind: PointerDeviceKind.mouse);
    await mouse.addPointer(location: box.topLeft + const Offset(5, 5));
    await mouse.moveTo(station);
    await tester.pump();
    expect(find.byType(StationTip), findsOneWidget);
    expect(cursor(), SystemMouseCursors.click);
    // A finger would still mean the station from here.
    await mouse.moveTo(station + const Offset(15, 0));
    await tester.pump();
    expect(find.byType(StationTip), findsNothing);
    expect(cursor(), isNot(SystemMouseCursors.click));
    await mouse.removePointer();

    await click(station + const Offset(15, 0));
    expect(rowsOf(window), isEmpty);
    await click(station);
    expect(rowsOf(window), isNotEmpty);
    expect(find.byType(StationTip), findsNothing, reason: 'the mouse is gone');

    // The menu of the second button. The click that closes it is not one on
    // the station.
    final rows = rowsOf(window);
    await click(station + const Offset(15, 0), buttons: kSecondaryButton);
    expect(find.text(l10n.stationShowMap), findsNothing);
    await click(station, buttons: kSecondaryButton);
    expect(find.text(l10n.stationShowMap), findsOneWidget);
    await click(station);
    expect(find.text(l10n.stationShowMap), findsNothing);
    expect(rowsOf(window), rows);
    await click(station);
    expect(rowsOf(window), isEmpty);
  });

  testWidgets('a tap opens an automatic event and a catalogue earthquake', (
    tester,
  ) async {
    final window = FakeWindow();
    await pump(tester, window);
    push(window, 'stats', {'now': nowS, 'latency': <Object?>[]});
    pushAuto(window, [autoJson('a1', 60)]);
    push(window, 'catalog', {
      'catalog': {
        'state': 'ready',
        'items': [quakeJson('q1', lat: 23, lon: 121)],
      },
    });
    await tester.pumpAndSettle();
    expect(map.features(MapSource.automatic).single, containsPair('id', 'a1'));
    expect(map.features(MapSource.catalog).single, containsPair('id', 'q1'));

    await tap(tester, (lat: 23.85, lon: 121.6));
    expect(find.byType(AutoTip), findsOneWidget);
    await tap(tester, (lat: 23, lon: 121));
    expect(find.byType(CatalogTip), findsOneWidget);
    final commands = commandsOf(window).map((item) => '$item').toList();
    expect(commands, hasLength(2));
    expect(commands.first, contains('a1'));
    expect(commands.last, contains('q1'));
  });

  testWidgets('a tap selects another event of the workspace, not the current '
      'one and not while a job runs', (tester) async {
    final window = FakeWindow(mode: WindowMode.desk);
    await pump(tester, window);
    final first = eventView()['events']! as List<Object?>;
    final events = [
      ...first,
      {
        ...first.single! as Map<String, Object?>,
        'id': 'e2',
        'number': 2,
        'lat': 23.0,
      },
    ];
    pushEvent(window, {'events': events, 'pending': 'locate'});
    await tester.pumpAndSettle();
    expect(map.features(MapSource.workspace), hasLength(2));
    int selections() =>
        commandsOf(window).where((item) => '$item'.contains('select')).length;

    await tap(tester, (lat: 23, lon: 121.6));
    expect(find.byType(WorkspaceTip), findsOneWidget);
    expect(selections(), 0);

    pushEvent(window, {'events': events, 'pending': null});
    await tester.pumpAndSettle();
    await tap(tester, (lat: 23, lon: 121.6));
    expect(selections(), 1);
    await tap(tester, (lat: 23.9, lon: 121.6));
    expect(selections(), 1);
  });

  testWidgets('the switches of the toolbar write the settings, and empty the '
      'sources', (tester) async {
    final window = FakeWindow();
    final l10n = await pump(tester, window, size: const Size(1800, 834));
    push(window, 'catalog', {
      'catalog': {
        'state': 'ready',
        'items': [quakeJson('q1', lat: 23, lon: 121)],
      },
    });
    await tester.pumpAndSettle();
    expect(map.features(MapSource.codes), hasLength(3));
    final layers = map.layers;

    await tester.tap(find.text(l10n.mapShowLabels));
    await tester.tap(find.text(l10n.mapShowCatalog));
    await tester.tap(find.text(l10n.mapShowCircles));
    await tester.pumpAndSettle();
    final settings = window.scope.config.map.value;
    expect(settings.showLabels, isFalse);
    expect(settings.showCatalog, isFalse);
    expect(settings.showCircles, isFalse);
    expect(map.features(MapSource.codes), isEmpty);
    expect(map.features(MapSource.catalog), isEmpty);
    // The stations stay, and the style is the same one.
    expect(map.features(MapSource.stations), hasLength(3));
    expect(map.layers, layers);

    await tester.tap(find.text(l10n.mapBaseTerrain));
    await tester.pumpAndSettle();
    expect(window.scope.config.map.value.base, MapBase.terrain);
    expect(map.layers, isNot(layers));
    expect(map.features(MapSource.stations), hasLength(3));
  });

  testWidgets('what does not fit is in the menu of the toolbar', (
    tester,
  ) async {
    final window = FakeWindow();
    final l10n = await pump(tester, window, size: const Size(320, 568));
    await tester.tap(find.byIcon(Icons.more_horiz).hitTestable());
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.mapShowLabels).hitTestable());
    await tester.pumpAndSettle();
    expect(window.scope.config.map.value.showLabels, isFalse);
    expect(map.features(MapSource.codes), isEmpty);
  });

  testWidgets('only what changed is written to the map', (tester) async {
    final window = FakeWindow();
    await pump(tester, window);
    map.writes.clear();
    await tap(tester, _nacb);
    expect(map.writes.toSet(), {MapSource.stations, MapSource.codes});
    map.writes.clear();
    window.scope.workspace.setMapLegend(locate: true);
    push(window, 'stats', {'now': nowS, 'latency': <Object?>[]});
    await tester.pumpAndSettle();
    expect(map.writes, isNot(contains(MapSource.catalog)));
    expect(map.writes, isNot(contains(MapSource.workspace)));
  });

  testWidgets('the arrival circles are drawn, and go with their switch', (
    tester,
  ) async {
    final window = FakeWindow(mode: WindowMode.desk);
    await pump(tester, window);
    pushEvent(window, {
      'origin': originJson(
        arrivals: [arrivalJson('TW.NACB..BHZ', 'P', distance: 30, radius: 30)],
      ),
    });
    await tester.pumpAndSettle();
    expect(map.features(MapSource.circles), isNotEmpty);
    expect(
      map.features(MapSource.origin).map((item) => item['kind']),
      containsAll(<String>['origin', 'erh']),
    );
    window.settings.put('map', {'show_circles': false});
    await tester.pumpAndSettle();
    expect(map.features(MapSource.circles), isEmpty);
    expect(map.features(MapSource.origin), isNotEmpty);
  });

  testWidgets('the map goes to a located event, and to the newest automatic '
      'one when it is closed', (tester) async {
    final window = FakeWindow();
    await pump(tester, window);
    expect(map.moves, isEmpty);
    pushAuto(window, [
      {...autoJson('a1', 60, lat: 22.5)},
    ]);
    await tester.pumpAndSettle();
    expect(map.moves, isEmpty);

    pushEvent(window, {'origin': originJson()});
    await tester.pumpAndSettle();
    expect(map.moves, hasLength(1));
    expect(map.moves.last.$1.center.lat, closeTo(23.95, 0.05));
    expect(map.moves.last.$1.zoom, lessThanOrEqualTo(6.8));
    expect(map.moves.last.$2, const Duration(milliseconds: 400));

    // The same event with new picks does not move it.
    pushEvent(window, {'origin': originJson(), 'revision': 9});
    await tester.pumpAndSettle();
    expect(map.moves, hasLength(1));

    push(window, 'event', {
      'event': <String, Object?>{'revision': 10},
    });
    await tester.pumpAndSettle();
    expect(map.moves, hasLength(2));
    expect(map.moves.last.$1.center.lat, closeTo(22.5, 0.05));
  });

  testWidgets('a hidden map waits with its fit and writes nothing', (
    tester,
  ) async {
    final window = FakeWindow();
    await pump(tester, window, visible: false);
    expect(map.paused, isTrue);
    expect(map.writes, isEmpty);
    pushEvent(window, {'origin': originJson()});
    await tester.pumpAndSettle();
    expect(map.moves, isEmpty);
    expect(map.writes, isEmpty);

    await show(tester, window, visible: true);
    expect(map.paused, isFalse);
    expect(map.moves, hasLength(1));
    expect(map.features(MapSource.origin), isNotEmpty);
  });

  testWidgets('a place asked for wins over a fit that still waits', (
    tester,
  ) async {
    final window = FakeWindow();
    await pump(tester, window, visible: false);
    pushEvent(window, {'origin': originJson()});
    await tester.pumpAndSettle();
    window.scope.workspace.showOnMap((lat: 25, lon: 122));
    await show(tester, window, visible: true);
    expect(map.moves, hasLength(1));
    expect(map.moves.last.$1.center, (lat: 25.0, lon: 122.0));
    expect(map.moves.last.$1.zoom, 6.8);

    window.scope.workspace.resetMapFocus();
    await tester.pumpAndSettle();
    expect(map.moves.last.$1.center.lat, closeTo(23.95, 0.05));
  });

  testWidgets('a place asked for before the map is made is where it goes', (
    tester,
  ) async {
    final window = FakeWindow();
    window.scope.workspace.showOnMap((lat: 25, lon: 122));
    await pump(tester, window);
    expect(map.moves.last.$1.center, (lat: 25.0, lon: 122.0));
  });

  testWidgets('the fits have a reason when there is nothing to show', (
    tester,
  ) async {
    final window = FakeWindow();
    final l10n = await pump(tester, window, size: const Size(1194, 834));
    await tester.tap(find.text(l10n.mapFitEvent));
    await tester.pumpAndSettle();
    expect(map.moves, isEmpty);
    await tester.tap(find.text(l10n.mapFitStations));
    await tester.pumpAndSettle();
    final camera = map.moves.single.$1;
    final projection = MapProjection(camera, const Size(1194, 780));
    for (final at in [_nacb, (lat: 24.46, lon: 118.39)]) {
      expect(projection.offsetOf(at).dx, inInclusiveRange(28, 1194 - 28));
    }
  });

  testWidgets('the legend opens over the map and is remembered', (
    tester,
  ) async {
    final window = FakeWindow();
    final l10n = await pump(tester, window);
    window.scope.workspace.setMapLegend(locate: false);
    await tester.pumpAndSettle();
    expect(find.byType(MapLegend), findsNothing);
    await tester.tap(find.text(l10n.mapLegend));
    await tester.pumpAndSettle();
    expect(find.byType(MapLegend), findsOneWidget);
    expect(window.scope.workspace.state.mapLegend.locate, isTrue);
  });

  testWidgets('the other mode takes the map, but for the current event', (
    tester,
  ) async {
    final window = FakeWindow();
    final l10n = await pump(
      tester,
      window,
      size: const Size(1194, 834),
      intensity: true,
    );
    pushEvent(window, {'origin': originJson()});
    window.scope.workspace.setMapLegend(intensity: true);
    await tester.pumpAndSettle();
    expect(find.text('PGA'), findsNothing);
    final layers = map.layers;
    expect(layers.last, 'shaking');
    expect(map.features(MapSource.stations), isNotEmpty);

    await tester.tap(find.text(l10n.mapModeIntensity));
    await tester.pumpAndSettle();
    expect(window.scope.config.map.value.mode, MapMode.intensity);
    for (final id in [
      MapSource.stations,
      MapSource.codes,
      MapSource.workspace,
      MapSource.numbers,
      MapSource.circles,
    ]) {
      expect(map.features(id), isEmpty, reason: id);
    }
    expect(map.features(MapSource.origin), isNotEmpty);
    expect(map.layers, layers);
    for (final text in ['PGA', 'Share it', '12 gal', 'Measured', 'Classes']) {
      expect(find.text(text), findsOneWidget, reason: text);
    }
    expect(find.text(l10n.mapShowCircles), findsNothing);

    await tap(tester, _nacb);
    expect(modeTaps, [_nacb]);
    expect(rowsOf(window), isEmpty);
    map.longPress(_nacb);
    await tester.pumpAndSettle();
    expect(find.text(l10n.stationShowMap), findsOneWidget);
  });

  testWidgets('without another mode the map has the location mode alone', (
    tester,
  ) async {
    final window = FakeWindow(
      stored: const {
        'map': {'mode': 'intensity'},
      },
    );
    final l10n = await pump(tester, window);
    expect(find.text(l10n.mapModeLocate), findsNothing);
    expect(map.features(MapSource.stations), isNotEmpty);
  });

  for (final (name, size) in testSizes) {
    for (final language in [AppLanguage.en, AppLanguage.zhTW]) {
      for (final mode in WindowMode.values) {
        testWidgets('it fits $name in ${language.name}, ${mode.name}', (
          tester,
        ) async {
          final window = FakeWindow(mode: mode);
          final l10n = await pump(
            tester,
            window,
            size: size,
            language: language,
            intensity: true,
          );
          window.scope.workspace.setMapLegend(locate: true, intensity: true);
          pushEvent(window, {
            'origin': originJson(),
            'reference': referenceJson(),
          });
          await tester.pumpAndSettle();
          await tap(tester, _nacb);
          expect(find.byType(StationTip), findsOneWidget);
          expect(find.byType(MapLegend), findsOneWidget);
          await tester.tap(find.text(l10n.mapModeIntensity));
          await tester.pumpAndSettle();
          expect(find.text('Measured'), findsOneWidget);
          expect(tester.takeException(), isNull);
        });
      }
    }
  }
}
