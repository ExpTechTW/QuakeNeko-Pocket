import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/engine/session/engine_session.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/inspector/domain/auto_locate.dart';

/// Locates the desk's event [locateSettle] after the last change of its picks,
/// its velocity model or its station terms.
///
/// Never at once, never while a job runs, never before the engine told its
/// settings (the defaults would be used in their place), and never on the
/// monitor wall, whose engine locates its own events.
///
/// It belongs to the desk's scope and not to the inspector: an edit made with
/// the column folded is located too.
final class AutoLocateController {
  /// For one window. [AutoLocateController.attach] ends it with the window.
  AutoLocateController({
    required this.mode,
    required this._session,
    required this._config,
    required this._events,
  }) {
    _session.event.addListener(_drive);
    _config.addListener(_drive);
    _drive();
  }

  /// For [scope], until its window closes.
  factory AutoLocateController.attach(WindowScope scope) {
    final controller = AutoLocateController(
      mode: scope.mode,
      session: scope.session,
      config: scope.config,
      events: scope.events,
    );
    scope.attach(controller.dispose);
    return controller;
  }

  /// The window it is for.
  final WindowMode mode;

  final EngineSession _session;
  final ConfigMirror _config;
  final EventActions _events;
  final ValueNotifier<int?> _seconds = ValueNotifier(null);
  Timer? _timer;
  String? _waiting;
  String? _lastAttempt;

  /// The whole seconds until the waiting location is sent; null when none
  /// waits.
  ValueListenable<int?> get seconds => _seconds;

  /// Locates now, in place of the one that waits. Its inputs count as tried.
  ///
  /// Nothing happens while a job runs or the engine says what is missing, so a
  /// keyboard shortcut can call it at any time.
  void locateNow() {
    final event = _session.event.value;
    if (event == null ||
        event.pending != null ||
        event.prerequisites.locate != null) {
      return;
    }
    final settings = effectiveLocate(
      _config.locate.value,
      _config.velocityModels.value,
    );
    _stop();
    _lastAttempt = locateInputKey(event, settings);
    _events.command(EventCommand.locate(settings));
  }

  /// Stops waiting and listening.
  void dispose() {
    _session.event.removeListener(_drive);
    _config.removeListener(_drive);
    _stop();
    _seconds.dispose();
  }

  void _drive() {
    final key = mode == WindowMode.desk && _config.ready ? _due() : null;
    if (key == null) {
      _stop();
    } else if (key != _waiting) {
      _wait(key);
    }
  }

  String? _due() {
    final models = _config.velocityModels.value;
    return dueLocate(
      _session.event.value,
      effectiveLocate(_config.locate.value, models),
      models,
      lastAttempt: _lastAttempt,
    );
  }

  void _wait(String key) {
    _timer?.cancel();
    _waiting = key;
    _seconds.value = locateSettle.inSeconds;
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      final left = locateSettle.inSeconds - timer.tick;
      if (left > 0) {
        _seconds.value = left;
      } else {
        // The key names every input, so what is read now is what settled.
        locateNow();
      }
    });
  }

  void _stop() {
    _timer?.cancel();
    _timer = null;
    _waiting = null;
    _seconds.value = null;
  }
}
