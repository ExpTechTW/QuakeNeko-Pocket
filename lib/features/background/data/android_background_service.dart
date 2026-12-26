/// The foreground service of `MonitorService.kt`, over its channel.
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/features/background/domain/background_service.dart';

/// Android's [BackgroundService]; on any other system it is not supported and
/// does nothing.
final class AndroidBackgroundService implements BackgroundService {
  /// Takes the channel over. A hot restart does not end the service, so its
  /// events may be those of one that a former isolate started.
  AndroidBackgroundService() {
    if (supported) _channel.setMethodCallHandler(_onCall);
  }

  static const MethodChannel _channel = MethodChannel('qnp/background');

  void Function(BackgroundEvent event)? _onEvent;

  @override
  bool get supported => defaultTargetPlatform == TargetPlatform.android;

  @override
  set onEvent(void Function(BackgroundEvent event)? listener) =>
      _onEvent = listener;

  @override
  Future<BackgroundObstacle?> obstacle() async =>
      _obstacle(await _call('obstacle'));

  @override
  Future<void> openSettings() => _call('settings');

  @override
  Future<void> show(BackgroundNotice notice) => _call('show', {
    'title': notice.title,
    'body': notice.body,
    'stop': notice.stop,
    'channel': notice.channel,
  });

  @override
  Future<void> stop() => _call('stop');

  /// A call that fails has started nothing, and that is what is reported.
  Future<String?> _call(String method, [Map<String, String>? args]) async {
    if (!supported) return null;
    try {
      return await _channel.invokeMethod<String>(method, args);
    } on Exception catch (error, stackTrace) {
      Log.handle(error, stackTrace, 'background service: $method');
      if (method == 'show') {
        _onEvent?.call(const BackgroundEnded(BackgroundObstacle.refused));
      }
      return null;
    }
  }

  Future<void> _onCall(MethodCall call) async {
    final event = switch (call.method) {
      'running' => const BackgroundRunning(),
      'ended' => BackgroundEnded(_obstacle(call.arguments)),
      'stop' => const BackgroundStopPressed(),
      _ => null,
    };
    if (event != null) _onEvent?.call(event);
  }

  static BackgroundObstacle? _obstacle(Object? name) => name is String
      ? BackgroundObstacle.values.asNameMap()[name] ??
            BackgroundObstacle.refused
      : null;
}
