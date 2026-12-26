import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/workspace/review.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/events/presentation/alert_banner.dart';
import 'package:quakeneko_pocket/features/events/presentation/monitor_alerts.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

import '../../../support/window_harness.dart';
import '../support.dart';

void main() {
  late FakeWindow window;
  late MonitorAlerts alerts;
  late List<ReviewRef> reviewed;
  late Future<bool> Function(ReviewRef event) review;

  setUp(() {
    reviewed = [];
    review = (event) async {
      reviewed.add(event);
      return true;
    };
  });

  Future<AppLocalizations> open(
    WidgetTester tester, {
    Size size = const Size(844, 390),
    AppLanguage language = AppLanguage.en,
    Map<String, Object?> event = const {'place': 'Hualien'},
  }) async {
    window = FakeWindow();
    alerts = MonitorAlerts(window.scope, notifier: FakeNotifier());
    final l10n = await pumpInWindow(
      tester,
      window,
      size: size,
      language: language,
      Scaffold(
        body: Column(
          children: [
            AlertBanner(alerts: alerts, onReview: (event) => review(event)),
            const Expanded(child: SizedBox()),
          ],
        ),
      ),
    );
    window.engine.addNotice(
      alertNotice('qn1', {...autoMagnitude(3.4), ...event}),
    );
    // The first brings the notice, the second the banner, and then it fades in.
    await tester.pump();
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 200));
    return l10n;
  }

  testWidgets('shows the newest alert as the engine has it now', (
    tester,
  ) async {
    final l10n = await open(tester);
    expect(find.textContaining('Hualien'), findsOneWidget);
    expect(find.textContaining('+'), findsNothing);
    window.engine
      ..addNotice(alertNotice('qn2', autoMagnitude(4.1)))
      ..addNotice(
        autoNotice([
          autoJson('qn2', {...autoMagnitude(4.3), 'status': 'withdrawn'}),
        ]),
      );
    await tester.pump();
    await tester.pump();
    expect(find.textContaining('ML 4.3'), findsOneWidget);
    expect(find.textContaining(l10n.monitorStatusWithdrawn), findsOneWidget);
    expect(find.text('+1'), findsOneWidget);
    await tester.tap(find.bySemanticsLabel(l10n.monitorToastClose));
    await tester.pump();
    expect(find.textContaining('Hualien'), findsOneWidget);
    await tester.tap(find.bySemanticsLabel(l10n.monitorToastClose));
    await tester.pump();
    expect(find.text(l10n.liveAlertReview), findsNothing);
  });

  testWidgets('a review hands the event over once, and then dismisses it', (
    tester,
  ) async {
    final l10n = await open(tester);
    final done = Completer<bool>();
    review = (event) {
      reviewed.add(event);
      return done.future;
    };
    await tester.tap(find.text(l10n.liveAlertReview));
    await tester.pump();
    await tester.tap(find.text(l10n.liveAlertReview));
    await tester.pump();
    expect(reviewed.single.id, 'qn1');
    expect(reviewed.single.kind, ReviewKind.auto);
    expect(alerts.queue, isNotEmpty);
    done.complete(true);
    await tester.pump();
    expect(alerts.queue, isEmpty);
  });

  testWidgets('a hand-off that fails keeps the alert', (tester) async {
    final l10n = await open(tester);
    review = (_) async => throw Exception('no window left');
    await tester.tap(find.text(l10n.liveAlertReview));
    await tester.pump();
    await tester.pump();
    expect(alerts.queue, hasLength(1));
    // And it can be tried again.
    review = (event) async {
      reviewed.add(event);
      return true;
    };
    await tester.tap(find.text(l10n.liveAlertReview));
    await tester.pump();
    expect(reviewed, hasLength(1));
  });

  testWidgets('Enter reviews from the banner, and presses its buttons', (
    tester,
  ) async {
    await open(tester);
    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    expect(reviewed, hasLength(1));

    window.engine.addNotice(alertNotice('qn2', autoMagnitude(4)));
    await tester.pump();
    await tester.pump();
    // Banner, review, map, close.
    for (var i = 0; i < 4; i++) {
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    }
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);
    await tester.pump();
    expect(reviewed, hasLength(1));
    expect(alerts.queue, isEmpty);
  });

  testWidgets('the map button shows the epicentre', (tester) async {
    final l10n = await open(tester);
    await tester.tap(find.text(l10n.panelMap));
    final page = window.scope.workspace.state;
    expect(page.left.tab, LeftTab.map);
    final focus = page.mapFocus! as MapFocusPoint;
    expect((focus.lat, focus.lon), (23.85, 121.6));
  });

  for (final (name, size) in testSizes) {
    for (final language in [AppLanguage.en, AppLanguage.zhTW]) {
      testWidgets('fits $name in ${language.name}', (tester) async {
        final l10n = await open(
          tester,
          size: size,
          language: language,
          event: {'place': '花蓮縣秀林鄉近海東方 12 公里', 'status': 'withdrawn'},
        );
        window.engine.addNotice(alertNotice('qn2', autoMagnitude(4)));
        await tester.pump();
        await tester.pump();
        expect(tester.takeException(), isNull);
        expect(find.text(l10n.liveAlertReview), findsOneWidget);
      });
    }
  }
}
