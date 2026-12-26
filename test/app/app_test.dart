import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/app/app.dart';
import 'package:quakeneko_pocket/app/router/app_router.dart';
import 'package:quakeneko_pocket/core/di/shared_deps.dart';
import 'package:quakeneko_pocket/core/engine/engine_info.dart';
import 'package:quakeneko_pocket/core/realtime/engine_time_source.dart';
import 'package:quakeneko_pocket/core/settings/setting_keys.dart';
import 'package:quakeneko_pocket/core/settings/settings_store.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/analysis/presentation/analysis_page.dart';
import 'package:quakeneko_pocket/features/events/presentation/events_column.dart';
import 'package:quakeneko_pocket/features/helicorder/presentation/helicorder_page.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/inspector_panel.dart';
import 'package:quakeneko_pocket/features/log/presentation/log_page.dart';
import 'package:quakeneko_pocket/features/map/presentation/map_tab.dart';
import 'package:quakeneko_pocket/features/review/presentation/data_tab.dart';
import 'package:quakeneko_pocket/features/review/presentation/desk_top_bar.dart';
import 'package:quakeneko_pocket/features/settings/presentation/settings_page.dart';
import 'package:quakeneko_pocket/features/stations/presentation/stations_tab.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations_en.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations_zh.dart';
import 'package:quakeneko_pocket/shared/navigation/app_routes.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

import '../core/engine/fake_engine_hub.dart';
import '../core/engine/notices.dart';
import '../features/events/support.dart' show FakeNotifier;
import '../support/fake_map.dart';
import '../support/fake_settings.dart';
import '../support/window_harness.dart';

void main() {
  late FakeEngineHub hub;
  late GoRouter router;
  late FakeSettings engine;

  /// The whole app over a fake engine.
  Future<void> open(
    WidgetTester tester, {
    Size size = const Size(844, 390),
    String language = 'en',
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    useFakeMap();
    hub = FakeEngineHub();
    engine = FakeSettings(hub.live)..put('general', {'locale': language});
    router = createRouter();
    addTearDown(router.dispose);
    final settings = SettingsStore.inMemory();
    // Chosen by the user; which one is the engine's to say.
    await settings.setString(SettingKeys.language, 'chosen');
    await tester.pumpWidget(
      QnpApp(
        router: router,
        notifier: FakeNotifier(),
        deps: SharedDeps(
          settings: settings,
          engine: const EngineInfo(bridgeVersion: '1', engineVersion: '2'),
          hub: hub,
          time: EngineTimeSource(),
        ),
      ),
    );
    engine.notify();
    await tester.pump();
    await tester.pump();
  }

  Future<void> settle(WidgetTester tester) async {
    for (var i = 0; i < 10; i++) {
      await tester.pump(const Duration(milliseconds: 100));
    }
  }

  String at() => router.state.uri.path;

  for (final (name, size) in testSizes) {
    for (final (language, l10n) in <(String, AppLocalizations)>[
      ('en', AppLocalizationsEn()),
      ('zh-TW', AppLocalizationsZhTw()),
    ]) {
      testWidgets('every page fits $name in $language', (tester) async {
        await open(tester, size: size, language: language);
        expect(at(), AppRoutes.wall);

        for (final window in WindowMode.values) {
          if (window == WindowMode.desk) {
            router.go(AppRoutes.wall);
            await settle(tester);
            await openDesk(tester, l10n);
            await settle(tester);
            hub.desk!.addNotice(notice('event', {'event': eventView()}));
            await settle(tester);
            expect(at(), AppRoutes.desk);
          }
          for (final (location, page) in [
            (AppRoutes.helicorder(window, 'TW.NACB..BHZ'), HelicorderPage),
            (AppRoutes.analysis(window, 'TW.NACB..BHZ'), AnalysisPage),
            (AppRoutes.log(window), LogPage),
            (AppRoutes.settings(window), SettingsPage),
          ]) {
            router.push<void>(location).ignore();
            await settle(tester);
            expect(find.byType(page), findsOneWidget, reason: location);
            expect(tester.takeException(), isNull, reason: location);
            router.pop();
            await settle(tester);
            expect(find.byType(page), findsNothing, reason: location);
          }
        }
      });
    }
  }

  testWidgets('the tabs of a phone open over the waves, one at a time', (
    tester,
  ) async {
    await open(tester);
    expect(find.byType(StationsTab), findsNothing);
    await tester.tap(find.byIcon(Icons.sensors).hitTestable().first);
    await settle(tester);
    expect(find.byType(StationsTab), findsOneWidget);
    await tester.tap(
      find.text(AppLocalizationsEn().panelMap).hitTestable().first,
    );
    await settle(tester);
    expect(find.byType(MapTab), findsOneWidget);
    await tester.tap(
      find.byIcon(Icons.format_list_bulleted).hitTestable().first,
    );
    await settle(tester);
    expect(find.byType(EventsColumn), findsOneWidget);
    expect(find.byType(MapTab).hitTestable(), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets("the system's bars follow the theme", (tester) async {
    await open(tester);
    for (final (theme, signs) in [
      ('light', Brightness.dark),
      ('dark', Brightness.light),
    ]) {
      engine
        ..put('general', {'locale': 'en', 'theme': theme})
        ..notify();
      await settle(tester);
      final style = SystemChrome.latestStyle!;
      expect(style.statusBarIconBrightness, signs, reason: theme);
      expect(style.systemNavigationBarIconBrightness, signs, reason: theme);
      expect(style.systemNavigationBarContrastEnforced, isFalse);
    }
  });

  testWidgets('a desk stays open while the wall is in front', (tester) async {
    await open(tester, size: const Size(1194, 834));
    final l10n = AppLocalizationsEn();
    await openDesk(tester, l10n);
    await settle(tester);
    expect(at(), AppRoutes.desk);
    expect(find.byType(DataTab), findsOneWidget);
    // Folded until a hand-off or the user opens it.
    expect(find.byType(InspectorPanel), findsNothing);
    await tester.tap(find.byIcon(Icons.fact_check_outlined));
    await settle(tester);
    expect(find.byType(InspectorPanel), findsOneWidget);
    final desk = hub.desk;

    await tester.tap(find.byIcon(Icons.arrow_back));
    await settle(tester);
    expect(at(), AppRoutes.wall);
    expect(hub.desk, same(desk));

    // With one open, the button is a menu of what there is.
    await openDesk(tester, l10n);
    await settle(tester);
    expect(at(), AppRoutes.wall);
    await tester.tap(entry('${l10n.reviewShellRole} #1'));
    await settle(tester);
    expect(hub.desks, [desk]);
    expect(at(), AppRoutes.desk);

    await tester.tap(find.byIcon(Icons.close).hitTestable().first);
    await settle(tester);
    expect(at(), AppRoutes.wall);
    expect(hub.desk, isNull);
    expect(tester.takeException(), isNull);
  });

  testWidgets('several desks stay open, each with what is its own', (
    tester,
  ) async {
    await open(tester, size: const Size(1194, 834));
    final l10n = AppLocalizationsEn();
    final role = l10n.reviewShellRole;
    final chip = find.byType(ReviewRoleChip);
    Finder says(String text) => find.descendant(
      of: chip,
      matching: find.textContaining(text, findRichText: true),
    );
    await openDesk(tester, l10n);
    await settle(tester);
    final first = hub.desk!
      ..addNotice(notice('event', {'event': _edited}))
      ..addNotice(
        notice('mseed_loaded', {
          'mseed': {
            'files': ['a.mseed'],
            'channels': [
              {'net': 'TW', 'sta': 'NACB', 'loc': '', 'cha': 'BHZ'},
            ],
            't0': 1000.0,
            't1': 1600.0,
            'traces': 1,
          },
        }),
      );
    await settle(tester);
    expect(says('$role #1 ML 3.4'), findsOneWidget);
    // Its waves are asked for while it is on the page.
    expect(_views(first), {'main'});
    final map = find.text(l10n.panelMap).first;
    await tester.ensureVisible(map);
    await settle(tester);
    await tester.tap(map);
    await settle(tester);
    expect(find.byType(DataTab).hitTestable(), findsNothing);

    // A second one from the wall, which says what the first is.
    await tester.tap(find.byIcon(Icons.arrow_back));
    await settle(tester);
    await openDesk(tester, l10n);
    await settle(tester);
    expect(entry('$role #1 ML 3.4'), findsOneWidget);
    expect(entry('● ${l10n.eventpanelUnsaved}'), findsOneWidget);
    await tester.tap(entry(l10n.desksNew));
    await settle(tester);
    expect(at(), AppRoutes.desk);
    expect(hub.desks, hasLength(2));
    final second = hub.desk!;
    expect(says('$role #2'), findsOneWidget);
    expect(find.textContaining('ML 3.4', findRichText: true), findsNothing);
    expect(find.byType(DataTab).hitTestable(), findsOneWidget);
    // The first goes on, and nobody draws it.
    expect(find.byType(ReviewRoleChip, skipOffstage: false), findsOneWidget);
    expect(find.byType(MapTab).hitTestable(), findsNothing);
    expect(_views(first), isEmpty);
    expect(first.noticesHasListener, isTrue);

    // Back to the first, as it was left.
    await tester.tap(chip);
    await settle(tester);
    await tester.tap(entry('$role #1 ML 3.4'));
    await settle(tester);
    expect(says('$role #1 ML 3.4'), findsOneWidget);
    expect(find.byType(MapTab).hitTestable(), findsOneWidget);
    expect(find.byType(DataTab).hitTestable(), findsNothing);
    expect(_views(first), {'main'});
    expect(_views(second), isEmpty);

    // It closes after the question; the other one stays.
    await tester.tap(find.byIcon(Icons.more_horiz).hitTestable().first);
    await settle(tester);
    await tester.tap(entry(l10n.reviewDeskClose));
    await settle(tester);
    expect(find.text(l10n.reviewDeskUnsavedClose), findsOneWidget);
    expect(hub.closedDesks, isEmpty);
    await tester.tap(find.text(l10n.confirmDiscard));
    await settle(tester);
    expect(at(), AppRoutes.wall);
    expect(hub.closedDesks, ['manual-1']);
    expect(hub.desks, [second]);
    await openDesk(tester, l10n);
    await settle(tester);
    expect(entry('$role #1 ML 3.4'), findsNothing);
    expect(entry('$role #2'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

/// An entry of the menu that is open: the bar behind it may say the same.
Finder entry(String text) =>
    find.descendant(of: find.byType(QnMenuList), matching: find.text(text));

/// The viewports [window] draws now, by what it was asked for.
Set<Object?> _views(FakeEngineWindow window) {
  final views = <Object?>{};
  for (final (name, args) in window.calls) {
    if (name == 'set_viewport') views.add((args['spec']! as Map)['id']);
    if (name == 'remove_viewport') views.remove(args['id']);
  }
  return views;
}

/// The workspace of a desk with one event that was changed.
final Map<String, Object?> _edited = eventView({
  'dirty': true,
  'current_id': 'e1',
  'events': [
    {
      'id': 'e1',
      'number': 1,
      'dirty': true,
      'magnitude': {'value': 3.4, 'type': 'ML'},
    },
  ],
});

/// Taps the monitor wall's way to the desk, in its bar or in the bar's menu.
Future<void> openDesk(WidgetTester tester, AppLocalizations l10n) async {
  final button = find.text(l10n.liveShellOpenReview).hitTestable();
  if (button.evaluate().isEmpty) {
    await tester.tap(find.byIcon(Icons.more_horiz).hitTestable().first);
    await tester.pumpAndSettle();
  }
  await tester.tap(find.text(l10n.liveShellOpenReview).hitTestable().first);
  await tester.pump();
}
