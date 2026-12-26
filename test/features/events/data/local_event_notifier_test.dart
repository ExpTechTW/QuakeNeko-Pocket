import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/features/events/data/local_event_notifier.dart';
import 'package:quakeneko_pocket/features/events/domain/event_notifier.dart';

const EventMessage _message = (
  id: '2026.eq.17',
  title: 'ML 3.4',
  body: 'Hualien · 03:43:20',
);

void main() {
  final messenger =
      TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger;
  const channel = MethodChannel('dexterous.com/flutter/local_notifications');
  final calls = <MethodCall>[];
  final answers = <String, Object?>{};

  void on(TargetPlatform platform) {
    debugDefaultTargetPlatformOverride = platform;
    // The app's own start registers these; a test has none.
    platform == TargetPlatform.iOS
        ? IOSFlutterLocalNotificationsPlugin.registerWith()
        : AndroidFlutterLocalNotificationsPlugin.registerWith();
  }

  Map<Object?, Object?> argsOf(String method) =>
      calls.singleWhere((call) => call.method == method).arguments as Map;

  setUp(() {
    calls.clear();
    answers
      ..clear()
      ..['initialize'] = true;
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call);
      if (answers[call.method] case final Exception failure) throw failure;
      return answers[call.method];
    });
  });

  tearDown(() {
    messenger.setMockMethodCallHandler(channel, null);
    debugDefaultTargetPlatformOverride = null;
  });

  test('Android: shows on one channel, silent when the sound is off', () async {
    on(TargetPlatform.android);
    final notifier = LocalEventNotifier();
    await notifier.show(_message, channel: 'Auto monitor', sound: false);
    expect(argsOf('initialize')['defaultIcon'], 'ic_notification');
    final args = argsOf('show');
    expect(args['title'], 'ML 3.4');
    expect(args['body'], 'Hualien · 03:43:20');
    expect(args['id'], inInclusiveRange(0, 0x7fffffff));
    final details = args['platformSpecifics']! as Map;
    expect(details['channelId'], 'auto_events');
    expect(details['channelName'], 'Auto monitor');
    expect(details['silent'], isTrue);
  });

  test('one event is one notification, another event another', () async {
    on(TargetPlatform.android);
    final notifier = LocalEventNotifier();
    Future<Object?> shown(String id) async {
      calls.clear();
      await notifier.show(
        (id: id, title: '', body: ''),
        channel: '',
        sound: true,
      );
      return argsOf('show')['id'];
    }

    final first = await shown('qn1');
    expect(await shown('qn2'), isNot(first));
    expect(await shown('qn1'), first);
    // Known across restarts, so it is written down here.
    expect(first, 838250629);
  });

  test('Android: looking at the permission asks nobody', () async {
    on(TargetPlatform.android);
    answers['areNotificationsEnabled'] = false;
    answers['requestNotificationsPermission'] = true;
    final notifier = LocalEventNotifier();
    expect(await notifier.granted(), isFalse);
    expect(
      [for (final call in calls) call.method],
      ['initialize', 'areNotificationsEnabled'],
    );
    expect(await notifier.request(), isTrue);
  });

  test(
    'iOS: starting asks nobody, and the sound follows the setting',
    () async {
      on(TargetPlatform.iOS);
      answers['checkPermissions'] = {'isEnabled': true};
      answers['requestPermissions'] = false;
      final notifier = LocalEventNotifier();
      expect(await notifier.granted(), isTrue);
      final start = argsOf('initialize');
      expect(start['requestAlertPermission'], isFalse);
      expect(start['requestSoundPermission'], isFalse);
      expect(start['requestBadgePermission'], isFalse);
      await notifier.show(_message, channel: 'Auto monitor', sound: false);
      final details = argsOf('show')['platformSpecifics']! as Map;
      expect(details['presentSound'], isFalse);
      expect(await notifier.request(), isFalse);
      expect(argsOf('requestPermissions')['alert'], isTrue);
    },
  );

  test('a start that failed is tried again', () async {
    on(TargetPlatform.android);
    answers['initialize'] = PlatformException(code: 'invalid_icon');
    answers['areNotificationsEnabled'] = true;
    final notifier = LocalEventNotifier();
    await expectLater(notifier.granted(), throwsA(isA<PlatformException>()));
    answers['initialize'] = true;
    expect(await notifier.granted(), isTrue);
  });
}
