/// What a page does with events, for one window.
///
/// Opening an event is two steps: the command, and the engine's answer. The
/// waves may only move to the event once the answer is in, so an open is
/// remembered until then and becomes a [LoadSignal].
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:quakeneko_pocket/core/engine/engine_commands.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/notice.dart';
import 'package:quakeneko_pocket/core/engine/session/engine_session.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';

/// Which of the desktop's two windows a page stands for.
enum WindowMode {
  /// The monitor wall. It shows picks and events and edits none.
  live,

  /// The review desk.
  desk,
}

/// An open the engine has answered. [seq] counts them and [id] is the event it
/// made current; whoever moves the waves does so once per [seq].
@immutable
final class LoadSignal {
  /// Open number [seq], of event [id].
  const LoadSignal(this.seq, this.id);

  /// Grows with every answered open.
  final int seq;

  /// The workspace id of the event.
  final String id;
}

/// Whether [event] holds an edit that was not saved, in any of its events.
bool hasUnsavedEdits(EventView? event) =>
    event != null && (event.dirty || event.events.any((item) => item.dirty));

/// Whether [action] would lose an edit that was not saved.
bool losesEdits(EventView? event, ConfirmAction action) => switch (action) {
  _ when event == null => false,
  ClearWorkspace() => hasUnsavedEdits(event),
  RemoveEvent(:final id) =>
    event.events.any((item) => item.id == id && item.dirty) ||
        (id == event.currentId && event.dirty),
};

/// Sends event commands and does what the page has to do beside them.
///
/// A refused command is logged and not thrown: the engine says what went wrong
/// in the event view's message, which the page shows.
final class EventActions {
  /// For the page of [workspace] over [window], whose notices [session] folds.
  EventActions({
    required this.mode,
    required this._window,
    required this._session,
    required this._workspace,
  }) {
    _notices = _session.notices.listen(_onNotice);
  }

  /// The window this is for.
  final WindowMode mode;

  final EngineWindow _window;
  final EngineSession _session;
  final WorkspaceController _workspace;
  late final StreamSubscription<Notice> _notices;
  final ValueNotifier<LoadSignal?> _load = ValueNotifier(null);
  OpenAction? _wanted;

  /// The last open the engine answered; null before any, and once the event
  /// is left.
  ValueListenable<LoadSignal?> get load => _load;

  EventView? get _event => _session.state.event;

  /// Adds an event to the workspace, or selects it there. Loses nothing, so it
  /// never asks.
  void open(OpenAction action) {
    _wanted = action;
    if (action is NewEvent) {
      _load.value = null;
      _workspace.restoreSavedRows();
    }
    command(action.toCommand());
  }

  /// Runs [action], after asking when it would lose edits.
  void run(ConfirmAction action) {
    if (losesEdits(_event, action)) {
      _workspace.openModal(WorkspaceModal.confirm(action));
    } else {
      send(action);
    }
  }

  /// Runs [action] without asking: the user has agreed.
  void send(ConfirmAction action) {
    final leaves = switch (action) {
      ClearWorkspace() => true,
      RemoveEvent(:final id) => _event?.currentId == id,
    };
    if (leaves) _workspace.restoreSavedRows();
    command(action.toCommand());
  }

  /// Sends [cmd].
  void command(EventCommand cmd) => unawaited(_send(cmd));

  /// Sends [cmds] one after the other, each once the one before is done.
  Future<void> sequence(Iterable<EventCommand> cmds) async {
    for (final cmd in cmds) {
      await _send(cmd);
    }
  }

  /// Leaves the opened event and follows now again. An event with unsaved
  /// edits stays in the workspace; only the view leaves it.
  void returnToLive() {
    final event = _event;
    final page = _workspace.state;
    _load.value = null;
    if (event != null &&
        (page.savedRows != null ||
            page.savedWindow != null ||
            _isOpen(event))) {
      final EventCommand next;
      final named =
          event.autoId != null || event.reference != null || event.path != null;
      _wanted = null;
      if (!event.events.any((item) => item.dirty)) {
        next = const EventCommand.clearWorkspace();
      } else if (!event.dirty && named) {
        next = EventCommand.removeEvent(event.currentId, keepPicks: false);
      } else {
        _wanted = const OpenAction.newEvent();
        next = const EventCommand.newEvent();
      }
      command(next);
    }
    _workspace.goLive();
  }

  /// Stops listening.
  void dispose() {
    unawaited(_notices.cancel());
    _load.dispose();
  }

  static bool _isOpen(EventView event) =>
      event.autoId != null ||
      event.reference != null ||
      event.path != null ||
      event.origin != null ||
      event.picks.isNotEmpty ||
      event.events.length > 1;

  Future<void> _send(EventCommand cmd) async {
    // The desk arranges itself as the user starts an automatic pick. Only
    // there: the monitor picks inside the engine and sends nothing.
    if (mode == WindowMode.desk && cmd.type == 'auto_pick') {
      _workspace.showAutoPickLayout();
    }
    try {
      await _window.event(cmd.toJson());
    } catch (error, stackTrace) {
      Log.handle(error, stackTrace, 'event command ${cmd.type} was refused');
    }
  }

  void _onNotice(Notice notice) {
    final wanted = _wanted;
    if (wanted == null || notice is! EventNotice) return;
    final event = notice.event;
    final answered = switch (wanted) {
      NewEvent() => true,
      OpenCatalogEvent(:final id) => event.reference?.catalogId == id,
      OpenSavedEvent(:final path) => switch (event.path) {
        // The view names the file relative to the event folder.
        final opened? => path.endsWith(opened),
        null => false,
      },
      OpenAutoEvent(:final id) => event.autoId == id,
    };
    if (!answered) return;
    _wanted = null;
    if (wanted is NewEvent) return;
    _load.value = LoadSignal((_load.value?.seq ?? 0) + 1, event.currentId);
  }
}
