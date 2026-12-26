import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/engine_notice.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/review/presentation/workspace_events.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

import '../../../support/window_harness.dart';
import '../review_harness.dart';

void main() {
  // 2026-12-16 03:42:50 in Taipei.
  final time =
      DateTime.utc(2026, 12, 15, 19, 42, 50).millisecondsSinceEpoch / 1e3;

  Map<String, Object?> located(
    int number, {
    bool dirty = false,
    Map<String, Object?> more = const {},
  }) => deskEvent(
    number,
    dirty: dirty,
    more: {
      'time': time + 600 * number,
      'lat': 23.85,
      'lon': 121.6,
      'depth_km': 14.2,
      'quality': 'B',
      'n_picks': 22,
      'n_stations': 14,
      'located': true,
      ...more,
    },
  );

  Future<AppLocalizations> pumpList(
    WidgetTester tester,
    FakeWindow window, {
    Size size = const Size(844, 390),
    AppLanguage language = AppLanguage.en,
  }) => pumpInWindow(
    tester,
    window,
    const Align(
      alignment: Alignment.topLeft,
      child: SizedBox(width: 296, child: WorkspaceEvents(maxHeight: 200)),
    ),
    size: size,
    language: language,
  );

  EngineNotice loaded(double t0, double t1) => EngineNotice(
    type: 'history',
    data: {
      'history': {
        'state': 'ready',
        't0': t0,
        't1': t1,
        'channels': <Object?>[],
      },
    },
  );

  testOnScreens('lists the events with what is known of them', (
    tester,
    size,
    language,
  ) async {
    final window = FakeWindow(mode: WindowMode.desk);
    final l10n = await pumpList(tester, window, size: size, language: language);
    await say(
      tester,
      window,
      deskNotice([
        located(
          2,
          dirty: true,
          more: {
            'origin_stale': true,
            'reference': 'cwa-115100',
            'auto_id': 'qn-a',
            'magnitude': {
              'value': 6.58,
              'type': 'Mw',
              'lower_bound': true,
              'warnings': [
                {
                  'key': 'event.mag_warning.few_stations',
                  'args': {'n': '2'},
                },
              ],
            },
          },
        ),
        deskEvent(1),
      ]),
    );
    expect(tester.takeException(), isNull);
    expect(find.text(l10n.eventsListSummary(events: 2)), findsOneWidget);
    // In the engine's number order, whatever the order they came in.
    expect(
      tester.getTopLeft(find.text('#1')).dy,
      lessThan(tester.getTopLeft(find.text('#2')).dy),
    );
    expect(find.text('Mw ≥6.6'), findsOneWidget);
    expect(find.text('04:02:50'), findsOneWidget);
    expect(find.text('23.85°N 121.60°E · 14 km'), findsOneWidget);
    expect(find.text('B'), findsOneWidget);
    expect(find.text('22/14'), findsOneWidget);
    for (final chip in [
      l10n.eventsChipUnlocated,
      l10n.eventsChipStale,
      '● ${l10n.eventpanelUnsaved}',
      l10n.eventsCatalog,
      l10n.eventsAuto,
    ]) {
      expect(find.text(chip), findsOneWidget, reason: chip);
    }
  });

  testWidgets('is not there for one event without loose picks', (tester) async {
    final window = FakeWindow(mode: WindowMode.desk);
    await pumpList(tester, window);
    expect(find.byType(QnBar), findsNothing);
    await say(tester, window, deskNotice([deskEvent(1)]));
    expect(find.byType(QnBar), findsNothing);
    await say(
      tester,
      window,
      deskNotice([deskEvent(1)], more: {'unassociated': 3}),
    );
    expect(find.byType(QnBar), findsOneWidget);
    // Nothing to step through.
    expect(find.byIcon(Icons.chevron_left), findsNothing);
  });

  testWidgets('a tap opens the event and moves the waves to it', (
    tester,
  ) async {
    final window = FakeWindow(mode: WindowMode.desk);
    await pumpList(tester, window);
    await say(tester, window, deskNotice([located(1), located(2)]));
    await tester.tap(find.text('#2'));
    await pumpWork(tester);
    expect(eventCommands(window), [
      {'type': 'select_event', 'id': 'e2'},
    ]);
    final at = time + 1200;
    expect(window.scope.workspace.state.window, FixedWindow(at - 25, at + 125));
    expect(window.scope.workspace.state.history, hasLength(1));

    // The current event is not selected again, and the waves stay inside what
    // is loaded.
    await say(tester, window, loaded(time + 590, time + 900));
    await tester.tap(find.text('#1'));
    await pumpWork(tester);
    expect(eventCommands(window), hasLength(1));
    expect(
      window.scope.workspace.state.window,
      FixedWindow(time + 590, time + 740),
    );
  });

  testWidgets('steps round the list', (tester) async {
    final window = FakeWindow(mode: WindowMode.desk);
    await pumpList(tester, window);
    await say(tester, window, deskNotice([located(1), located(2), located(3)]));
    await tester.tap(find.byIcon(Icons.chevron_left));
    await tester.tap(find.byIcon(Icons.chevron_right));
    await pumpWork(tester);
    expect(eventCommands(window), [
      {'type': 'select_event', 'id': 'e3'},
      {'type': 'select_event', 'id': 'e2'},
    ]);
  });

  testWidgets('says why nothing opens while a job runs', (tester) async {
    final window = FakeWindow(mode: WindowMode.desk);
    final l10n = await pumpList(tester, window);
    await say(
      tester,
      window,
      deskNotice([located(1), located(2)], more: {'pending': 'locate'}),
    );
    await tester.tap(find.text('#2'));
    await pumpWork(tester);
    expect(eventCommands(window), isEmpty);
    expect(find.text(l10n.eventsBusy), findsOneWidget);
    // Let the reason go.
    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.more_horiz).last);
    await tester.pumpAndSettle();
    expect(find.text(l10n.eventsBusy), findsWidgets);
    // Moving the waves loses nothing and stays possible.
    await tester.tap(find.text(l10n.eventsFocusWave));
    await tester.pumpAndSettle();
    expect(window.scope.workspace.state.window, isA<FixedWindow>());
    expect(eventCommands(window), isEmpty);
  });

  testWidgets('a row menu removes, and asks first for unsaved edits', (
    tester,
  ) async {
    final window = FakeWindow(mode: WindowMode.desk);
    final l10n = await pumpList(tester, window);
    await say(
      tester,
      window,
      deskNotice([located(1), located(2, dirty: true)]),
    );
    await tester.longPress(find.text('#1'));
    await tester.pumpAndSettle();
    // The hold opened the menu and did not open the event as well.
    expect(eventCommands(window), isEmpty);
    await tester.tap(find.text(l10n.eventsRemoveKeep));
    await tester.pumpAndSettle();
    expect(eventCommands(window), [
      {'type': 'remove_event', 'id': 'e1', 'keep_picks': true},
    ]);

    await tester.longPress(find.text('#2'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.eventsRemoveAll));
    await tester.pumpAndSettle();
    expect(eventCommands(window), hasLength(1));
    expect(
      window.scope.workspace.state.modal,
      const WorkspaceModal.confirm(
        ConfirmAction.removeEvent(id: 'e2', keepPicks: false),
      ),
    );
  });

  testWidgets('shows an epicentre on the map', (tester) async {
    final window = FakeWindow(mode: WindowMode.desk);
    final l10n = await pumpList(tester, window);
    await say(tester, window, deskNotice([deskEvent(1), located(2)]));
    // An event without an origin has no place to show.
    await tester.longPress(find.text('#1'));
    await tester.pumpAndSettle();
    expect(find.text(l10n.inspectorShowOnMap), findsNothing);
    expect(find.text(l10n.eventsFocusWave), findsNothing);
    await tester.tapAt(const Offset(700, 300));
    await tester.pumpAndSettle();

    await tester.longPress(find.text('#2'));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.inspectorShowOnMap));
    await tester.pumpAndSettle();
    final page = window.scope.workspace.state;
    expect(page.left.tab, LeftTab.map);
    expect(
      page.mapFocus,
      isA<MapFocusPoint>()
          .having((at) => at.lat, 'lat', 23.85)
          .having((at) => at.lon, 'lon', 121.6),
    );
  });

  testWidgets('adds an event and clears the workspace', (tester) async {
    final window = FakeWindow(mode: WindowMode.desk);
    final l10n = await pumpList(tester, window);
    await say(tester, window, deskNotice([located(1), located(2)]));
    await tester.tap(find.byIcon(Icons.add));
    await tester.tap(find.byIcon(Icons.more_horiz).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.eventsClear));
    await tester.pumpAndSettle();
    expect(eventCommands(window), [
      {'type': 'new_event'},
      {'type': 'clear_workspace'},
    ]);
  });
}
