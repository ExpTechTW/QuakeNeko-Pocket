import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/events/presentation/events_column.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/shell/workspace_shell.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

import '../../../core/engine/notices.dart';
import '../../../support/window_harness.dart';
import '../support.dart';

final class _Column {
  _Column(this.window);

  final FakeWindow window;
  final EventsColumnController controller = EventsColumnController();
  final List<EventView> reviewed = [];

  /// Commands sent to the engine's event workspace, by their tag.
  List<Object?> get commands => [
    for (final (name, args) in window.engine.calls)
      if (name == 'event_command') (args['cmd']! as Map)['type'],
  ];

  WorkspaceState get page => window.scope.workspace.state;
}

void main() {
  /// The column as the monitor wall has it, open over the waves.
  Future<(_Column, AppLocalizations)> open(
    WidgetTester tester, {
    Size size = const Size(844, 390),
    AppLanguage language = AppLanguage.en,
    bool lists = true,
    Map<String, Object?>? event,
  }) async {
    final column = _Column(FakeWindow());
    addTearDown(column.controller.dispose);
    final workspace = column.window.scope.workspace
      ..onePanel = true
      ..setEventPanel(collapsed: false);
    final l10n = await pumpInWindow(
      tester,
      column.window,
      size: size,
      language: language,
      Builder(
        builder: (context) => WorkspaceShell(
          workspace: workspace,
          center: const SizedBox.expand(),
          rightBar: (_) => EventsColumnBar(controller: column.controller),
          right: eventsShellTab(
            l10n: AppLocalizations.of(context),
            controller: column.controller,
            onReview: column.reviewed.add,
            detailsBuilder: (_) =>
                const SizedBox(height: 600, child: Text('the cards')),
          ),
        ),
      ),
    );
    if (lists) listNotices().forEach(column.window.engine.addNotice);
    if (event != null) column.window.engine.addNotice(eventNotice(event));
    await tester.pump();
    await tester.pump();
    return (column, l10n);
  }

  Finder choice(AppLocalizations l10n, String name) => find.descendant(
    of: find.byType(EventsColumnBar),
    matching: find.text(name),
  );

  group('the filter', () {
    testWidgets('counts each group and marks the failed one', (tester) async {
      final (column, l10n) = await open(tester);
      expect(find.bySemanticsLabel('${l10n.eventsAuto} 2'), findsOneWidget);
      expect(find.bySemanticsLabel('${l10n.eventsCatalog} 2'), findsOneWidget);
      expect(
        find.bySemanticsLabel('${l10n.liveEventsGroupSaved} 1'),
        findsOneWidget,
      );
      column.window.engine.addNotice(
        notice('catalog', {
          'catalog': {
            'state': 'failed',
            'items': <Object?>[],
            'fetched_at': null,
            'message': {
              'key': 'catalog.fetch_failed',
              'args': {'text': 'HTTP 502'},
            },
          },
        }),
      );
      await tester.pump();
      await tester.pump();
      final failure = l10n.catalogFetchFailed(text: 'HTTP 502');
      expect(
        find.bySemanticsLabel('${l10n.eventsCatalog} 0, $failure'),
        findsOneWidget,
      );
      // It shows without the group being opened, with a way to retry.
      expect(
        find.text(
          l10n.liveEventsGroupError(group: l10n.eventsCatalog, text: failure),
        ),
        findsOneWidget,
      );
      await tester.tap(find.text(l10n.catalogRetry));
      expect(column.commands, contains('refresh_catalog'));
    });

    testWidgets('carries the unread events while their list is hidden', (
      tester,
    ) async {
      final (column, l10n) = await open(tester);
      // The list is on show, so both were seen.
      expect(column.page.autoSeen, {'qn1': 1, 'qn2': 3});
      await tester.tap(choice(l10n, l10n.eventsCatalog));
      await tester.pump();
      column.window.engine.addNotice(
        notice('auto_events', {
          'items': [
            autoJson('qn3'),
            autoJson('qn2', {'revision': 4}),
            autoJson('qn1', {'status': 'final'}),
          ],
        }),
      );
      await tester.pump();
      await tester.pump();
      expect(
        find.bySemanticsLabel('${l10n.eventsAuto} 3, ${l10n.a11yUnread(n: 2)}'),
        findsOneWidget,
      );
      await tester.tap(choice(l10n, l10n.eventsAuto));
      await tester.pump();
      await tester.pump();
      // Seen now, but still marked against what was seen before.
      expect(column.page.autoSeen['qn2'], 4);
      expect(find.bySemanticsLabel(RegExp(l10n.monitorUnread)), findsWidgets);
      expect(find.byType(QnDot), findsNWidgets(2));
    });

    testWidgets('asks once for a saved list that did not come', (tester) async {
      final (column, _) = await open(tester, lists: false);
      expect(
        column.commands.where((type) => type == 'list_saved_events'),
        hasLength(1),
      );
    });
  });

  group('the automatic list', () {
    testWidgets('opens an event and points the map at it', (tester) async {
      final (column, l10n) = await open(tester);
      expect(find.text('Mw ≥6.3'), findsOneWidget);
      expect(find.text('ML 3.4'), findsOneWidget);
      expect(find.text(l10n.monitorStateRunning), findsOneWidget);
      expect(find.text(l10n.monitorStatusOpen(revision: 3)), findsOneWidget);
      await tester.tap(find.text('ML 3.4'));
      expect(column.window.engine.lastArgs('event_command'), {
        'cmd': EventCommand.openAutoEvent('qn1').toJson(),
      });
      expect(
        column.page.mapFocus,
        isA<MapFocusPoint>()
            .having((at) => at.lat, 'lat', 23.85)
            .having((at) => at.lon, 'lon', 121.6),
      );
      // The left panel keeps its tab and its fold.
      expect(column.page.left.collapsed, isTrue);
    });

    testWidgets('marks the event a saved one was reviewed from', (
      tester,
    ) async {
      final (_, l10n) = await open(tester);
      expect(
        find.bySemanticsLabel(
          RegExp(RegExp.escape(l10n.liveEventsReviewedTip)),
        ),
        findsOneWidget,
      );
    });

    testWidgets('shares and deletes from a menu', (tester) async {
      final (column, l10n) = await open(tester, event: {'auto_id': 'qn2'});
      await tester.longPress(find.text('ML 3.4'));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.monitorDelete));
      await tester.pumpAndSettle();
      expect(column.page.modal, const WorkspaceModal.deleteAuto('qn1'));
      column.window.scope.workspace.closeModal();
      await tester.pump();

      // An event that is not open is opened, and the report waits for it.
      await tester.tap(find.byIcon(Icons.more_vert).last);
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.shareButton));
      await tester.pumpAndSettle();
      expect(column.commands.last, 'open_auto_event');
      expect(
        column.page.modal,
        const WorkspaceModal.shareReport(waitAutoId: 'qn1'),
      );
    });

    testWidgets('the second button of a mouse opens the menu, and only that', (
      tester,
    ) async {
      final (column, l10n) = await open(tester);
      final before = column.commands.length;
      await tester.tap(
        find.text('ML 3.4'),
        kind: PointerDeviceKind.mouse,
        buttons: kSecondaryButton,
      );
      await tester.pumpAndSettle();
      expect(find.text(l10n.monitorDelete), findsOneWidget);
      expect(column.commands, hasLength(before));
    });

    testWidgets('Enter on the open event reviews it', (tester) async {
      final (column, _) = await open(tester, event: {'auto_id': 'qn1'});
      Future<void> enter(String magnitude) async {
        Focus.of(tester.element(find.text(magnitude).first)).requestFocus();
        await tester.pump();
        await tester.sendKeyEvent(LogicalKeyboardKey.enter);
      }

      await enter('ML 3.4');
      expect(column.reviewed.single.autoId, 'qn1');
      expect(column.commands, isNot(contains('open_auto_event')));
      // On any other row it opens it, as a tap does.
      await enter('Mw ≥6.3');
      expect(column.reviewed, hasLength(1));
      expect(column.commands.last, 'open_auto_event');
    });

    testWidgets('offers to start a stopped monitor', (tester) async {
      final (column, l10n) = await open(tester, lists: false);
      column.window.engine.addNotice(
        notice('monitor', {
          'monitor': {...runningMonitor, 'state': 'stopped'},
        }),
      );
      await tester.pump();
      await tester.pump();
      expect(find.textContaining(l10n.monitorNoneHint), findsOneWidget);
      await tester.ensureVisible(find.text(l10n.monitorStart));
      await tester.tap(find.text(l10n.monitorStart));
      expect(column.window.engine.lastArgs('monitor_command'), {
        'cmd': const MonitorCommand.start().toJson(),
      });
      column.window.engine.addNotice(
        notice('monitor', {'monitor': runningMonitor}),
      );
      await tester.pump();
      await tester.pump();
      expect(find.text(l10n.monitorNone), findsOneWidget);
      expect(find.text(l10n.monitorStart), findsNothing);
    });
  });

  testWidgets('a catalogue row opens the earthquake', (tester) async {
    final (column, l10n) = await open(tester);
    await tester.tap(choice(l10n, l10n.eventsCatalog));
    await tester.pump();
    expect(find.text('mb 4.2'), findsOneWidget);
    await tester.tap(find.text('18 km SSE of Hualien City, Taiwan'));
    expect(column.window.engine.lastArgs('event_command'), {
      'cmd': EventCommand.loadCatalogEvent('us1').toJson(),
    });
    expect(column.page.mapFocus, isA<MapFocusPoint>());
  });

  testWidgets('a saved row opens the file', (tester) async {
    final (column, l10n) = await open(tester);
    await tester.tap(choice(l10n, l10n.liveEventsGroupSaved));
    await tester.pump();
    await tester.tap(find.text('20261109T194320Z_ML34.json'));
    expect(column.window.engine.lastArgs('event_command'), {
      'cmd': EventCommand.openEvent('/events/20261109T194320Z_ML34.json')
          .toJson(),
    });
  });

  group('the summary', () {
    testWidgets('says what to do while no event is open', (tester) async {
      final (_, l10n) = await open(tester);
      expect(find.text(l10n.liveEventsNoneSelected), findsOneWidget);
    });

    testWidgets('reviews, unfolds, and leaves the event', (tester) async {
      final (column, l10n) = await open(
        tester,
        event: {
          'auto_id': 'qn1',
          'origin': origin(),
          'message': {'key': 'event.need_picks', 'args': <String, Object?>{}},
        },
      );
      expect(find.textContaining('12.0 km · B · 14/8'), findsOneWidget);
      await tester.tap(find.text(l10n.liveEventsReview));
      expect(column.reviewed.single.autoId, 'qn1');

      expect(find.text('the cards'), findsNothing);
      await tester.tap(find.text(l10n.liveEventsDetails));
      await tester.pump();
      expect(find.text('the cards'), findsOneWidget);
      // A phone has no room for the list beside them.
      expect(find.byType(LiveEventLists), findsNothing);
      await tester.tap(find.text(l10n.liveEventsDetails));
      await tester.pump();
      expect(find.byType(LiveEventLists), findsOneWidget);

      await tester.tap(find.bySemanticsLabel(l10n.eventpanelExitTip));
      expect(column.commands.last, 'clear_workspace');
    });

    testWidgets('withholds what a running job would refuse', (tester) async {
      final (column, l10n) = await open(
        tester,
        event: {'auto_id': 'qn1', 'pending': 'locate'},
      );
      await tester.tap(find.bySemanticsLabel(l10n.eventpanelMenu));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.eventpanelSave));
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.text(l10n.eventBusy), findsWidgets);
      expect(column.commands, isNot(contains('save_event')));
      await tester.pump(const Duration(seconds: 5));
      await tester.tap(find.text(l10n.eventpanelOpenSaved));
      await tester.pumpAndSettle();
      expect(column.controller.group, EventGroup.saved);
    });
  });

  for (final (name, size) in testSizes) {
    for (final language in [AppLanguage.en, AppLanguage.zhTW]) {
      testWidgets('fits $name in ${language.name}', (tester) async {
        final (column, _) = await open(
          tester,
          size: size,
          language: language,
          event: {
            'auto_id': 'qn2',
            'origin': origin(),
            'picks': threePicks,
            'message': {'key': 'event.need_picks', 'args': <String, Object?>{}},
          },
        );
        for (final value in EventGroup.values) {
          column.controller.group = value;
          await tester.pump();
          expect(tester.takeException(), isNull, reason: '$value');
        }
        column.controller.details = true;
        await tester.pump();
        expect(tester.takeException(), isNull);
        column.window.scope.workspace.setEventPanel(collapsed: true);
        await tester.pump();
        expect(tester.takeException(), isNull);
      });
    }
  }
}
