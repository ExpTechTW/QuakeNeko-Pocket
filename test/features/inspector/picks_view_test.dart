import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/session/engine_session.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/arrivals_table.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/origin_card.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/picks_view.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

import '../../core/engine/notices.dart';
import '../../support/window_harness.dart';
import 'event_fixture.dart';

void main() {
  late FakeWindow window;
  late AppLocalizations l10n;

  Object? sent() => window.engine.lastArgs('event_command')?['cmd'];
  WorkspaceState state() => window.scope.workspace.state;

  Future<void> update(
    WidgetTester tester, [
    Map<String, Object?> over = const {},
  ]) async {
    window.engine.addNotice(notice('event', {'event': eventView(over)}));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
  }

  Future<void> ready(WidgetTester tester) async {
    window.engine.addNotice(
      notice('history', {
        'history': {'state': 'ready', 't0': 0, 't1': 120},
      }),
    );
    await tester.pump();
    await tester.pump();
  }

  Future<void> show(
    WidgetTester tester,
    Widget Function(EventView event) child, {
    Map<String, Object?> event = const {},
    WindowMode mode = WindowMode.desk,
  }) async {
    window = FakeWindow(mode: mode);
    l10n = await pumpInWindow(
      tester,
      window,
      Material(
        child: SingleChildScrollView(
          child: Builder(
            builder: (context) => child(
              context.select<EngineSession, EventView?>(
                    (session) => session.state.event,
                  ) ??
                  EventView.empty,
            ),
          ),
        ),
      ),
      // The test font is wider than ours: every column in view.
      size: const Size(700, 800),
    );
    await update(tester, event);
  }

  Widget picks(EventView event) => PicksView(event: event, maxHeight: 400);

  group('the picks', () {
    testWidgets('are edited in their row', (tester) async {
      await show(tester, picks);
      await tester.tap(control(l10n.eventPolarityCycle(value: '▲')).first);
      expect(sent(), {'type': 'set_polarity', 'id': 'p1', 'polarity': 'Down'});
      await tester.tap(control(l10n.eventWeightCycle(value: 0)).first);
      expect(sent(), {'type': 'set_weight', 'id': 'p1', 'weight': 1});
      await tester.tap(control(l10n.inspectorPickDelete).first);
      expect(sent(), {'type': 'delete_pick', 'id': 'p1'});
      await tester.tap(control(l10n.keysUndo));
      expect(sent(), {'type': 'undo'});
      await tester.tap(control(l10n.keysRedo));
      expect(sent(), {'type': 'redo'});
    });

    testWidgets('are shown in the waves by a tap', (tester) async {
      await show(tester, picks);
      await tester.tap(find.textContaining('SSLB'));
      await tester.pump();
      expect(state().selectedPick, 'p2');
      expect(state().selection, ['TW.SSLB..BHZ']);
      expect(state().rows.map((row) => row.nslc), contains('TW.SSLB..BHZ'));
      final (:t0, :t1) = state().window.edges(0);
      expect((t0 + t1) / 2, closeTo(34, 0.001));
    });

    testWidgets('cannot be edited while the engine works', (tester) async {
      await show(tester, picks, event: {'pending': 'locating'});
      await tester.tap(control(l10n.eventPolarityCycle(value: '▲')).first);
      await tester.tap(control(l10n.keysUndo));
      expect(sent(), isNull);
      await tester.longPress(
        control(l10n.eventPolarityCycle(value: '▲')).first,
      );
      await tester.pump(const Duration(seconds: 1));
      expect(find.text(l10n.eventsBusy), findsOneWidget);
    });

    testWidgets('are only shown on the monitor wall', (tester) async {
      await show(tester, picks, mode: WindowMode.live);
      expect(find.textContaining('NACB'), findsNWidgets(2));
      expect(control(l10n.keysUndo), findsNothing);
      expect(control(l10n.inspectorPickDelete), findsNothing);
      expect(find.text(l10n.eventsUnassociated(count: 1)), findsNothing);
    });

    testWidgets('say how to begin, by what is loaded', (tester) async {
      await show(tester, picks, event: {'picks': <Object?>[]});
      expect(find.text(l10n.eventEmptyPicksManual), findsOneWidget);
      expect(find.text(l10n.inspectorRunAuto), findsNothing);
      await ready(tester);
      expect(find.text(l10n.eventEmptyPicks), findsOneWidget);
      expect(find.text(l10n.inspectorRunAuto), findsOneWidget);
    });
  });

  group('auto-pick', () {
    Future<void> load(WidgetTester tester, Map<String, Object?> event) async {
      await show(tester, picks, event: event);
      // Loaded records come with rows and a window of their own.
      await ready(tester);
      window.scope.workspace
        ..applyPreset(['TW.NACB..BHZ', 'TW.SSLB..BHZ'])
        ..setWindow(const FixedWindow(10, 100));
      await tester.pump();
    }

    testWidgets('picks the rows and the window on screen', (tester) async {
      await load(tester, {'picks': <Object?>[], 'other_picks': <Object?>[]});
      await tester.tap(find.text(l10n.inspectorRunAuto));
      expect(sent(), {
        'type': 'auto_pick',
        'channels': [
          {'net': 'TW', 'sta': 'NACB', 'loc': '', 'cha': 'BHZ'},
          {'net': 'TW', 'sta': 'SSLB', 'loc': '', 'cha': 'BHZ'},
        ],
        't0': 10,
        't1': 100,
      });
    });

    testWidgets('asks before it replaces manual picks', (tester) async {
      await load(tester, {
        'picks': [
          {...pick('p1'), 'source': 'Manual', 'method': 'manual'},
          pick('p2'),
        ],
        'other_picks': <Object?>[],
      });
      await tester.tap(find.text(l10n.inspectorRunAuto));
      expect(sent(), isNull);
      expect(
        state().modal,
        isA<ConfirmAutopickModal>().having(
          (modal) => modal.manualCount,
          'manualCount',
          1,
        ),
      );
    });

    testWidgets('waits for the engine and spins while it picks', (
      tester,
    ) async {
      await load(tester, {'pending': 'picking'});
      await tester.tap(find.text(l10n.inspectorRunAuto));
      expect(sent(), isNull);
    });
  });

  group('the unassociated picks', () {
    final loose = {
      'other_picks': [
        pick('o1', event: null, time: 77),
        pick('o2', nslc: 'TW.SSLB..BHZ', event: null, time: 78),
      ],
      'unassociated': 2,
    };

    testWidgets('unfold, and join the event one by one or all', (tester) async {
      await show(tester, picks, event: loose);
      expect(control(l10n.pickAssociate), findsNothing);
      await tester.tap(find.text(l10n.eventsUnassociated(count: 2)));
      await tester.pumpAndSettle();
      await tester.tap(control(l10n.pickAssociate).first);
      expect(sent(), {'type': 'associate_pick', 'id': 'o1'});
      window.engine.calls.clear();
      await tester.tap(find.text(l10n.eventsAssociateAll));
      await tester.pumpAndSettle();
      expect(
        [
          for (final call in window.engine.calls)
            if (call.$1 == 'event_command') (call.$2['cmd']! as Map)['id'],
        ],
        ['o1', 'o2'],
      );
    });

    testWidgets('are unfolded when the event has no picks', (tester) async {
      await show(tester, picks, event: {...loose, 'picks': <Object?>[]});
      expect(control(l10n.pickAssociate), findsNWidgets(2));
      // One joins: the tray stays as it was.
      await update(tester, loose);
      expect(control(l10n.pickAssociate), findsNWidgets(2));
    });
  });

  group('the arrivals', () {
    Widget table(EventView event) =>
        ArrivalsTable(event: event, maxHeight: 400);

    testWidgets('are listed the nearest first and show their pick', (
      tester,
    ) async {
      await show(
        tester,
        table,
        event: {
          'origin': origin({
            'arrivals': [
              arrival('TW.SSLB..BHZ', distance: 40, used: false),
              arrival('TW.NACB..BHZ', distance: 8),
            ],
          }),
        },
      );
      expect(
        tester.getTopLeft(find.textContaining('NACB')).dy,
        lessThan(tester.getTopLeft(find.textContaining('SSLB')).dy),
      );
      await tester.tap(find.textContaining('SSLB'));
      expect(state().selectedPick, 'p2');
    });

    testWidgets('say to locate first', (tester) async {
      await show(tester, table, event: {'origin': null});
      expect(find.text(l10n.eventLocateFirst), findsOneWidget);
    });
  });

  group('the location at a glance', () {
    Widget card(EventView event) => OriginCard(event: event);

    testWidgets('is copied as one line', (tester) async {
      String? copied;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (call) async {
          if (call.method == 'Clipboard.setData') {
            copied = (call.arguments as Map)['text'] as String;
          }
          return null;
        },
      );
      await show(
        tester,
        card,
        event: {
          'magnitudes': [magnitude('ML', value: 4.23)],
        },
      );
      await tester.tap(control(l10n.inspectorCopySummary));
      await tester.pump();
      expect(control(l10n.inspectorCopied), findsOneWidget);
      expect(
        copied,
        '1970-01-01 08:00:25.500 UTC+8 · 23.9000°N 121.6000°E · '
        'depth 15.0 km · ML 4.2 · RMS 0.120 s · 2P/1S (2 sta) · B (BC)',
      );
      await tester.pump(const Duration(seconds: 2));
      expect(control(l10n.inspectorCopySummary), findsOneWidget);
    });

    testWidgets('goes to the map and to the report image', (tester) async {
      await show(tester, card);
      expect(find.text(l10n.eventpanelNoMagnitudeYet), findsOneWidget);
      await tester.tap(control(l10n.inspectorShowOnMap));
      expect(state().mapFocus, isNotNull);
      await tester.tap(find.text(l10n.shareButtonShort));
      expect(state().modal, const WorkspaceModal.shareReport());
    });

    testWidgets('warns of an unreliable one, by why', (tester) async {
      await show(
        tester,
        card,
        event: {
          'origin': origin({'unreliable': true, 'rms': 4.2}),
        },
      );
      expect(find.text(l10n.inspectorUnreliableRms), findsOneWidget);
      await update(tester, {
        'origin': origin({'unreliable': true}),
      });
      expect(find.text(l10n.inspectorUnreliableErrors), findsOneWidget);
    });
  });
}
