import 'dart:async';
import 'dart:ui' as ui;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/display/intensity_scale.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/model/intensity.dart';
import 'package:quakeneko_pocket/core/engine/engine_notice.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/analysis/domain/intensity.dart';
import 'package:quakeneko_pocket/features/analysis/presentation/intensity_layer.dart';
import 'package:quakeneko_pocket/features/analysis/presentation/intensity_marks.dart';
import 'package:quakeneko_pocket/features/analysis/presentation/intensity_widgets.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/map/map_view.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

import '../../../support/fake_map.dart';
import '../../../support/window_harness.dart';
import '../intensity_fixtures.dart';

final IntensityMapView _view = mapOf([
  stationAt(
    'TW.FELT',
    quietScales(cwa: reading(4.3, '4', 4), pgaGal: 41.2, pgvCmS: 6.1),
    lat: 24,
    lon: 121,
  ),
  stationAt(
    'TW.DOT',
    quietScales(cwa: reading(0.3, '0', 0)),
    lat: 23,
    lon: 120.5,
  ),
  stationAt('TW.QUIET', quietScales(), lat: 22.5, lon: 120.8),
  stationAt(
    'TW.NORESP',
    quietScales(cwa: reading(6.9, '7', 9)),
    status: IntensityStatus.noResponse,
    lat: 25,
    lon: 121.5,
  ),
]);

/// The page around the map, as small as it can be.
class _Page extends StatefulWidget {
  const _Page({required this.visible});

  final bool visible;

  @override
  State<_Page> createState() => _PageState();
}

class _PageState extends State<_Page> {
  final QnMapController _map = QnMapController(
    const MapCamera((lat: 23.7, lon: 121), 5),
  );

  @override
  void dispose() {
    _map.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Material(
    child: IntensityLayer(
      map: _map,
      visible: widget.visible,
      builder: (context, mode) => Column(
        children: [
          Row(
            children: [
              mode.scaleMenu(context),
              mode.shareButton(context),
              QnMenuButton(
                label: '…',
                entries: (context) => [mode.shareEntry(context)],
              ),
            ],
          ),
          Expanded(
            child: Stack(
              fit: StackFit.expand,
              children: [
                QnMap(
                  controller: _map,
                  overlay: mode.overlay,
                  visible: widget.visible,
                  onTap: mode.onTap,
                ),
                if (mode.active) ...[
                  Positioned(left: 6, top: 6, child: mode.caption),
                  Positioned(left: 6, bottom: 6, child: mode.legend),
                  if (mode.tip case final tip?)
                    Positioned(right: 6, top: 6, child: tip.child),
                ],
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

void main() {
  Future<(FakeWindow, FakeMap, AppLocalizations)> open(
    WidgetTester tester, {
    String mode = 'intensity',
    bool visible = true,
    Object? answer,
    AppLanguage language = AppLanguage.en,
  }) async {
    final map = useFakeMap();
    final window = FakeWindow(
      stored: {
        'map': {'mode': mode, 'intensity_scale': 'cwa'},
      },
    );
    window.scope.workspace.showLoaded(['TW.FELT..HHZ'], t0: 0, t1: 60);
    window.engine.answers['intensity_map'] = answer ?? mapJson(_view);
    final l10n = await pumpInWindow(
      tester,
      window,
      _Page(visible: visible),
      size: const Size(700, 500),
      language: language,
    );
    await tester.pump();
    await tester.pump();
    return (window, map, l10n);
  }

  // The window settles for 0.3 s by a real clock, which a test's timers do not
  // wait for.
  Future<void> settle(WidgetTester tester) async {
    await tester.runAsync(
      () => Future<void>.delayed(const Duration(milliseconds: 350)),
    );
    await tester.pump(const Duration(milliseconds: 250));
    await tester.pump();
    await tester.pump();
  }

  List<Object?> drawn(FakeMap map) => [
    for (final mark in map.features(intensitySource))
      '${mark['code']} ${mark['icon']}',
  ];

  testWidgets('draws what was measured, and nothing without a response', (
    tester,
  ) async {
    final (window, map, l10n) = await open(tester);
    expect(find.text(l10n.mapIntensityReading), findsNothing);
    await settle(tester);
    expect(window.engine.lastArgs('intensity_map'), {'t0': 0.0, 't1': 60.0});
    expect(drawn(map), [
      'TW.DOT intensity dot #8a8f98',
      'TW.FELT intensity 4 #ffc800',
    ]);
    expect(map.images.keys, {'intensity dot #8a8f98', 'intensity 4 #ffc800'});
    expect(
      find.text(
        l10n.mapIntensityCaption(
          start: '08:00:00',
          end: '08:01:00',
          measured: 3,
          total: 4,
        ),
      ),
      findsOneWidget,
    );
    // Once, to the stations that were read.
    final (camera, _) = map.moves.single;
    expect(camera.center.lon, closeTo(120.75, 0.01));
    expect(camera.zoom, lessThanOrEqualTo(6.8));
  });

  testWidgets('another scale draws other marks and moves nothing', (
    tester,
  ) async {
    final (window, map, l10n) = await open(tester);
    await settle(tester);
    final style = map.style;
    await tester.tap(find.widgetWithText(QnMenuButton, l10n.mapScaleCwa));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.mapScaleMmi).last);
    await tester.pumpAndSettle();
    expect(window.settings.section('map')['intensity_scale'], 'mmi');
    // Everything that was read is level I there.
    expect(drawn(map), [
      for (final code in ['TW.FELT', 'TW.DOT', 'TW.QUIET'])
        '$code intensity dot #8a8f98',
    ]);
    expect(map.style, style);
    expect(map.moves, hasLength(1));
    expect(find.text('VIII'), findsOneWidget, reason: 'the legend follows');
  });

  testWidgets('leaving the mode empties the layer and stops reading', (
    tester,
  ) async {
    final (window, map, _) = await open(tester);
    await settle(tester);
    final style = map.style;
    final asked = window.engine.calls.length;
    window.settings.put('map', {'mode': 'locate'});
    await tester.pump();
    await tester.pump();
    expect(drawn(map), isEmpty);
    expect(map.style, style, reason: 'the map must not blink');
    await settle(tester);
    expect(window.engine.calls, hasLength(asked));
    expect(find.byType(IntensityCaption), findsNothing);
    // Coming back goes to the stations again.
    window.settings.put('map', {'mode': 'intensity'});
    await tester.pump();
    await tester.pump();
    expect(drawn(map), hasLength(2));
    expect(map.moves, hasLength(2));
  });

  testWidgets('reads nothing while the map is hidden', (tester) async {
    final (window, map, _) = await open(tester, visible: false);
    await settle(tester);
    expect(window.engine.lastArgs('intensity_map'), isNull);
    expect(map.moves, isEmpty);
    await pumpInWindow(
      tester,
      window,
      const _Page(visible: true),
      size: const Size(700, 500),
    );
    await settle(tester);
    await settle(tester);
    expect(drawn(map), hasLength(2));
    expect(map.moves, hasLength(1));
  });

  testWidgets('a touch opens the tip of a station, and closes it elsewhere', (
    tester,
  ) async {
    final (_, map, l10n) = await open(tester);
    await settle(tester);
    map.tap((lat: 24.02, lon: 121.02));
    await tester.pump();
    expect(find.byType(IntensityTip), findsOneWidget);
    expect(
      find.text(
        l10n.mapTipIntensity(
          scale: l10n.mapScaleCwa,
          class_: '4',
          value: '4.3',
        ),
      ),
      findsOneWidget,
    );
    expect(
      find.text(l10n.mapTipPeaks(pga: '41.20', pgv: '6.100')),
      findsOneWidget,
    );
    // The station without a response has no mark to touch.
    map.tap((lat: 25, lon: 121.5));
    await tester.pump();
    expect(find.byType(IntensityTip), findsNothing);
  });

  testWidgets('shares the scale and the window that are shown', (tester) async {
    final (window, _, l10n) = await open(tester);
    QnButton share() =>
        tester.widget(find.widgetWithText(QnButton, l10n.mapShareIntensity));
    expect(share().onPressed, isNull);
    expect(share().reason, l10n.mapShareIntensityReading);
    await settle(tester);
    await tester.tap(find.text(l10n.mapShareIntensity));
    expect(
      window.scope.workspace.state.modal,
      const WorkspaceModal.shareIntensity(scale: 'cwa', t0: 0, t1: 60),
    );
  });

  testWidgets('shares from the menu of a narrow toolbar', (tester) async {
    // Held back until the menu was tried without one: on a busy computer the
    // reading is otherwise there before the first tap.
    final reading = Completer<Object?>();
    final (window, _, l10n) = await open(
      tester,
      answer: (Map<String, Object?> _) => reading.future,
    );
    Future<void> share() async {
      await tester.tap(find.text('…'));
      await tester.pumpAndSettle();
      await tester.tap(
        find.text(l10n.mapShareIntensity).last,
        warnIfMissed: false,
      );
      await tester.pumpAndSettle();
    }

    await share();
    expect(window.scope.workspace.state.modal, isNull);
    await tester.tapAt(Offset.zero);
    await tester.pumpAndSettle();
    reading.complete(mapJson(_view));
    await settle(tester);
    await share();
    expect(
      window.scope.workspace.state.modal,
      const WorkspaceModal.shareIntensity(scale: 'cwa', t0: 0, t1: 60),
    );
  });

  testWidgets('says why there is no reading', (tester) async {
    final (_, _, l10n) = await open(
      tester,
      answer: const EngineCommandException(intensityWindowTooLong),
    );
    await settle(tester);
    expect(find.text(l10n.mapIntensityWindowTooLong), findsOneWidget);
    expect(
      tester
          .widget<QnButton>(
            find.widgetWithText(QnButton, l10n.mapShareIntensity),
          )
          .reason,
      l10n.mapShareIntensityEmpty,
    );
  });

  testWidgets('shows how far a reading has got', (tester) async {
    final answer = Completer<Object?>();
    final (window, _, l10n) = await open(
      tester,
      answer: (Map<String, Object?> _) => answer.future,
    );
    await settle(tester);
    expect(find.text(l10n.mapIntensityReading), findsOneWidget);
    window.engine.addNotice(
      const EngineNotice(
        type: 'intensity_progress',
        data: {'id': 1, 'done': 12, 'total': 40},
      ),
    );
    await tester.pump();
    await tester.pump();
    expect(
      find.text(l10n.mapIntensityProgress(done: 12, total: 40)),
      findsOneWidget,
    );
  });

  group('marks', () {
    test('ring a level that is hard to see on the sea or the land', () {
      bool ringed(ScaleStyle style, Brightness theme) =>
          markNeedsRing(style.bg, theme);
      const dark = Brightness.dark;
      const light = Brightness.light;
      expect(ringed(intensityStepStyle('1'), dark), isTrue);
      expect(ringed(romanLevelStyle(2), light), isTrue);
      expect(ringed(romanLevelStyle(2), dark), isFalse);
      expect(ringed(intensityStepStyle('4'), dark), isFalse);
      expect(ringed(intensityStepStyle('4'), light), isTrue);
      expect(ringed(belowScaleStyle, light), isTrue);
    });

    IntensityMarks marks(
      List<IntensityPoint> points, {
      QnColors colors = QnColors.dark,
    }) => IntensityMarks(
      points,
      colors: colors,
      text: const TextStyle(fontSize: 10),
    );

    test('are images that change with the theme, under the same names', () {
      final points = intensityPoints(_view, IntensityScaleId.cwa);
      final dark = marks(points).overlay;
      final light = marks(points, colors: QnColors.light).overlay;
      expect(dark.images, hasLength(2));
      expect(
        [for (final image in light.images) image.name],
        [for (final image in dark.images) image.name],
      );
      expect(light.images, isNot(dark.images));
      expect(light.layers, same(dark.layers));
      expect(noIntensityMarks.layers, same(dark.layers));
      // A dot is 0.75 em, a ball 1.9 em or as wide as its level.
      expect(dark.images.first.size, const Size(7.5 + 8, 7.5 + 8));
      expect(dark.images.last.size.height, 19 + 8);
    });

    testWidgets('are painted in the colour of their level', (tester) async {
      final overlay = marks(intensityPoints(_view, IntensityScaleId.cwa));
      await tester.runAsync(() async {
        final png = await overlay.overlay.images.first.encode(4);
        final codec = await ui.instantiateImageCodec(png);
        final image = (await codec.getNextFrame()).image;
        final data = (await image.toByteData())!;
        int at(double x, double y) => data.getUint32(
          ((y * 4).round() * image.width + (x * 4).round()) * 4,
        );
        expect(at(7.75, 7.75), 0x8A8F98FF);
        expect(at(0.5, 0.5) & 0xFF, lessThan(8), reason: 'clear at the edge');
      });
    });

    test('take the topmost mark under a finger, else the nearest', () {
      const at = (lat: 23.0, lon: 121.0);
      final ball = intensityMark(reading(4, '4', 4), IntensityScaleId.cwa)!;
      final projection = MapProjection(
        const MapCamera(at, 8),
        const Size(400, 400),
      );
      IntensityPoint point(String code, double dx) => (
        code: code,
        at: projection.placeAt(Offset(200 + dx, 200)),
        mark: ball,
      );
      final overlay = marks([point('LOW', 0), point('TOP', 6)]);
      String? hit(double dx, {bool mouse = false}) => overlay.hit((
        at: projection.placeAt(Offset(200 + dx, 200)),
        projection: projection,
        mouse: mouse,
      ))?.code;
      expect(hit(0), 'TOP', reason: 'both are there, and it is drawn on top');
      expect(hit(-10), 'LOW');
      expect(hit(-16), 'LOW', reason: 'beside it, within reach of a finger');
      expect(hit(-20), isNull);
      expect(hit(-10, mouse: true), 'LOW');
      expect(hit(-16, mouse: true), isNull);
    });
  });

  group('legend', () {
    for (final language in [AppLanguage.en, AppLanguage.zhTW]) {
      testWidgets('fits a low map in ${language.name}', (tester) async {
        for (final scale in IntensityScaleId.values) {
          await tester.pumpWidget(
            MaterialApp(
              theme: qnThemeData(brightness: Brightness.dark),
              locale: language.locale,
              localizationsDelegates: AppLocalizations.localizationsDelegates,
              supportedLocales: AppLanguage.locales,
              home: Center(
                child: SizedBox(
                  width: 120,
                  height: 90,
                  child: IntensityLegend(scale: scale),
                ),
              ),
            ),
          );
          await tester.pump();
          expect(tester.takeException(), isNull);
          for (final step in legendSteps(scale)) {
            expect(find.text(step.label), findsOneWidget);
          }
        }
      });
    }

    testWidgets('rings the colours its panel hides', (tester) async {
      Future<int> rings(Brightness theme, IntensityScaleId scale) async {
        await tester.pumpWidget(
          MaterialApp(
            theme: qnThemeData(brightness: theme),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLanguage.locales,
            home: Center(child: IntensityLegend(scale: scale)),
          ),
        );
        await tester.pumpAndSettle();
        return tester
            .widgetList<Container>(find.byType(Container))
            .map((box) => box.decoration)
            .whereType<BoxDecoration>()
            .where((box) => box.border?.top.width == scaleRing.width)
            .length;
      }

      expect(
        await rings(Brightness.dark, IntensityScaleId.cwa),
        greaterThan(0),
      );
      expect(await rings(Brightness.dark, IntensityScaleId.mmi), 0);
      expect(
        await rings(Brightness.light, IntensityScaleId.mmi),
        greaterThan(1),
      );
    });
  });
}
