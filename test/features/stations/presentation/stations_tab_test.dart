import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/stations/presentation/stations_tab.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

import '../../../core/engine/notices.dart';
import '../../../support/window_harness.dart';
import '../../map/map_fixtures.dart';
import 'stations_fixtures.dart';

void main() {
  late List<String> opened;
  setUp(() => opened = []);

  Widget tab({double width = 280}) => Scaffold(
    body: Align(
      alignment: Alignment.topLeft,
      child: SizedBox(
        width: width,
        child: StationsTab(
          onOpenAnalysis: (nslc) => opened.add('analysis $nslc'),
          onOpenHelicorder: (nslc) => opened.add('helicorder $nslc'),
        ),
      ),
    ),
  );

  Future<AppLocalizations> pump(
    WidgetTester tester,
    FakeWindow window, {
    Size size = const Size(844, 390),
    AppLanguage language = AppLanguage.en,
    double width = 280,
    List<String> rows = const [],
  }) async {
    window.scope.workspace.applyPreset(rows);
    window.engine.addNotice(stationsNotice());
    final l10n = await pumpInWindow(
      tester,
      window,
      tab(width: width),
      size: size,
      language: language,
    );
    await tester.pump();
    return l10n;
  }

  Finder chip(String nslc) => find.bySemanticsLabel('Show in waves $nslc');

  List<String> stationsOf(WidgetTester tester) => [
    for (final code in ['NACB', 'YHNB', 'TATO'])
      if (find.text(code).evaluate().isNotEmpty) code,
  ];

  testWidgets('a station with a row starts open; a chip toggles its channel', (
    tester,
  ) async {
    final window = FakeWindow();
    await pump(tester, window, rows: ['TW.NACB..BHZ']);
    expect(find.text('2 stations'), findsOneWidget);
    expect(chip('TW.NACB..BHZ'), findsOneWidget);
    expect(chip('TW.YHNB..HHZ'), findsNothing);

    await tester.tap(chip('TW.NACB..HHN'));
    await tester.pump();
    expect(rowsOf(window), ['TW.NACB..BHZ', 'TW.NACB..HHN']);
    await tester.tap(chip('TW.NACB..BHZ'));
    await tester.tap(chip('TW.NACB..HHN'));
    await tester.pump();
    expect(rowsOf(window), isEmpty);
    // The last chip that goes does not fold the station.
    expect(chip('TW.NACB..BHZ'), findsOneWidget);
  });

  testWidgets('a tap opens a station at once, a double tap adds its vertical', (
    tester,
  ) async {
    final window = FakeWindow();
    await pump(tester, window);
    await tester.tap(find.text('YHNB'));
    await tester.pump();
    expect(chip('TW.YHNB..HHN'), findsOneWidget);
    await tester.pump(kDoubleTapTimeout);
    expect(rowsOf(window), isEmpty);

    await tester.tap(find.text('YHNB'));
    await tester.pump(const Duration(milliseconds: 80));
    await tester.tap(find.text('YHNB'));
    await tester.pump();
    expect(rowsOf(window), ['TW.YHNB..HHZ']);
    expect(chip('TW.YHNB..HHN'), findsOneWidget);
  });

  testWidgets('a network folds; a search opens what it finds', (tester) async {
    final window = FakeWindow();
    final l10n = await pump(tester, window);
    await tester.tap(find.text('TW'));
    await tester.pump();
    expect(stationsOf(tester), ['TATO']);

    await tester.enterText(find.byType(TextField), 'nanao');
    await tester.pump();
    expect(stationsOf(tester), ['NACB']);
    expect(chip('TW.NACB..HHZ'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'x');
    await tester.pump();
    expect(find.text(l10n.sourcesNoMatch), findsOneWidget);
    await tester.tap(find.byIcon(Icons.close).first);
    await tester.pump();
    expect(stationsOf(tester), ['TATO']);
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('counts the health of the stations and filters by one level', (
    tester,
  ) async {
    final window = FakeWindow();
    final l10n = await pump(tester, window);
    window.engine
      ..addNotice(
        liveNotice([
          for (final cha in ['BHZ', 'BHN', 'BHE', 'HHZ', 'HHN', 'HHE'])
            'TW.NACB..$cha',
          'TW.YHNB..HHZ',
        ]),
      )
      ..addNotice(sourcesNotice([]));
    await tester.pump();
    await tester.pump();
    expect(find.bySemanticsLabel('OK 1'), findsOneWidget);
    expect(find.bySemanticsLabel('Degraded 1'), findsOneWidget);
    expect(find.bySemanticsLabel('Failing 0'), findsOneWidget);
    expect(find.bySemanticsLabel('No data 1'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Degraded 1'));
    await tester.pump();
    expect(stationsOf(tester), ['YHNB']);
    await tester.tap(find.bySemanticsLabel('Failing 0'));
    await tester.pump();
    expect(find.text(l10n.sourcesNoMatch), findsOneWidget);
    await tester.tap(find.bySemanticsLabel('Failing 0'));
    await tester.pump();
    expect(stationsOf(tester), ['NACB', 'YHNB', 'TATO']);
  });

  testWidgets('searches the servers and subscribes what is tapped', (
    tester,
  ) async {
    final window = FakeWindow();
    window.engine.answers['search_available_streams'] = [
      'TW.SSLB..HHZ',
      'TW.SSLB..HHN',
      'TW.TPUB.10.HNZ',
    ];
    final l10n = await pump(tester, window);
    await tester.enterText(find.byType(TextField), 's');
    await tester.pump(const Duration(milliseconds: 200));
    expect(callsOf(window, 'search_available_streams'), 0);
    await tester.enterText(find.byType(TextField), 'sslb');
    await tester.pump(const Duration(milliseconds: 50));
    await tester.enterText(find.byType(TextField), ' sslb ');
    await tester.pump(const Duration(milliseconds: 150));
    expect(window.engine.lastArgs('search_available_streams'), {
      'query': 'sslb',
      'limit': 60,
    });
    expect(callsOf(window, 'search_available_streams'), 1);
    await tester.pump();
    expect(find.text(l10n.sourcesServerMatches), findsOneWidget);
    expect(find.text('10.HNZ'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Subscribe TW.SSLB'));
    await tester.pump();
    expect(window.engine.lastArgs('subscribe_channels'), {
      'nslcs': ['TW.SSLB..HHZ', 'TW.SSLB..HHN'],
    });
    expect(rowsOf(window), ['TW.SSLB..HHZ']);
    expect(find.text('TW.SSLB'), findsNothing);
    await tester.tap(find.text('10.HNZ'));
    await tester.pump();
    expect(rowsOf(window), ['TW.SSLB..HHZ', 'TW.TPUB.10.HNZ']);
  });

  testWidgets('a refused subscription draws nothing', (tester) async {
    final window = FakeWindow();
    window.engine.answers['search_available_streams'] = ['TW.SSLB..HHZ'];
    window.engine.answers['subscribe_channels'] = Exception('offline');
    await pump(tester, window);
    await tester.enterText(find.byType(TextField), 'sslb');
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pump();
    await tester.tap(find.bySemanticsLabel('Subscribe TW.SSLB'));
    await tester.pump();
    expect(rowsOf(window), isEmpty);
  });

  testWidgets('groups the stations by source on the monitor wall', (
    tester,
  ) async {
    final window = FakeWindow();
    await pump(tester, window);
    window.engine.addNotice(
      sourcesNotice([
        sourceJson('alpha', streams: ['TW.NACB..BHZ', 'TW.NACB..BHN']),
        sourceJson('beta', streams: ['TW.YHNB..HHZ'], phase: 'error'),
      ]),
    );
    await tester.pump();
    await tester.pump();
    expect(find.text('ALPHA'), findsOneWidget);
    await tester.tap(find.text('ALPHA'));
    await tester.pump();
    expect(stationsOf(tester), ['YHNB']);
  });

  testWidgets('the desk lists its stations by distance from the epicentre', (
    tester,
  ) async {
    final window = FakeWindow(mode: WindowMode.desk);
    final l10n = await pump(tester, window);
    expect(find.text(l10n.reviewShellByDistance), findsNothing);
    expect(find.bySemanticsLabel('OK 0'), findsNothing);
    window.engine.addNotice(
      notice('event', {
        'event': eventView({'origin': originJson(lat: 24.2, lon: 121.6)}),
      }),
    );
    await tester.pump();
    await tester.pump();
    expect(find.text(l10n.reviewShellByDistance), findsOneWidget);
    expect(find.text('3 km'), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('NACB')).dy,
      lessThan(tester.getTopLeft(find.text('YHNB')).dy),
    );
  });

  group('the station menu', () {
    testWidgets('acts on the station, the instrument or the channel held', (
      tester,
    ) async {
      final window = FakeWindow();
      final l10n = await pump(tester, window, rows: ['TW.NACB..BHZ']);
      await tester.longPress(find.text('NACB'));
      await tester.pump();
      expect(find.text('TW.NACB Nanao'), findsOneWidget);
      expect(
        find.text(l10n.stationOpenAnalysisBand(band: 'HH')),
        findsOneWidget,
      );
      await tester.tap(find.text(l10n.stationAddThree));
      await tester.pump();
      expect(rowsOf(window), ['TW.NACB..BHZ', 'TW.NACB..BHN', 'TW.NACB..BHE']);

      // HH is written on its line and nowhere else.
      await tester.longPress(find.text('HH'));
      await tester.pump();
      expect(find.text('TW.NACB · HH'), findsOneWidget);
      await tester.tap(find.text(l10n.stationAddVertical));
      await tester.pump();
      expect(rowsOf(window).last, 'TW.NACB..HHZ');

      await tester.longPress(chip('TW.NACB..HHN'));
      await tester.pump();
      await tester.tap(find.text(l10n.stationShowHelicorder));
      await tester.pump();
      expect(opened, ['helicorder TW.NACB..HHN']);
    });

    testWidgets('opens with the second button of a mouse too', (tester) async {
      await pump(tester, FakeWindow(), rows: ['TW.NACB..BHZ']);
      Future<void> click(Finder on, {int buttons = kSecondaryButton}) async {
        await tester.tap(on, kind: PointerDeviceKind.mouse, buttons: buttons);
        await tester.pumpAndSettle();
      }

      Future<void> close() async {
        await tester.sendKeyEvent(LogicalKeyboardKey.escape);
        await tester.pumpAndSettle();
      }

      await click(chip('TW.NACB..HHN'));
      expect(find.text('TW.NACB..HHN'), findsOneWidget);
      await close();
      await click(find.text('HH'));
      expect(find.text('TW.NACB · HH'), findsOneWidget);
      // The tree is the menu's own ground: a click on it closes it, and does
      // not fold the station.
      await click(find.text('NACB'), buttons: kPrimaryButton);
      expect(find.text('TW.NACB · HH'), findsNothing);
      expect(find.text('HH'), findsOneWidget);
      await click(find.text('NACB'));
      expect(find.text('TW.NACB Nanao'), findsOneWidget);
    });

    testWidgets('unsubscribes for good only through its own entry', (
      tester,
    ) async {
      final window = FakeWindow();
      final l10n = await pump(
        tester,
        window,
        rows: ['TW.NACB..BHZ', 'TW.YHNB..HHZ'],
      );
      window.engine.addNotice(sourcesNotice([sourceJson('alpha')]));
      await tester.pump();
      await tester.pump();
      await tester.longPress(find.text('NACB'));
      await tester.pump();
      await tester.tap(find.text(l10n.stationRemoveAll));
      await tester.pump();
      expect(rowsOf(window), ['TW.YHNB..HHZ']);
      expect(callsOf(window, 'unsubscribe_channels'), 0);

      await tester.longPress(find.text('YHNB'));
      await tester.pump();
      await tester.tap(find.text(l10n.stationUnsubscribe));
      await tester.pump();
      expect(window.engine.lastArgs('unsubscribe_channels'), {
        'nslcs': ['TW.YHNB..HHZ', 'TW.YHNB..HHN', 'TW.YHNB..HHE'],
      });
      expect(rowsOf(window), isEmpty);
    });

    testWidgets('on the desk it removes from the loaded data', (tester) async {
      final window = FakeWindow(mode: WindowMode.desk);
      final l10n = await pump(tester, window);
      window.engine.addNotice(sourcesNotice([sourceJson('alpha')]));
      await tester.pump();
      await tester.longPress(find.text('NACB'));
      await tester.pump();
      expect(find.text(l10n.stationRemoveImported), findsOneWidget);
      expect(find.text(l10n.stationUnsubscribe), findsNothing);
      await tester.tap(find.text(l10n.stationShowMap));
      await tester.pump();
      expect(window.scope.workspace.state.mapFocus, isNotNull);
    });
  });

  testWidgets('a hidden tab shows the news once it is seen again', (
    tester,
  ) async {
    final window = FakeWindow();
    Widget page({required bool visible}) => Scaffold(
      body: StationsTab(
        visible: visible,
        onOpenAnalysis: (_) {},
        onOpenHelicorder: (_) {},
      ),
    );
    await pumpInWindow(tester, window, page(visible: false));
    window.engine.addNotice(stationsNotice());
    await tester.pump();
    await tester.pump();
    expect(stationsOf(tester), isEmpty);
    await pumpInWindow(tester, window, page(visible: true));
    expect(stationsOf(tester), ['NACB', 'YHNB', 'TATO']);
  });

  for (final mode in WindowMode.values) {
    for (final (name, size) in testSizes) {
      for (final language in [AppLanguage.en, AppLanguage.zhTW]) {
        testWidgets('fits ${mode.name} $name ${language.name}', (tester) async {
          final window = FakeWindow(mode: mode);
          window.engine.answers['search_available_streams'] = [
            for (final cha in ['BHZ', 'BHN', 'BHE', 'HHZ', 'HHN', 'HHE'])
              'TW.LONGCODE.00.$cha',
          ];
          await pump(
            tester,
            window,
            rows: ['TW.NACB..BHZ'],
            size: size,
            language: language,
            width: size.width < 400 ? size.width : 236,
          );
          window.engine.addNotice(
            sourcesNotice([
              sourceJson(
                'a source with a rather long name',
                streams: ['TW.NACB..BHZ'],
                available: 2345,
              ),
            ]),
          );
          await tester.pump();
          await tester.pump();
          expect(tester.takeException(), isNull);
          await tester.enterText(find.byType(TextField), 'nacb');
          await tester.pump(const Duration(milliseconds: 200));
          await tester.pump();
          expect(tester.takeException(), isNull);
          await tester.longPress(find.text('NACB').first);
          await tester.pump();
          expect(find.byType(QnMenuList), findsOneWidget);
          expect(tester.takeException(), isNull);
        });
      }
    }
  }
}
