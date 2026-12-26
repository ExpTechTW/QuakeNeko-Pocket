import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/settings/setting_keys.dart';
import 'package:quakeneko_pocket/core/settings/settings_store.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/inspector/domain/auto_tables.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/auto_locate_controller.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/event_detail_cards.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/event_table.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/inspector_panel.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/event/event_menu.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

import '../../core/engine/notices.dart';
import '../../support/window_harness.dart';
import 'event_fixture.dart';

void main() {
  late FakeWindow window;
  late AppLocalizations l10n;
  late AutoLocateController autoLocate;

  Object? sent() => window.engine.lastArgs('event_command')?['cmd'];
  WorkspaceController workspace() => window.scope.workspace;

  Future<void> update(
    WidgetTester tester, [
    Map<String, Object?> over = const {},
  ]) async {
    window.engine.addNotice(notice('event', {'event': eventView(over)}));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
  }

  /// The column at the end of a screen of [size], [width] wide.
  Future<void> show(
    WidgetTester tester, {
    Map<String, Object?>? event = const {},
    Size size = const Size(1194, 834),
    double width = 420,
    AppLanguage language = AppLanguage.en,
    Set<EventSection>? only,
  }) async {
    window = FakeWindow(mode: WindowMode.desk);
    autoLocate = AutoLocateController.attach(window.scope);
    if (only != null) {
      workspace().setEventPanel(
        open: {
          for (final section in EventSection.values)
            section: only.contains(section),
        },
      );
    }
    l10n = await pumpInWindow(
      tester,
      window,
      Material(
        child: Align(
          alignment: Alignment.centerRight,
          child: SizedBox(
            width: width,
            child: InspectorPanel(
              autoLocate: autoLocate,
              events: ListView(
                shrinkWrap: true,
                children: const [Text('the lists')],
              ),
            ),
          ),
        ),
      ),
      size: size,
      language: language,
      providers: [
        ChangeNotifierProvider(create: (_) => SettingsStore.inMemory()),
      ],
    );
    if (event != null) await update(tester, event);
  }

  final two = {
    'events': [
      ...eventView()['events']! as List<Object?>,
      {'id': 'e2', 'number': 2, 'time': 60, 'n_picks': 4, 'n_stations': 3},
    ],
  };

  group('the header', () {
    testWidgets('goes round the events, each in its window', (tester) async {
      await show(tester, event: two);
      expect(find.text('#1/2'), findsOneWidget);
      await tester.tap(control(l10n.eventsNextEvent));
      expect(sent(), {'type': 'select_event', 'id': 'e2'});
      final (:t0, :t1) = workspace().state.window.edges(0);
      expect(t0, lessThan(60));
      expect(t1, greaterThan(60));
      window.engine.calls.clear();
      await tester.tap(control(l10n.eventsPrevEvent));
      expect(sent(), {'type': 'select_event', 'id': 'e2'});
    });

    testWidgets('unfolds the lists', (tester) async {
      await show(tester, event: two, only: const {});
      expect(find.text('the lists'), findsNothing);
      await tester.tap(find.text('#1/2'));
      await tester.pump();
      expect(find.text('the lists'), findsOneWidget);
    });

    testWidgets('leaves an opened event', (tester) async {
      await show(tester);
      expect(control(l10n.eventpanelExit), findsNothing);
      await update(tester, {'path': '/events/a.json'});
      await tester.tap(control(l10n.eventpanelExit));
      expect(sent(), {'type': 'new_event'});
    });

    testWidgets('folds the column', (tester) async {
      await show(tester);
      await tester.tap(control(l10n.eventpanelCollapse));
      expect(workspace().state.eventPanel.collapsed, isTrue);
    });
  });

  group('the status', () {
    testWidgets('says what a location still needs', (tester) async {
      const need = {
        'key': 'event.need_picks',
        'args': {'picks': '3', 'stations': '2'},
      };
      await show(
        tester,
        event: {
          'origin': null,
          'prerequisites': {'locate': need, 'autopick': null},
        },
        only: const {},
      );
      final hint = l10n.eventNeedPicks(picks: '3', stations: '2');
      expect(find.text(hint), findsOneWidget);
      await update(tester, {'pending': 'locating', 'origin': null});
      expect(find.text(hint), findsNothing);
      expect(find.text(l10n.eventAutoLocating), findsOneWidget);
    });

    testWidgets('keeps the last message in view', (tester) async {
      await show(
        tester,
        event: {
          'message': {
            'key': 'event.saved',
            'args': {'path': '/events/a.json'},
          },
        },
        only: const {},
      );
      expect(find.textContaining('/events/a.json'), findsOneWidget);
    });
  });

  group('the sections', () {
    testWidgets('are there before the engine sent an event', (tester) async {
      await show(tester, event: null);
      expect(find.text(l10n.eventpanelEmpty), findsOneWidget);
      expect(find.text(l10n.reviewInspectorNoOrigin), findsOneWidget);
      expect(find.byType(EventMenu), findsOneWidget);
    });

    testWidgets('fold, and remember it', (tester) async {
      await show(tester);
      await tester.tap(find.text(l10n.reviewInspectorSummary));
      await tester.pump();
      expect(
        workspace().state.eventPanel.open,
        isNot(contains(EventSection.summary)),
      );
    });

    testWidgets('come into view when they are asked for, once', (tester) async {
      await show(tester, event: fullEvent());
      final title = find.text(l10n.inspectorStepLocate);
      expect(tester.getTopLeft(title).dy, greaterThan(834));
      workspace().revealSection(EventSection.locate);
      await tester.pump();
      await tester.pump();
      expect(tester.getTopLeft(title).dy, inInclusiveRange(0, 834));
      expect(workspace().state.inspectorReveal, isNull);
      // The user scrolls away, and stays there.
      await tester.drag(
        find.text(l10n.inspectorModel).last,
        const Offset(0, 300),
      );
      await tester.pump(const Duration(seconds: 1));
      final after = tester.getTopLeft(title).dy;
      await update(tester, fullEvent());
      expect(tester.getTopLeft(title).dy, after);
    });

    testWidgets(
      'come back scrolled as they were, and their tables at the top',
      (tester) async {
        final shown = ValueNotifier(true);
        addTearDown(shown.dispose);
        window = FakeWindow(mode: WindowMode.desk);
        autoLocate = AutoLocateController.attach(window.scope);
        l10n = await pumpInWindow(
          tester,
          window,
          Material(
            child: Align(
              alignment: Alignment.centerRight,
              child: SizedBox(
                width: 340,
                child: ValueListenableBuilder(
                  valueListenable: shown,
                  builder: (context, open, _) => open
                      ? InspectorPanel(
                          autoLocate: autoLocate,
                          events: const Text('the lists'),
                        )
                      : const SizedBox(),
                ),
              ),
            ),
          ),
          size: const Size(874, 402),
        );
        await update(tester, fullEvent());
        ScrollPosition column() => tester
            .state<ScrollableState>(
              find
                  .ancestor(
                    of: find.text(l10n.inspectorStepLocate),
                    matching: find.byType(Scrollable),
                  )
                  .first,
            )
            .position;
        final inside = find.descendant(
          of: find.byType(EventTable),
          matching: find.byType(Scrollable),
        );
        column().jumpTo(150);
        await tester.pump();
        shown.value = false;
        await tester.pump();
        shown.value = true;
        await tester.pump();
        expect(column().pixels, 150);
        expect(inside, findsAtLeast(2));
        for (final table in tester.stateList<ScrollableState>(inside)) {
          expect(table.position.pixels, 0);
        }
      },
    );

    testWidgets('stay in view while results fill the ones above', (
      tester,
    ) async {
      const bare = {
        'origin': null,
        'picks': <Object?>[],
        'magnitudes': <Object?>[],
      };
      const phone = Size(874, 402);
      await show(tester, event: bare, size: phone, width: 340);
      final title = find.text(l10n.inspectorStepLocate);
      void inView() =>
          expect(tester.getTopLeft(title).dy, inInclusiveRange(0, 380));
      workspace().revealSection(EventSection.locate);
      await tester.pump();
      await tester.pump();
      inView();
      await update(tester, {...bare, 'pending': 'picking'});
      inView();
      await update(tester, fullEvent({'pending': 'locating'}));
      await tester.pump();
      inView();
      await update(tester, fullEvent());
      await tester.pump();
      inView();
      // The figures after the last job come in late.
      await update(tester, bare);
      await update(tester, fullEvent());
      await tester.pump();
      inView();
      // The user scrolls away, and stays there.
      await tester.drag(find.byType(InspectorPanel), const Offset(0, 120));
      await tester.pump(const Duration(seconds: 1));
      double offset() => tester
          .state<ScrollableState>(
            find.ancestor(of: title, matching: find.byType(Scrollable)).first,
          )
          .position
          .pixels;
      final after = offset();
      await update(tester, fullEvent({'pending': 'locating'}));
      expect(offset(), after);
    });
  });

  group('the location step', () {
    const only = {EventSection.locate};
    testWidgets('locates now, or says why it cannot', (tester) async {
      await show(tester, only: only);
      await tester.tap(find.text(l10n.eventRelocate));
      expect((sent()! as Map)['type'], 'locate');
      window.engine.calls.clear();
      await update(tester, {
        'origin': null,
        'prerequisites': {
          'locate': {
            'key': 'event.need_picks',
            'args': {'picks': '1', 'stations': '1'},
          },
        },
      });
      await tester.tap(find.text(l10n.eventRelocate));
      autoLocate.locateNow();
      expect(sent(), isNull);
    });

    testWidgets('counts down to the location of an edit', (tester) async {
      await show(tester, only: only, event: {'origin_stale': true});
      expect(find.text(l10n.eventOriginStale), findsOneWidget);
      expect(find.text(l10n.eventAutoRelocateIn(seconds: 5)), findsOneWidget);
      await tester.pump(const Duration(seconds: 2));
      expect(find.text(l10n.eventAutoRelocateIn(seconds: 3)), findsOneWidget);
      await tester.pump(const Duration(seconds: 3));
      expect((sent()! as Map)['type'], 'locate');
      await update(tester, {'origin_stale': true, 'pending': 'locating'});
      expect(find.text(l10n.eventAutoLocating), findsWidgets);
    });

    testWidgets('chooses the model, its terms and its tables', (tester) async {
      await show(tester, only: only);
      expect(find.text(l10n.inspectorTablesNeeded), findsNothing);
      await tester.tap(find.byType(QnMenuButton).last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('TW-PS-H14 3-D'));
      await tester.pumpAndSettle();
      expect(window.settings.section('locate')['model'], 'tw_ps_h14');
      expect(find.text(l10n.inspectorTablesNeeded), findsOneWidget);
      await tester.tap(find.text(l10n.eventTablesBuild));
      expect((sent()! as Map)['type'], 'build_tables3d');
      await tester.tap(find.text(l10n.inspectorStationTerms));
      await tester.pumpAndSettle();
      expect(window.settings.section('locate')['station_terms'], isFalse);
      await update(tester, {
        'tables': {
          'requested': 8,
          'ready': 3,
          'pending': 4,
          'building': 1,
          'failed': 0,
        },
      });
      expect(
        find.text(l10n.inspectorTablesProgress(ready: 3, requested: 8)),
        findsOneWidget,
      );
      expect(find.text(l10n.eventTablesBuild), findsNothing);
    });

    testWidgets('switches the tables that build by themselves', (tester) async {
      await show(tester, only: only);
      final label = find.text(l10n.tables3dAuto);
      expect(label, findsNothing);
      window.settings
        ..put('locate', {'model': 'tw_ps_h14', 'station_terms': true})
        ..notify();
      await tester.pump();
      expect(
        find.text(l10n.tables3dAutoHint(n: autoTablesLimit)),
        findsOneWidget,
      );
      final settings = tester.element(label).read<SettingsStore>();
      expect(settings.getBool(SettingKeys.autoTables3d), isNull);
      await tester.ensureVisible(label);
      await tester.tap(label);
      await tester.pump();
      expect(settings.getBool(SettingKeys.autoTables3d), isTrue);
      await tester.tap(label);
      expect(settings.getBool(SettingKeys.autoTables3d), isFalse);
    });

    testWidgets('offers the global stations when the engine does', (
      tester,
    ) async {
      await show(
        tester,
        only: only,
        event: {
          'global_stations': {'block': null, 'suggested': true},
        },
      );
      expect(find.text(l10n.eventGlobalStationsSuggest), findsOneWidget);
      await tester.tap(find.text(l10n.eventAddGlobalStations));
      expect(sent(), {'type': 'add_global_stations'});
    });
  });

  testWidgets('the magnitude step says what is measured', (tester) async {
    await show(
      tester,
      only: const {EventSection.magnitude},
      event: {
        'measuring': {'stage': 'global_adding', 'done': 3, 'total': 30},
      },
    );
    expect(
      find.textContaining(l10n.jobStations(done: 3, total: 30)),
      findsOneWidget,
    );
  });

  group('fits', () {
    testWidgets('large text', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 1.5;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      await show(tester, event: fullEvent(), width: 340);
      expect(tester.takeException(), isNull);
    });

    for (final (name, size) in testSizes) {
      for (final language in [AppLanguage.en, AppLanguage.zhTW]) {
        for (final (state, event) in [
          ('full', fullEvent()),
          ('empty', null),
          ('at work', fullEvent({'pending': 'locating'})),
        ]) {
          testWidgets('$name, ${language.name}, $state', (tester) async {
            // The narrowest the column gets: a portrait phone has it whole.
            final width = size.width < 400 ? size.width : 280.0;
            await show(
              tester,
              size: size,
              width: width,
              event: event,
              language: language,
            );
            await tester.pump(const Duration(seconds: 1));
            expect(tester.takeException(), isNull);
          });
        }

        testWidgets('$name, ${language.name}, the 3-D tables', (tester) async {
          await show(
            tester,
            size: size,
            width: size.width < 400 ? size.width : 280,
            language: language,
            only: const {EventSection.locate},
          );
          window.settings
            ..put('locate', {'model': 'tw_ps_h14', 'station_terms': true})
            ..notify();
          await tester.pump();
          expect(find.text(l10n.tables3dAuto), findsOneWidget);
          expect(tester.takeException(), isNull);
        });

        testWidgets('$name, ${language.name}, the read-only cards', (
          tester,
        ) async {
          window = FakeWindow();
          l10n = await pumpInWindow(
            tester,
            window,
            Material(
              child: Align(
                alignment: Alignment.centerRight,
                child: SizedBox(
                  width: size.width < 400 ? size.width : 280,
                  child: const SingleChildScrollView(child: EventDetailCards()),
                ),
              ),
            ),
            size: size,
            language: language,
          );
          await update(tester, fullEvent());
          expect(tester.takeException(), isNull);
          expect(control(l10n.inspectorPickDelete), findsNothing);
          expect(find.text(l10n.eventpanelTabArrivals), findsOneWidget);
          expect(find.text(l10n.eventRelocate), findsNothing);
        });
      }
    }
  });
}
