/// The system's notifications, on Android and iOS.
library;

import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:quakeneko_pocket/core/settings/setting_keys.dart';
import 'package:quakeneko_pocket/core/settings/settings_store.dart';
import 'package:quakeneko_pocket/features/events/domain/event_notifier.dart';

/// Shows an [EventMessage] through the platform's notification centre.
///
/// It shows over the app too: the setting is about being told, wherever the
/// user is looking.
final class LocalEventNotifier implements EventNotifier {
  /// Remembers in [_settings] which notifications were tapped.
  LocalEventNotifier(this._settings);

  final SettingsStore _settings;
  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();
  Future<void>? _ready;
  void Function(String id)? _onTap;

  /// Never change it: the user's own choices for the notifications (sound,
  /// importance) are kept under it.
  static const String _channel = 'auto_events';

  /// What stands before the event's id in a notification's payload. The number
  /// is the format's: a notification can outlive an update of the app, and one
  /// that carries anything else is left alone.
  static const String _payload = 'auto_event/1/';

  /// Taps remembered. More than one, because the intent Android gives again is
  /// the task's first and not the last one tapped.
  static const int _tapsKept = 50;

  /// Without the plugin's own question: it would ask at the first alert.
  static const InitializationSettings _initial = InitializationSettings(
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
    // Another notification, so another tap.
    _keepTaps([..._taps.where((id) => id != message.id)]);
    await _plugin.show(
      id: _idOf(message.id),
      title: message.title,
      body: message.body,
      payload: '$_payload${message.id}',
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

  @override
  Future<void> listen(void Function(String id) onTap) async {
    _onTap = onTap;
    // In this order: iOS keeps a tap for the question below until the plugin
    // is started, and sends it from then on.
    await _start();
    final launch = await _plugin.getNotificationAppLaunchDetails();
    if (launch == null || !launch.didNotificationLaunchApp) return;
    if (launch.notificationResponse case final response?) _onResponse(response);
  }

  /// A tap takes the notification away, so a second response for one event is
  /// the first one told again, until [show] posts another.
  void _onResponse(NotificationResponse response) {
    final payload = response.payload;
    if (payload == null || !payload.startsWith(_payload)) return;
    final id = payload.substring(_payload.length);
    final taps = _taps;
    if (id.isEmpty || taps.contains(id)) return;
    _keepTaps([id, ...taps]);
    _onTap?.call(id);
  }

  List<String> get _taps {
    final stored = _settings.getString(SettingKeys.tappedNotifications);
    if (stored == null) return const [];
    try {
      return [
        for (final id in jsonDecode(stored) as List<Object?>)
          if (id is String) id,
      ];
    } on Object {
      return const [];
    }
  }

  void _keepTaps(List<String> ids) => unawaited(
    ids.isEmpty
        ? _settings.remove(SettingKeys.tappedNotifications)
        : _settings.setString(
            SettingKeys.tappedNotifications,
            jsonEncode(ids.take(_tapsKept).toList()),
          ),
  );

  /// Once, and again after a failure.
  Future<void> _start() async {
    try {
      await (_ready ??= _plugin.initialize(
        settings: _initial,
        onDidReceiveNotificationResponse: _onResponse,
      ));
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
