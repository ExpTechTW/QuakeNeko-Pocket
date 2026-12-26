/// Keeps the monitor running while the app is out of sight.
library;

import 'dart:async';

import 'package:flutter/widgets.dart';
import 'package:quakeneko_pocket/core/engine/engine_commands.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/core/settings/setting_keys.dart';
import 'package:quakeneko_pocket/core/settings/settings_store.dart';
import 'package:quakeneko_pocket/core/window/language_sync.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/background/domain/background_service.dart';
import 'package:quakeneko_pocket/features/background/domain/background_state.dart';
import 'package:quakeneko_pocket/features/background/presentation/background_notice.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

/// Joins the service, whose notification says that the app watches, to the
/// monitor, which is what does.
///
/// The one may never be there without the other. So the notification follows
/// the engine's word and not the user's wish: it comes when the engine reports
/// a running monitor and goes when it reports a stopped one, whoever stopped
/// it. The other way round, [EngineHub.keepMonitor] is told that the monitor
/// may go on only once the service has said that it runs.
///
/// It starts while the app is on screen, with the monitor: Android does not
/// let a hidden app start one.
final class BackgroundMonitor extends ValueNotifier<BackgroundState> {
  /// Follows the monitor of [_live], the live window, and ends with it.
  /// [_ask] shows the system's question for the notification permission.
  BackgroundMonitor(
    this._live, {
    required this._hub,
    required this._service,
    required this._settings,
    required this._language,
    required this._ask,
  }) : super(BackgroundState.unsupported) {
    if (!_service.supported) return;
    _service.onEvent = _onEvent;
    final session = _live.session;
    _heard = Listenable.merge([
      session.monitor,
      session.status,
      _settings,
      _language,
    ])..addListener(_follow);
    // Resumed too: the system's question for the permission does not hide the
    // app.
    _lifecycle = AppLifecycleListener(onShow: _retry, onResume: _retry);
    _live.attach(dispose);
    _follow();
    unawaited(_look());
  }

  final WindowScope _live;
  final EngineHub _hub;
  final BackgroundService _service;
  final SettingsStore _settings;
  final LanguageSync _language;
  final Future<bool> Function() _ask;
  Listenable? _heard;
  AppLifecycleListener? _lifecycle;

  /// What the service was last told to show; null when it was told to stop.
  BackgroundNotice? _shown;

  /// Whether the service was told anything yet. The one of a former isolate
  /// may still run after a hot restart.
  bool _told = false;

  /// The service's own word.
  bool _running = false;
  BackgroundObstacle? _obstacle;
  bool _disposed = false;

  bool get _on => _settings.getBool(SettingKeys.keepMonitoring) ?? false;

  /// Turns it on or off. False when the user refused the notification, which
  /// leaves it as it was: a monitor that runs unseen is not offered.
  Future<bool> choose({required bool on}) async {
    if (on && !await _ask()) {
      await _look();
      return false;
    }
    if (_disposed) return false;
    await _settings.setBool(SettingKeys.keepMonitoring, on);
    await _retry();
    // The app may post, but the user turned this kind of notification off, and
    // no question of the system's covers that.
    if (on && _obstacle == BackgroundObstacle.blocked) {
      await _service.openSettings();
    }
    return true;
  }

  @override
  void dispose() {
    if (_disposed) return;
    _disposed = true;
    _heard?.removeListener(_follow);
    _lifecycle?.dispose();
    if (_service.supported) {
      _service.onEvent = null;
      unawaited(_service.stop());
      _hub.keepMonitor(outOfSight: false);
    }
    super.dispose();
  }

  /// Makes the service follow what the engine last said.
  void _follow() {
    final monitor = _live.session.monitor.value;
    // Not reported yet: whatever runs from before a hot restart stays.
    if (_on && monitor == null) return _tell();
    final notice = _on
        ? backgroundNotice(
            lookupAppLocalizations(_language.language.locale),
            monitor,
            _live.session.status.value.phase,
          )
        : null;
    if (notice == null) {
      if (_shown != null || !_told) unawaited(_service.stop());
      _hub.keepMonitor(outOfSight: false);
    } else if (notice != _shown) {
      unawaited(_service.show(notice));
    }
    _shown = notice;
    _told = true;
    _tell();
  }

  void _onEvent(BackgroundEvent event) {
    switch (event) {
      case BackgroundRunning():
        _running = true;
        _obstacle = null;
        // Told to stop while it was still starting: its end is on the way.
        if (_shown != null) _hub.keepMonitor(outOfSight: true);
      case BackgroundEnded(:final obstacle):
        _running = false;
        _hub.keepMonitor(outOfSight: false);
        if (_shown != null) _obstacle = obstacle ?? BackgroundObstacle.refused;
      case BackgroundStopPressed():
        unawaited(_stopMonitor());
    }
    _tell();
  }

  /// As the monitor's own button does. The notification goes when the engine
  /// says that it stopped.
  Future<void> _stopMonitor() async {
    try {
      await _live.window.monitor(const MonitorCommand.stop().toJson());
    } on Object catch (error, stackTrace) {
      Log.handle(error, stackTrace, 'stopping the monitor');
    }
  }

  /// The user may have changed what the system allows, and a start that was
  /// refused may work now.
  Future<void> _retry() {
    if (_on && !_running) _shown = null;
    _follow();
    return _look();
  }

  /// Looks for what would stand in the way while no service says so itself.
  Future<void> _look() async {
    if (!_on || _running) return;
    final obstacle = await _service.obstacle();
    if (_disposed || _running) return;
    _obstacle = obstacle;
    _tell();
  }

  void _tell() {
    if (_disposed) return;
    value = !_on
        ? BackgroundState.off
        : switch (_obstacle) {
            null => BackgroundState.on,
            BackgroundObstacle.blocked => BackgroundState.blocked,
            BackgroundObstacle.restricted => BackgroundState.restricted,
            BackgroundObstacle.refused => BackgroundState.refused,
          };
  }
}
