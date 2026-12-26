import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/window/desk_host.dart';
import 'package:quakeneko_pocket/core/workspace/review.dart';
import 'package:quakeneko_pocket/features/review/presentation/review_handoff.dart';
import 'package:quakeneko_pocket/features/review/presentation/review_handoff_prompts.dart';

import '../../../core/engine/fake_engine_hub.dart';
import '../../../support/window_harness.dart';
import '../review_harness.dart';

void main() {
  late FakeEngineHub hub;
  late DeskHost host;
  late ReviewHandoff handoff;

  Widget page() => ReviewHandoffPrompts(
    handoff: handoff,
    host: host,
    child: const Text('page'),
  );

  // In the test's own zone: a future made before it is not run by a pump.
  void start() {
    hub = FakeEngineHub();
    host = DeskHost(hub);
    handoff = ReviewHandoff(host, show: () {}, hide: () {});
    addTearDown(host.dispose);
    addTearDown(handoff.dispose);
  }

  testOnScreens('asks before the desk is closed', (
    tester,
    size,
    language,
  ) async {
    start();
    final l10n = await pumpInWindow(
      tester,
      FakeWindow(),
      page(),
      size: size,
      language: language,
    );
    final opened = Completer<Object?>();
    hub.live.answers['open_manual_window'] = (_) => opened.future;
    handoff.review(_ref);
    await pumpWork(tester);
    expect(find.text(l10n.reviewDeskOpening), findsOneWidget);
    opened.complete('manual-1');
    await pumpWork(tester);
    expect(find.text(l10n.reviewDeskOpening), findsNothing);
    hub.desk!.addNotice(deskNotice([deskEvent(1, dirty: true)]));
    await pumpWork(tester);

    handoff.close();
    await pumpWork(tester);
    expect(find.text(l10n.confirmUnsavedOne(events: '#1')), findsOneWidget);
    expect(find.text(l10n.reviewDeskUnsavedClose), findsOneWidget);
    await tester.tap(find.text(l10n.confirmSaveContinue));
    await pumpWork(tester);
    expect(handoff.value.step, HandoffStep.saving);
    hub.desk!.addNotice(
      deskNotice(
        [deskEvent(1, dirty: true)],
        more: {
          'message': {'key': 'event.busy'},
        },
      ),
    );
    await pumpWork(tester);
    expect(find.text(l10n.eventBusy), findsOneWidget);
    hub.desk!.addNotice(deskNotice([deskEvent(1)]));
    await pumpWork(tester);
    expect(find.text(l10n.confirmTitle), findsNothing);
    expect(host.desk, isNull);
  });

  testOnScreens('says that the engine refused, and tries again', (
    tester,
    size,
    language,
  ) async {
    start();
    hub.live.answers['open_manual_window'] = const EngineCommandException(
      'no more engines',
    );
    final l10n = await pumpInWindow(
      tester,
      FakeWindow(),
      page(),
      size: size,
      language: language,
    );
    handoff.openRange(0, 60);
    await pumpWork(tester);
    expect(handoff.value.step, HandoffStep.idle);
    await host.close();
    handoff.review(_ref);
    await pumpWork(tester);
    expect(find.textContaining('no more engines'), findsOneWidget);
    hub.live.answers['open_manual_window'] = 'manual-1';
    await tester.tap(find.text(l10n.catalogRetry));
    await pumpWork(tester);
    expect(find.text(l10n.reviewDeskFailedTitle), findsNothing);
    expect(host.desk, isNotNull);
  });

  testWidgets('only the page in front asks', (tester) async {
    start();
    await pumpInWindow(tester, FakeWindow(), page());
    Navigator.of(tester.element(find.text('page')))
        .push(PageRouteBuilder<void>(pageBuilder: (_, _, _) => page()));
    await tester.pumpAndSettle();
    handoff.openDesk();
    await pumpWork(tester);
    hub.desk!.addNotice(deskNotice([deskEvent(1, dirty: true)]));
    await pumpWork(tester);
    handoff.close();
    await pumpWork(tester);
    expect(find.textContaining('#1', skipOffstage: false), findsOneWidget);
    // The system's back gesture drops the question, not the page.
    await tester.binding.handlePopRoute();
    await pumpWork(tester);
    expect(handoff.value.step, HandoffStep.idle);
    expect(host.desk, isNotNull);
  });
}

const ReviewRef _ref = ReviewRef(
  kind: ReviewKind.auto,
  id: 'qn-a',
  time: 1000,
  stations: [],
);
