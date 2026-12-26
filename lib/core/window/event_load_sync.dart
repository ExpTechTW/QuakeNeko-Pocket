/// Moves the waves to an event the user opened.
library;

import 'package:quakeneko_pocket/core/display/event_load.dart';
import 'package:quakeneko_pocket/core/engine/session/engine_session.dart';
import 'package:quakeneko_pocket/core/window/event_actions.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';

/// Shows an opened event's vertical channels, nearest first, over its time
/// range, once the engine has answered the open.
///
/// Once per open: selecting another event of the workspace, a pick edit, a save
/// and a job's result never touch the rows. A catalogue earthquake opened
/// before the station list is in has no channels yet; its rows follow when the
/// engine fills them in, unless another event became the current one first.
///
/// It belongs to the window and not to a page, since the answer can arrive
/// after the page that asked is gone.
final class EventLoadSync {
  /// Follows [events]'s opens on the page of [workspace].
  EventLoadSync({
    required this._session,
    required this._events,
    required this._workspace,
  }) {
    _events.load.addListener(_onLoad);
    _session.event.addListener(_apply);
    _session.stations.addListener(_apply);
  }

  final EngineSession _session;
  final EventActions _events;
  final WorkspaceController _workspace;
  _PendingLoad? _pending;

  /// Stops following.
  void dispose() {
    _events.load.removeListener(_onLoad);
    _session.event.removeListener(_apply);
    _session.stations.removeListener(_apply);
  }

  void _onLoad() {
    final signal = _events.load.value;
    _pending = signal == null ? null : _PendingLoad(signal.id);
    _apply();
  }

  void _apply() {
    final pending = _pending;
    final event = _session.event.value;
    if (pending == null || event == null) return;
    if (pending.id != event.currentId) {
      _pending = null;
      return;
    }
    if (!pending.windowSet) {
      if (loadWindow(event) case (:final t0, :final t1)) {
        pending.windowSet = true;
        _workspace.enterEventWindow(FixedWindow(t0, t1));
      }
    }
    if (!pending.rowsSet) {
      final rows = eventRows(event, _session.stations.value);
      if (rows.isNotEmpty) {
        pending.rowsSet = true;
        _workspace.enterEventRows(rows);
      }
    }
    if (pending.windowSet && pending.rowsSet) _pending = null;
  }
}

/// An open whose waves are not all in place yet.
final class _PendingLoad {
  _PendingLoad(this.id);

  final String id;
  bool windowSet = false;
  bool rowsSet = false;
}
