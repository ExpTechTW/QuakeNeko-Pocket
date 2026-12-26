/// Opens the event of a tapped notification.
library;

import 'dart:async';

import 'package:quakeneko_pocket/app/router/wall_front.dart';
import 'package:quakeneko_pocket/app/window/app_windows.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/notice.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/events/presentation/auto_events_list.dart';
import 'package:quakeneko_pocket/features/review/presentation/review_handoff.dart';

/// How long a tap waits for the engine. It reads the events it kept before
/// anything else, so an engine that needs longer is not running.
const Duration openAlertPatience = Duration(seconds: 10);

/// Brings the monitor wall to the front for a tapped notification and opens
/// the automatic event there, as a tap on its row in the list does.
///
/// It never touches the review desk. A question about unsaved edits stays in
/// front too, and the event then opens on the wall behind it.
final class OpenAlert {
  /// For the wall of [_windows], from now on. Make it together with the
  /// windows: the engine's first notices are not told again.
  OpenAlert(this._windows, this._front) {
    _notices = _windows.live.session.notices.listen(_onNotice);
    unawaited(_listen());
  }

  final AppWindows _windows;
  final WallFront _front;
  late final StreamSubscription<Notice> _notices;

  /// The event that is to open, until the engine has answered.
  String? _wanted;

  /// Whether the engine was asked for [_wanted].
  bool _asked = false;
  Timer? _limit;
  bool _disposed = false;

  /// Stops listening.
  void dispose() {
    _disposed = true;
    _limit?.cancel();
    unawaited(_notices.cancel());
  }

  Future<void> _listen() async {
    try {
      await _windows.notifier.listen(_onTap);
    } on Object catch (error, stackTrace) {
      Log.handle(error, stackTrace, 'taps on notifications are not heard');
    }
  }

  void _onTap(String id) {
    if (_disposed) return;
    _toFront();
    _wanted = id;
    _asked = false;
    _limit?.cancel();
    _limit = Timer(openAlertPatience, () => _fail(noAnswer: true));
    if (_windows.live.session.autoEventsKnown) _ask();
  }

  void _toFront() {
    final step = _windows.handoff.value.step;
    if (step == HandoffStep.asking || step == HandoffStep.saving) return;
    final wall = _windows.live.workspace;
    final front = _front.onDesk ? _windows.host.desk?.workspace : wall;
    if (_guardsEdits(front?.state.modal)) return;
    _windows.handoff.cancel();
    // More than one: closing a question about response files asks the next.
    while (wall.state.modal != null) {
      wall.closeModal();
    }
    _front.clear();
  }

  static bool _guardsEdits(WorkspaceModal? modal) =>
      modal is ConfirmModal || modal is ConfirmAutopickModal;

  /// The list and the alerts only say where the event is, for the map. Whether
  /// it is still there is the engine's to say: while a replay is on, the list
  /// is the replay's and does not name the live events.
  void _ask() {
    final id = _wanted!;
    _asked = true;
    final live = _windows.live;
    final item = live.session.autoEvents.value
        .followedBy(_windows.alerts.queue)
        .where((item) => item.id == id)
        .firstOrNull;
    if (item == null) {
      live.events.open(OpenAction.autoEvent(id));
    } else {
      openAutoEvent(item, events: live.events, workspace: live.workspace);
    }
  }

  void _onNotice(Notice notice) {
    final wanted = _wanted;
    if (wanted == null) return;
    switch (notice) {
      case AutoEventsNotice() when !_asked:
        _ask();
      case EventNotice(:final event) when _asked:
        if (event.autoId == wanted) {
          _done();
        } else if (_refuses(event, wanted)) {
          _fail(noAnswer: false);
        }
      case _:
    }
  }

  static bool _refuses(EventView event, String id) =>
      event.message?.key == 'event.open_failed' &&
      event.message?.args['name'] == id;

  void _done() {
    _wanted = null;
    _limit?.cancel();
  }

  void _fail({required bool noAnswer}) {
    _done();
    _front.say(
      title: (l10n) => l10n.notifyOpenFailed,
      text: (l10n) => noAnswer ? l10n.notifyNoAnswer : l10n.notifyGone,
    );
  }
}
