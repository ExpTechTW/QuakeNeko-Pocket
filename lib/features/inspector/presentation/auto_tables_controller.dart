import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/engine/session/engine_session.dart';
import 'package:quakeneko_pocket/core/settings/setting_keys.dart';
import 'package:quakeneko_pocket/core/settings/settings_store.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/inspector/domain/auto_tables.dart';

/// Asks for the 3-D travel-time tables of the stations with picks, while
/// [SettingKeys.autoTables3d] is on ([dueTables] has the rules).
///
/// It asks and no more: as on the desktop, a location made before the tables
/// were ready stays as it is until somebody locates again.
///
/// It belongs to the desk's scope and not to the inspector: a pick placed with
/// the column folded counts too.
final class AutoTablesController {
  AutoTablesController._({
    required this._session,
    required this._config,
    required this._events,
    required this._settings,
    required this._held,
  }) {
    _inputs.addListener(_drive);
    _drive();
  }

  /// For the desk [scope], until it closes. [held] are the stations whose
  /// tables the app has in memory because a desk asked by itself; the caller
  /// keeps it, because the tables outlive the desk.
  factory AutoTablesController.attach(
    WindowScope scope,
    SettingsStore settings, {
    required Set<String> held,
  }) {
    final controller = AutoTablesController._(
      session: scope.session,
      config: scope.config,
      events: scope.events,
      settings: settings,
      held: held,
    );
    scope.attach(controller.dispose);
    return controller;
  }

  final EngineSession _session;
  final ConfigMirror _config;
  final EventActions _events;
  final SettingsStore _settings;
  final Set<String> _held;
  late final Listenable _inputs = Listenable.merge([
    _session.event,
    _session.stations,
    _config,
    _settings,
  ]);

  /// What this desk asked for. A new desk asks again: its engine locates in
  /// 1-D until it did, whatever is in memory already.
  final Set<String> _asked = {};
  Set<String> _waiting = const {};
  Timer? _timer;

  /// Stops waiting and listening. What is being built goes on.
  void dispose() {
    _inputs.removeListener(_drive);
    _wait(const {});
  }

  void _drive() {
    final on = _settings.getBool(SettingKeys.autoTables3d) ?? false;
    final due = on && _config.ready
        ? dueTables(
            _session.event.value,
            _config.locate.value,
            _config.velocityModels.value,
            _session.stations.value,
            asked: _asked,
            held: _held,
          )
        : const <String>{};
    if (!setEquals(due, _waiting)) _wait(due);
  }

  void _wait(Set<String> stations) {
    _timer?.cancel();
    _waiting = stations;
    _timer = stations.isEmpty ? null : Timer(tablesSettle, _ask);
  }

  void _ask() {
    _asked.addAll(_waiting);
    _held.addAll(_waiting);
    _wait(const {});
    _events.command(const EventCommand.buildTables3d());
  }
}
