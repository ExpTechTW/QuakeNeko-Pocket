/// What happens when the monitor finds an earthquake.
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:quakeneko_pocket/core/display/monitor_format.dart';
import 'package:quakeneko_pocket/core/engine/model/monitor.dart';
import 'package:quakeneko_pocket/core/engine/model/notice.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/events/domain/alert_queue.dart';
import 'package:quakeneko_pocket/features/events/domain/event_notifier.dart';
import 'package:quakeneko_pocket/features/events/domain/new_events.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

/// The monitor wall's alerts: the sound, the system's notification, and the
/// queue behind the banner.
///
/// Make one per live window, when the window opens. It ends with the window and
/// not with the page: an alert that comes while the review desk is on screen
/// waits in the banner of the wall.
///
/// The phone has no window to raise, so the setting that raises the desktop's
/// (`monitor.popup`) turns the notification on. Without the permission the
/// banner is all there is; an alert never asks for it.
final class MonitorAlerts extends ChangeNotifier {
  /// The alerts of [scope]. [onTone] plays the sound when no notification made
  /// one.
  MonitorAlerts(this._scope, {required this._notifier, this._onTone}) {
    final session = _scope.session;
    session.monitor.addListener(_onList);
    // Not the list itself, which does not tell of a first one that is empty.
    _lists = session.notices.listen((notice) {
      if (notice is AutoEventsNotice) _onList();
    });
    _alerts = session.alerts.listen(_onAlert);
    _scope.attach(dispose);
    _onList();
  }

  final WindowScope _scope;
  final EventNotifier _notifier;
  final PlayTone? _onTone;
  final NewEvents _news = NewEvents();
  late final StreamSubscription<Notice> _lists;
  late final StreamSubscription<AutoEventItem> _alerts;
  List<AutoEventItem> _queue = const [];

  /// The alerts nobody has dealt with, the newest first.
  List<AutoEventItem> get queue => _queue;

  /// The user is done with the alert of event [id].
  void dismiss(String id) => _show(dismissAlert(_queue, id));

  @override
  void dispose() {
    _scope.session.monitor.removeListener(_onList);
    unawaited(_lists.cancel());
    unawaited(_alerts.cancel());
    super.dispose();
  }

  void _show(List<AutoEventItem> next) {
    if (identical(next, _queue)) return;
    _queue = next;
    notifyListeners();
  }

  void _onList() {
    // The first list holds what the engine kept from before, and is no news.
    // The empty one from before it came must not pass for it.
    if (!_scope.session.autoEventsKnown) return;
    final settings = _scope.config.monitor.value;
    final found = _news.take(
      _scope.session.autoEvents.value,
      monitor: _scope.session.monitor.value,
      threshold: settings.notifyMagnitude,
    );
    if (found && settings.sound) _onTone?.call(AlertTone.detected);
  }

  void _onAlert(AutoEventItem item) {
    _news.alerted(item.id);
    _show(pushAlert(_queue, item));
    unawaited(_announce(item));
  }

  Future<void> _announce(AutoEventItem item) async {
    final settings = _scope.config.monitor.value;
    final posted = settings.popup && await _post(item, sound: settings.sound);
    if (settings.sound && !posted) _onTone?.call(AlertTone.alert);
  }

  Future<bool> _post(AutoEventItem item, {required bool sound}) async {
    final general = _scope.config.general.value;
    // The engine's language is kept the one on screen, and there is no widget
    // here to ask for it.
    final l10n = lookupAppLocalizations(
      (AppLanguage.fromTag(general.locale.wire) ?? AppLanguage.en).locale,
    );
    try {
      if (!await _notifier.granted()) return false;
      await _notifier.show(
        (
          id: item.id,
          title: alertTitle(l10n, item),
          body: alertBody(l10n, item, general.timezone.offsetSeconds),
        ),
        channel: l10n.monitorLabel,
        sound: sound,
      );
      return true;
    } on Object catch (error, stackTrace) {
      Log.handle(error, stackTrace, 'event notification');
      return false;
    }
  }
}
