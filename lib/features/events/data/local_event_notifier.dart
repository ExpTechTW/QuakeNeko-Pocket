/// The system's notifications, on Android and iOS.
library;

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:quakeneko_pocket/features/events/domain/event_notifier.dart';

/// Shows an [EventMessage] through the platform's notification centre.
///
/// It shows over the app too: the setting is about being told, wherever the
/// user is looking.
final class LocalEventNotifier implements EventNotifier {
  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  Future<void>? _ready;

  /// Never change it: the user's own choices for the notifications (sound,
  /// importance) are kept under it.
  static const String _channel = 'auto_events';

  /// Without the plugin's own question: it would ask at the first alert.
  static const InitializationSettings _settings = InitializationSettings(
    // `android/app/src/main/res/drawable`; `raw/keep.xml` keeps it in a release.
    android: AndroidInitializationSettings('ic_notification'),
    iOS: DarwinInitializationSettings(
      requestAlertPermission: false,
      requestSoundPermission: false,
      requestBadgePermission: false,
    ),
  );

  AndroidFlutterLocalNotificationsPlugin? get _android =>
      _plugin.resolvePlatformSpecificImplementation();

  IOSFlutterLocalNotificationsPlugin? get _ios =>
      _plugin.resolvePlatformSpecificImplementation();

  @override
  Future<bool> granted() async {
    await _start();
    if (defaultTargetPlatform == TargetPlatform.iOS) {
      return (await _ios?.checkPermissions())?.isEnabled ?? false;
    }
    return await _android?.areNotificationsEnabled() ?? false;
  }

  @override
  Future<bool> request() async {
    await _start();
    final answer = defaultTargetPlatform == TargetPlatform.iOS
        ? await _ios?.requestPermissions(alert: true, sound: true)
        : await _android?.requestNotificationsPermission();
    return answer ?? false;
  }

  @override
  Future<void> show(
    EventMessage message, {
    required String channel,
    required bool sound,
  }) async {
    await _start();
    await _plugin.show(
      id: _idOf(message.id),
      title: message.title,
      body: message.body,
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          _channel,
          channel,
          importance: Importance.high,
          priority: Priority.high,
          // Not a second channel: the user would have to set up both.
          silent: !sound,
        ),
        iOS: DarwinNotificationDetails(presentSound: sound),
      ),
    );
  }

  /// Once, and again after a failure.
  Future<void> _start() async {
    try {
      await (_ready ??= _plugin.initialize(settings: _settings));
    } on Object {
      _ready = null;
      rethrow;
    }
  }

  /// The number the system knows event [id] by. Android takes 31 bits, and it
  /// has to be the same after a restart, which `hashCode` does not promise.
  static int _idOf(String id) {
    var hash = 0x811c9dc5;
    for (final unit in id.codeUnits) {
      hash = ((hash ^ unit) * 0x01000193) & 0xffffffff;
    }
    return hash & 0x7fffffff;
  }
}
