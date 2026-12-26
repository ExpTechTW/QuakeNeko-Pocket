import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/features/stations/presentation/stations_tab.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/map/map_view.dart';

import '../../../support/fake_map.dart';
import '../../../support/window_harness.dart';
import 'stations_fixtures.dart';

Map<String, Object?> _offer(
  String code, {
  String name = '',
  double? lat,
  double? lon,
  bool subscribed = false,
}) {
  final [net, sta] = code.split('.');
  return {
    'net': net,
    'sta': sta,
    'name': name,
    'lat': lat,
    'lon': lon,
    'channels': [for (final cha in 'ZNE'.split('')) '$code..HH$cha'],
    'subscribed': subscribed,
  };
}

void main() {
  final offers = [
    _offer('TW.NACB', name: 'Nanao', lat: 24.17, lon: 121.6, subscribed: true),
    _offer('TW.YHNB', name: 'Yeheng', lat: 24.67, lon: 121.37),
    _offer('IU.TATO', name: 'Taipei', lat: 24.97, lon: 121.5),
    _offer('IU.NOWHERE', name: 'A station without coordinates'),
  ];

  Future<(FakeWindow, AppLocalizations)> open(
    WidgetTester tester, {
    Object? answer,
    Size size = const Size(844, 390),
    AppLanguage language = AppLanguage.en,
  }) async {
    final window = FakeWindow();
    window.engine.answers['list_available_stations'] = answer ?? offers;
    window.scope.workspace.applyPreset(['TW.NACB..HHZ']);
    window.engine
      ..addNotice(stationsNotice())
      ..addNotice(sourcesNotice([sourceJson('alpha', available: 1234)]));
    final l10n = await pumpInWindow(
      tester,
      window,
      Scaffold(
        body: StationsTab(onOpenAnalysis: (_) {}, onOpenHelicorder: (_) {}),
      ),
      size: size,
      language: language,
    );
    await tester.pump();
    expect(find.text(l10n.channelsStationCount(n: '1234')), findsOneWidget);
    await tester.tap(find.text(l10n.sourcesBrowseGlobal));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
    return (window, l10n);
  }

  testWidgets('applies a choice from the list', (tester) async {
    final (window, l10n) = await open(tester);
    expect(find.text('TW.NACB'), findsNothing);
    await tester.tap(find.text('TW').last);
    await tester.pump();
    await tester.tap(find.text('TW.NACB'));
    await tester.tap(find.text('TW.YHNB'));
    await tester.pump();
    expect(find.text('+1'), findsOneWidget);
    expect(find.text('-1'), findsOneWidget);
    expect(callsOf(window, 'subscribe_channels'), 0);

    await tester.tap(find.text(l10n.sourcesBrowserApply));
    await tester.pump();
    await tester.pump(const Duration(seconds: 1));
    expect(window.engine.lastArgs('unsubscribe_channels'), {
      'nslcs': ['TW.NACB..HHZ', 'TW.NACB..HHN', 'TW.NACB..HHE'],
    });
    expect(window.engine.lastArgs('subscribe_channels'), {
      'nslcs': ['TW.YHNB..HHZ', 'TW.YHNB..HHN', 'TW.YHNB..HHE'],
    });
    expect(rowsOf(window), ['TW.YHNB..HHZ']);
    expect(find.text(l10n.sourcesBrowserTitle), findsNothing);
  });

  testWidgets('keeps the choice when the engine refuses it', (tester) async {
    final (window, l10n) = await open(tester);
    window.engine.answers['subscribe_channels'] = const EngineCommandException(
      'no route',
    );
    await tester.enterText(find.byType(TextField).last, 'tato');
    await tester.pump();
    await tester.tap(find.text('IU.TATO'));
    await tester.pump();
    await tester.tap(find.text(l10n.sourcesBrowserApply));
    await tester.pump();
    expect(find.text('no route'), findsOneWidget);
    expect(find.text('+1'), findsOneWidget);
    expect(rowsOf(window), ['TW.NACB..HHZ']);
  });

  testWidgets('says when it loads, fails or finds nothing', (tester) async {
    final answer = Completer<Object?>();
    final (_, l10n) = await open(tester, answer: answer.future);
    expect(find.text(l10n.sourcesBrowserLoading), findsOneWidget);
    answer.complete(const <Object?>[]);
    await tester.pump();
    await tester.pump();
    expect(find.text(l10n.sourcesBrowserEmpty), findsOneWidget);
    await tester.tap(find.byIcon(Icons.close).last);
    await tester.pump(const Duration(seconds: 1));

    await tester.pumpWidget(const SizedBox());
    await open(tester, answer: Exception('no server'));
    expect(find.textContaining('no server'), findsOneWidget);
  });

  testWidgets('chooses on the map with a tap and with a box', (tester) async {
    final map = useFakeMap();
    final (_, l10n) = await open(tester);
    await tester.tap(find.bySemanticsLabel(l10n.historyPickerMap));
    await tester.pump();
    await tester.pump();
    // The station without coordinates is not on it.
    expect(map.features('server-stations'), hasLength(3));
    expect(map.features('server-stations-chosen'), hasLength(1));
    expect(find.text(l10n.sourcesBrowserMapHint(n: '3')), findsOneWidget);

    map
      ..pan(const MapCamera((lat: 24.5, lon: 121.5), 7))
      ..tap((lat: 24.66, lon: 121.38));
    await tester.pump();
    await tester.pump();
    expect(find.text('TW.YHNB'), findsOneWidget);
    expect(find.text('+1'), findsOneWidget);
    expect(map.features('server-stations-chosen'), hasLength(2));
    // The thousands under the choice are not written again.
    expect(map.writes.where((id) => id == 'server-stations'), hasLength(1));

    await tester.tap(find.text(l10n.historyMapBoxSelect));
    await tester.pump();
    final area = tester.getRect(find.byType(QnMap));
    await tester.dragFrom(
      area.topLeft + const Offset(2, 2),
      area.size.bottomRight(const Offset(-4, -4)),
    );
    await tester.pump();
    await tester.pump();
    expect(find.text('+2'), findsOneWidget);
    expect(map.features('server-stations-chosen'), hasLength(3));

    await tester.tap(find.text(l10n.historyMapViewJapan));
    await tester.pump();
    expect(map.moves.last.$1.center.lon, closeTo(137, 1));
    await tester.tap(find.text(l10n.sourcesBrowserFocusWorld));
    await tester.pump();
    expect(map.moves.last.$1.zoom, 1.4);

    // The list and back: the map stands where it was.
    await tester.tap(find.bySemanticsLabel(l10n.historyPickerList));
    await tester.pump();
    await tester.tap(find.bySemanticsLabel(l10n.historyPickerMap));
    await tester.pump();
    await tester.pump();
    expect(
      tester.widget<QnMap>(find.byType(QnMap)).controller.camera.value,
      const MapCamera((lat: 20, lon: 125), 1.4),
    );
  });

  for (final (name, size) in testSizes) {
    for (final language in AppLanguage.values) {
      testWidgets('fits $name ${language.name}', (tester) async {
        useFakeMap();
        final (_, l10n) = await open(tester, size: size, language: language);
        expect(tester.takeException(), isNull);
        await tester.enterText(find.byType(TextField).last, 'tw');
        await tester.pump();
        await tester.tap(find.text('TW.YHNB'));
        await tester.pump();
        expect(tester.takeException(), isNull);
        await tester.tap(find.bySemanticsLabel(l10n.historyPickerMap));
        await tester.pump();
        expect(tester.takeException(), isNull);
        expect(find.byType(QnMap), findsOneWidget);

        tester.view.viewInsets = const FakeViewPadding(bottom: 200);
        addTearDown(tester.view.resetViewInsets);
        await tester.tap(find.bySemanticsLabel(l10n.historyPickerList));
        await tester.pump();
        expect(tester.takeException(), isNull);
      });
    }
  }
}
