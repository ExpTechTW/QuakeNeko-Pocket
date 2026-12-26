/// The windows, and what has to run whatever page is in front.
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:quakeneko_pocket/app/window/follow_location.dart';
import 'package:quakeneko_pocket/core/di/shared_deps.dart';
import 'package:quakeneko_pocket/core/engine/model/catalog.dart';
import 'package:quakeneko_pocket/core/engine/session/settings_boot_storage.dart';
import 'package:quakeneko_pocket/core/settings/settings_store.dart';
import 'package:quakeneko_pocket/core/window/desk_host.dart';
import 'package:quakeneko_pocket/core/window/language_sync.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/background/data/android_background_service.dart';
import 'package:quakeneko_pocket/features/background/domain/background_service.dart';
import 'package:quakeneko_pocket/features/background/presentation/background_monitor.dart';
import 'package:quakeneko_pocket/features/events/data/alert_sound.dart';
import 'package:quakeneko_pocket/features/events/data/local_event_notifier.dart';
import 'package:quakeneko_pocket/features/events/domain/event_notifier.dart';
import 'package:quakeneko_pocket/features/events/presentation/monitor_alerts.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/auto_locate_controller.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/auto_tables_controller.dart';
import 'package:quakeneko_pocket/features/review/presentation/review_desk_controller.dart';
import 'package:quakeneko_pocket/features/review/presentation/review_handoff.dart';

/// Owns the monitor wall and the desks for as long as the app runs.
final class AppWindows {
  /// Over [deps]. [folded] is how the panels start before the user's layout is
  /// known. [showDesk] and [showWall] bring a window to the front.
  AppWindows(
    SharedDeps deps, {
    required bool folded,
    required VoidCallback showDesk,
    required VoidCallback showWall,
    EventNotifier? notifier,
    PlayTone? playTone,
    BackgroundService? backgroundService,
  }) : live = WindowScope.live(
         deps.hub.live,
         folded: folded,
         storage: SettingsBootStorage(deps.settings),
         time: deps.time,
       ),
       notifier = notifier ?? LocalEventNotifier(deps.settings),
       _settings = deps.settings {
    language = LanguageSync(deps.settings, live.config);
    if (playTone == null) {
      final sound = AlertSound();
      live.attach(sound.dispose);
      this.playTone = sound.play;
    } else {
      this.playTone = playTone;
    }
    alerts = MonitorAlerts(
      live,
      notifier: this.notifier,
      onTone: this.playTone,
    );
    background = BackgroundMonitor(
      live,
      hub: deps.hub,
      service: backgroundService ?? AndroidBackgroundService(),
      settings: deps.settings,
      language: language,
      ask: this.notifier.request,
    );
    host = DeskHost(deps.hub, onOpen: _onDeskOpen);
    handoff = ReviewHandoff(host, show: showDesk, hide: showWall);
  }

  /// The monitor wall.
  final WindowScope live;

  /// The system's notifications.
  final EventNotifier notifier;

  /// The language, kept the same in the app and the engine.
  late final LanguageSync language;

  /// Plays a sound of the monitor.
  late final PlayTone playTone;

  /// The alerts nobody has dealt with.
  late final MonitorAlerts alerts;

  /// What keeps the monitor running while the app is out of sight.
  late final BackgroundMonitor background;

  /// The desks' owner.
  late final DeskHost host;

  /// The ways to a desk and out of it.
  late final ReviewHandoff handoff;

  final SettingsStore _settings;

  /// The stations a desk built tables for by itself. The engine keeps the
  /// tables until the app ends, so this outlives the desks.
  final Set<String> _tableStations = {};

  final Map<WindowScope, AutoLocateController> _autoLocate = {};

  /// What locates the event of [desk] by itself; null once it has closed, and
  /// on the monitor wall.
  AutoLocateController? autoLocateOf(WindowScope desk) => _autoLocate[desk];

  void _onDeskOpen(WindowScope desk) {
    ReviewDeskController.attach(desk);
    AutoTablesController.attach(desk, _settings, held: _tableStations);
    _autoLocate[desk] = AutoLocateController.attach(desk);
    desk
      ..attach(followLocation(desk))
      ..attach(() => _autoLocate.remove(desk));
  }

  /// Hands the event of an alert to a desk. False when the user kept the desks
  /// as they were, or the engine refused: the alert is then not dealt with.
  Future<bool> reviewAlert(ReviewRef event) {
    final done = Completer<bool>();
    var before = HandoffStep.opening;
    void check() {
      final step = handoff.value.step;
      final taken = step == HandoffStep.idle && before == HandoffStep.opening;
      before = step;
      if (done.isCompleted) return;
      if (step == HandoffStep.idle || step == HandoffStep.failed) {
        done.complete(taken);
      }
    }

    handoff
      ..addListener(check)
      ..review(event);
    return done.future.whenComplete(() => handoff.removeListener(check));
  }

  /// Ends every window.
  void dispose() {
    handoff.dispose();
    host.dispose();
    language.dispose();
    live.dispose();
  }
}
