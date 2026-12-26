import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/display/monitor_format.dart';
import 'package:quakeneko_pocket/features/events/domain/event_notifier.dart';
import 'package:quakeneko_pocket/features/events/presentation/monitor_alerts.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

import '../../../core/engine/notices.dart';
import '../../../support/window_harness.dart';
import '../support.dart';

final class _Alerts {
  _Alerts(this.window, {Map<String, Object?> monitor = const {}}) {
    window.settings.put('general', {'locale': 'zh-TW'});
    window.settings.put('monitor', {
      'notify_magnitude': 3,
      'sound': true,
      'popup': true,
      ...monitor,
    });
    alerts = MonitorAlerts(window.scope, notifier: notifier, onTone: tones.add);
  }

  final FakeWindow window;
  final FakeNotifier notifier = FakeNotifier();
  final List<AlertTone> tones = [];
  late final MonitorAlerts alerts;

  List<String> get waiting => [for (final item in alerts.queue) item.id];
}

void main() {
  // The page is never built here: the alerts belong to the window.
  Future<_Alerts> open(
    WidgetTester tester, {
    Map<String, Object?> monitor = const {},
  }) async {
    final test = _Alerts(FakeWindow(), monitor: monitor);
    test.window.engine
      ..addNotice(notice('monitor', {'monitor': runningMonitor}))
      ..addNotice(autoNotice(const []));
    await tester.pump();
    return test;
  }

  testWidgets('an alert waits, and is posted in the page’s language', (
    tester,
  ) async {
    final test = await open(tester);
    test.window.engine.addNotice(alertNotice('qn1', autoMagnitude(3.4)));
    await tester.pump();
    final l10n = lookupAppLocalizations(AppLanguage.zhTW.locale);
    final item = auto('qn1', autoMagnitude(3.4));
    expect(test.waiting, ['qn1']);
    final (:message, :channel, :sound) = test.notifier.shown.single;
    expect(message.id, 'qn1');
    expect(message.title, alertTitle(l10n, item));
    expect(message.body, contains('03:43:20'));
    expect(channel, l10n.monitorLabel);
    expect(sound, isTrue);
    // The notification made the sound.
    expect(test.tones, isEmpty);
    expect(test.notifier.asked, isFalse);
  });

  testWidgets('without the permission it plays the tone and asks nobody', (
    tester,
  ) async {
    final test = await open(tester);
    test.notifier.allowed = false;
    test.window.engine.addNotice(alertNotice('qn1', autoMagnitude(3.4)));
    await tester.pump();
    expect(test.waiting, ['qn1']);
    expect(test.notifier.shown, isEmpty);
    expect(test.notifier.asked, isFalse);
    expect(test.tones, [AlertTone.alert]);
  });

  testWidgets('a notification that fails leaves the banner and the tone', (
    tester,
  ) async {
    final test = await open(tester);
    test.notifier.failure = Exception('no such channel');
    test.window.engine.addNotice(alertNotice('qn1', autoMagnitude(3.4)));
    await tester.pump();
    expect(test.waiting, ['qn1']);
    expect(test.tones, [AlertTone.alert]);
  });

  testWidgets('the settings decide about the notification and the sound', (
    tester,
  ) async {
    final test = await open(tester, monitor: {'sound': false});
    test.window.engine.addNotice(alertNotice('qn1', autoMagnitude(3.4)));
    await tester.pump();
    expect(test.notifier.shown.single.sound, isFalse);

    test.window.settings.put('monitor', {'popup': false, 'sound': false});
    await tester.pump();
    test.window.engine.addNotice(alertNotice('qn2', autoMagnitude(3.4)));
    await tester.pump();
    expect(test.notifier.shown, hasLength(1));
    expect(test.tones, isEmpty);
    // The banner does not depend on them.
    expect(test.waiting, ['qn2', 'qn1']);
  });

  testWidgets('a new event below the threshold only gets the softer tone', (
    tester,
  ) async {
    final test = await open(tester);
    test.window.engine.addNotice(
      autoNotice([autoJson('weak', autoMagnitude(1.2))]),
    );
    await tester.pump();
    expect(test.tones, [AlertTone.detected]);
    expect(test.notifier.shown, isEmpty);
    expect(test.waiting, isEmpty);
  });

  testWidgets('what the engine kept from before makes no sound', (
    tester,
  ) async {
    final test = _Alerts(FakeWindow());
    // The order a late listener gets the kept notices in.
    test.window.engine
      ..addNotice(notice('monitor', {'monitor': runningMonitor}))
      ..addNotice(autoNotice([autoJson('old', autoMagnitude(1.2))]));
    await tester.pump();
    expect(test.tones, isEmpty);

    test.window.engine.addNotice(
      autoNotice([
        autoJson('new', autoMagnitude(1.2)),
        autoJson('old', autoMagnitude(1.2)),
      ]),
    );
    await tester.pump();
    expect(test.tones, [AlertTone.detected]);
  });

  testWidgets('an alert is dismissed once it was dealt with', (tester) async {
    final test = await open(tester);
    var told = 0;
    test.alerts.addListener(() => told++);
    test.window.engine
      ..addNotice(alertNotice('qn1', autoMagnitude(3.4)))
      ..addNotice(alertNotice('qn2', autoMagnitude(4)));
    await tester.pump();
    test.alerts.dismiss('qn2');
    expect(test.waiting, ['qn1']);
    test.alerts.dismiss('qn2');
    expect(told, 3);
  });

  testWidgets('it ends with the window', (tester) async {
    final test = await open(tester);
    test.window.scope.dispose();
    test.window.engine.addNotice(alertNotice('qn1', autoMagnitude(3.4)));
    await tester.pump();
    expect(test.notifier.shown, isEmpty);
  });
}
