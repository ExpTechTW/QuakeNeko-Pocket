import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/features/background/data/android_background_service.dart';
import 'package:quakeneko_pocket/features/background/domain/background_service.dart';

const BackgroundNotice _notice = (
  title: 'Running',
  body: '12 of 18',
  stop: 'Stop',
  channel: 'Background',
);

void main() {
  final messenger =
      TestWidgetsFlutterBinding.ensureInitialized().defaultBinaryMessenger;
  const channel = MethodChannel('qnp/background');
  final calls = <MethodCall>[];
  Object? answer;

  setUp(() {
    calls.clear();
    answer = null;
    debugDefaultTargetPlatformOverride = TargetPlatform.android;
    messenger.setMockMethodCallHandler(channel, (call) async {
      calls.add(call);
      if (answer case final Exception failure) throw failure;
      return answer;
    });
  });

  tearDown(() {
    messenger.setMockMethodCallHandler(channel, null);
    debugDefaultTargetPlatformOverride = null;
  });

  /// What the Kotlin side says.
  Future<void> say(String event, [Object? detail]) =>
      messenger.handlePlatformMessage(
        channel.name,
        channel.codec.encodeMethodCall(MethodCall(event, detail)),
        null,
      );

  test('the calls carry the names MonitorService.kt reads', () async {
    final service = AndroidBackgroundService();
    expect(service.supported, isTrue);
    await service.show(_notice);
    await service.stop();
    await service.openSettings();
    expect(
      [for (final call in calls) call.method],
      ['show', 'stop', 'settings'],
    );
    expect(calls.first.arguments, {
      'title': 'Running',
      'body': '12 of 18',
      'stop': 'Stop',
      'channel': 'Background',
    });

    expect(await service.obstacle(), isNull);
    answer = 'blocked';
    expect(await service.obstacle(), BackgroundObstacle.blocked);
    answer = 'restricted';
    expect(await service.obstacle(), BackgroundObstacle.restricted);
    answer = 'something new';
    expect(await service.obstacle(), BackgroundObstacle.refused);
  });

  test('its events are read, and an unknown one is nothing', () async {
    final events = <BackgroundEvent>[];
    AndroidBackgroundService().onEvent = events.add;
    await say('running');
    await say('stop');
    await say('ended');
    await say('ended', 'blocked');
    await say('something new');
    expect(events, [
      isA<BackgroundRunning>(),
      isA<BackgroundStopPressed>(),
      isA<BackgroundEnded>().having((e) => e.obstacle, 'obstacle', isNull),
      isA<BackgroundEnded>().having(
        (e) => e.obstacle,
        'obstacle',
        BackgroundObstacle.blocked,
      ),
    ]);
  });

  test('a start that fails on the way counts as refused', () async {
    final events = <BackgroundEvent>[];
    final service = AndroidBackgroundService()..onEvent = events.add;
    answer = PlatformException(code: 'error');
    await service.show(_notice);
    expect(
      events.single,
      isA<BackgroundEnded>().having(
        (e) => e.obstacle,
        'obstacle',
        BackgroundObstacle.refused,
      ),
    );
    await service.stop();
    expect(await service.obstacle(), isNull);
    expect(events, hasLength(1));
  });

  test('iOS has none, and nothing is sent', () async {
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    final service = AndroidBackgroundService();
    expect(service.supported, isFalse);
    await service.show(_notice);
    await service.stop();
    expect(await service.obstacle(), isNull);
    expect(calls, isEmpty);
  });
}
