import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/settings/setting_keys.dart';
import 'package:quakeneko_pocket/core/settings/settings_store.dart';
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
  late SettingsStore settings;

  void on(TargetPlatform platform) {
    debugDefaultTargetPlatformOverride = platform;
    // The app's own start registers these; a test has none.
    platform == TargetPlatform.iOS
        ? IOSFlutterLocalNotificationsPlugin.registerWith()
        : AndroidFlutterLocalNotificationsPlugin.registerWith();
  }

  Map<Object?, Object?> argsOf(String method) =>
      calls.singleWhere((call) => call.method == method).arguments as Map;

  /// The plugin's word for a tap, as Android and iOS send it.
  Map<String, Object?> response(String? payload) => {
    'notificationId': 7,
    'actionId': null,
    'input': null,
    'payload': payload,
    'notificationResponseType': 0,
  };

  Future<void> tap(String? payload) => messenger.handlePlatformMessage(
    channel.name,
    channel.codec.encodeMethodCall(
      MethodCall('didReceiveNotificationResponse', response(payload)),
    ),
    null,
  );

  void startedBy(String? payload) =>
      answers['getNotificationAppLaunchDetails'] = {
        'notificationLaunchedApp': payload != null,
        if (payload != null) 'notificationResponse': response(payload),
      };

  /// What an app hears that starts now.
  Future<List<String>> listening() async {
    final heard = <String>[];
    await LocalEventNotifier(settings).listen(heard.add);
    return heard;
  }

  setUp(() {
    settings = SettingsStore.inMemory();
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
    final notifier = LocalEventNotifier(settings);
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
    final notifier = LocalEventNotifier(settings);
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
    final notifier = LocalEventNotifier(settings);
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
      final notifier = LocalEventNotifier(settings);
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
    final notifier = LocalEventNotifier(settings);
    await expectLater(notifier.granted(), throwsA(isA<PlatformException>()));
    answers['initialize'] = true;
    expect(await notifier.granted(), isTrue);
  });

  for (final platform in [TargetPlatform.android, TargetPlatform.iOS]) {
    group('a tap on ${platform.name}', () {
      late String payload;

      setUp(() async {
        on(platform);
        startedBy(null);
        await LocalEventNotifier(settings)
            .show(_message, channel: 'Auto monitor', sound: true);
        payload = argsOf('show')['payload']! as String;
        calls.clear();
      });

      test('names the event, once for each notification', () async {
        final heard = <String>[];
        final notifier = LocalEventNotifier(settings);
        await notifier.listen(heard.add);
        expect(heard, isEmpty);
        await tap(payload);
        expect(heard, [_message.id]);
        await tap(payload);
        expect(heard, hasLength(1));
        // The event was posted again: that is another notification.
        await notifier.show(_message, channel: '', sound: true);
        await tap(payload);
        expect(heard, [_message.id, _message.id]);
      });

      test(
        'that started the app is told once, not at the next start',
        () async {
          startedBy(payload);
          expect(await listening(), [_message.id]);
          // A hot restart, or Android making the activity again.
          expect(await listening(), isEmpty);
        },
      );

      test('that both came late and started the app is told once', () async {
        startedBy(payload);
        final heard = <String>[];
        final listens = LocalEventNotifier(settings).listen(heard.add);
        await tap(payload);
        await listens;
        expect(heard, [_message.id]);
      });

      test('that started the app stays old after others', () async {
        startedBy(payload);
        final heard = <String>[];
        final notifier = LocalEventNotifier(settings);
        await notifier.listen(heard.add);
        await notifier.show(
          (id: 'later', title: '', body: ''),
          channel: '',
          sound: true,
        );
        await tap(payload.replaceAll(_message.id, 'later'));
        expect(heard, [_message.id, 'later']);
        expect(await listening(), isEmpty);
      });

      test('on a notification of another version is left alone', () async {
        final heard = <String>[];
        await LocalEventNotifier(settings).listen(heard.add);
        for (final old in [null, '', _message.id, 'auto_event/1/', 'x/2/a']) {
          await tap(old);
          startedBy(old);
          expect(await listening(), isEmpty, reason: '$old');
        }
        expect(heard, isEmpty);
      });
    });
  }

  test('what cannot be read of the taps counts as none', () async {
    on(TargetPlatform.android);
    for (final stored in ['', '{"a":1}', '7']) {
      settings = SettingsStore.inMemory();
      await settings.setString(SettingKeys.tappedNotifications, stored);
      startedBy('auto_event/1/qn1');
      expect(await listening(), ['qn1'], reason: stored);
    }
  });
}
