import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/engine_notice.dart';
import 'package:quakeneko_pocket/core/engine/model/catalog.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/review.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/review/presentation/desk_top_bar.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

import '../../../support/window_harness.dart';
import '../review_harness.dart';

void main() {
  // 2026-12-16 03:42:50 in Taipei.
  final t0 =
      DateTime.utc(2026, 12, 15, 19, 42, 50).millisecondsSinceEpoch / 1e3;
  final t1 = t0 + 180;

  EngineNotice history(String state, {int? done}) => EngineNotice(
    type: 'history',
    data: {
      'history': {
        'state': state,
        't0': t0,
        't1': t1,
        'channels': <Object?>[],
        if (done != null)
          'progress': {'stage': 'waveforms', 'done': done, 'total': 8},
      },
    },
  );

  testOnScreens('says what the desk is and what it loaded', (
    tester,
    size,
    language,
  ) async {
    final window = FakeWindow(mode: WindowMode.desk);
    var closed = 0;
    final l10n = await pumpInWindow(
      tester,
      window,
      SizedBox(height: 44, child: ReviewTopBar(onClose: () => closed += 1)),
      size: size,
      language: language,
    );
    expect(find.textContaining('${l10n.reviewShellRole} #1'), findsOneWidget);
    window.scope.desk!.setScope(
      DeskEventScope(
        kind: ReviewKind.auto,
        id: 'qn-a',
        t0: t0,
        t1: t1,
        stations: 8,
      ),
    );
    await say(tester, window, history('loading', done: 3));
    await say(
      tester,
      window,
      deskNotice([
        deskEvent(
          1,
          dirty: true,
          more: {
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
      ]),
    );
    expect(find.textContaining('Mw ≥6.6'), findsOneWidget);
    expect(find.textContaining(l10n.eventpanelUnsaved), findsOneWidget);
    expect(
      tester.widget<QnProgressBar>(find.byType(QnProgressBar)).fraction,
      3 / 8,
    );
    window.scope.workspace.setLeft(tab: LeftTab.map, collapsed: true);
    await tester.pump();
    final chip = find.byType(ScopeChip).hitTestable();
    if (chip.evaluate().isNotEmpty) {
      await tester.tap(chip);
    } else {
      // A narrow bar has the field in its menu.
      await tester.tap(find.byIcon(Icons.more_horiz).hitTestable());
      await pumpWork(tester);
      await tester.tap(find.text(l10n.reviewShellDataTab));
    }
    expect(window.scope.workspace.state.left.tab, LeftTab.data);
    expect(window.scope.workspace.state.left.collapsed, isFalse);
  });

  testWidgets('undoes, redoes, saves and closes', (tester) async {
    final window = FakeWindow(mode: WindowMode.desk);
    var closed = 0;
    final l10n = await pumpInWindow(
      tester,
      window,
      SizedBox(height: 44, child: ReviewTopBar(onClose: () => closed += 1)),
    );
    await tester.tap(find.byIcon(Icons.undo));
    await tester.tap(find.byIcon(Icons.redo));
    await tester.tap(find.text(l10n.eventpanelSave));
    await tester.tap(find.byIcon(Icons.close));
    expect(eventCommands(window), [
      {'type': 'undo'},
      {'type': 'redo'},
      {'type': 'save_event'},
    ]);
    expect(closed, 1);

    // The engine refuses all three while a job runs.
    await say(
      tester,
      window,
      deskNotice([deskEvent(1)], more: {'pending': 'locate'}),
    );
    await tester.tap(find.text(l10n.eventpanelSave));
    await tester.pump(const Duration(seconds: 1));
    expect(eventCommands(window), hasLength(3));
    expect(find.text(l10n.eventBusy), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('undoes from a menu too', (tester) async {
    final window = FakeWindow(mode: WindowMode.desk);
    final l10n = await pumpInWindow(
      tester,
      window,
      const QnMenuButton(label: '…', entries: ReviewActions.entries),
    );
    Future<void> undo() async {
      await tester.tap(find.text('…'));
      await tester.pumpAndSettle();
      await tester.tap(find.text(l10n.keysUndo), warnIfMissed: false);
      await tester.pumpAndSettle();
    }

    await undo();
    expect(eventCommands(window), [
      {'type': 'undo'},
    ]);
    await say(
      tester,
      window,
      deskNotice([deskEvent(1)], more: {'pending': 'locate'}),
    );
    await undo();
    expect(eventCommands(window), hasLength(1));
  });

  testWidgets("shows the catalogue's magnitude until there is one", (
    tester,
  ) async {
    final window = FakeWindow(mode: WindowMode.desk);
    await pumpInWindow(tester, window, const ReviewRoleChip());
    window.scope.desk!
      ..handOver(
        const ReviewRef(
          kind: ReviewKind.catalog,
          id: 'us7000abcd',
          time: 1000,
          stations: [],
        ),
      )
      ..resolveReference(
        const CatalogItem(
          id: 'us7000abcd',
          time: 1000,
          lat: 23,
          lon: 121,
          depthKm: 10,
          magnitude: 5.62,
          magType: 'mww',
          place: 'Hualien',
        ),
      );
    await tester.pump();
    expect(find.textContaining('mww 5.6'), findsOneWidget);
    await say(
      tester,
      window,
      deskNotice([
        deskEvent(
          1,
          more: {
            'magnitude': {'value': 3.4, 'type': 'ML'},
          },
        ),
      ]),
    );
    expect(find.textContaining('ML 3.4'), findsOneWidget);
    expect(find.textContaining('mww'), findsNothing);
  });

  testOnScreens('the monitor wall says that it is live', (
    tester,
    size,
    language,
  ) async {
    final l10n = await pumpInWindow(
      tester,
      FakeWindow(),
      const LiveRoleChip(),
      size: size,
      language: language,
    );
    expect(find.text(l10n.wavesLive), findsOneWidget);
  });
}
