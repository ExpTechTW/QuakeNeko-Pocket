/// Pick edits of the wave pane: the plot, the action bar, the menus and the
/// keys share these.
library;

import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/engine/model/nslc.dart';
import 'package:quakeneko_pocket/core/engine/model/pick.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';

/// Edits the picks of one window.
///
/// While a job runs the engine refuses edits, so none is sent then. On the
/// monitor wall nothing here is offered: a pick is edited in the review desk.
final class PickCommands {
  /// The edits of [scope]'s event.
  const PickCommands(this._scope);

  final WindowScope _scope;

  /// Whether this window may edit picks at all.
  bool get editable => _scope.mode == WindowMode.desk;

  /// Whether a job holds the event.
  bool get locked => _scope.session.state.event?.pending != null;

  /// Places a pick for the current event, moving its pick of that phase at
  /// that station when it has one.
  ///
  /// A window that follows now first stops at what is on screen: the pick
  /// would scroll away from under the finger.
  void place(String nslc, PickPhase phase, double time) {
    final channel = Nslc.tryParse(nslc);
    if (!editable || locked || channel == null || !time.isFinite) return;
    final workspace = _scope.workspace;
    if (workspace.state.window is LiveWindow) {
      final (:t0, :t1) = workspace.edges;
      workspace.setWindow(FixedWindow(t0, t1), push: true);
    }
    workspace.setArmed(null);
    _scope.events.command(
      EventCommand.placePick(nslc: channel, phase: phase, time: time),
    );
  }

  void _edit(EventCommand command) {
    if (editable && !locked) _scope.events.command(command);
  }

  /// Moves the pick [id] to [time].
  void move(String id, double time) {
    if (time.isFinite) _edit(EventCommand.movePick(id, time));
  }

  /// P or S.
  void phase(String id, PickPhase phase) =>
      _edit(EventCommand.setPhase(id, phase));

  /// Its first motion.
  void polarity(String id, Polarity polarity) =>
      _edit(EventCommand.setPolarity(id, polarity));

  /// Its weight, 0 to 4.
  void weight(String id, int weight) =>
      _edit(EventCommand.setWeight(id, weight));

  /// Deletes it.
  void remove(String id) => _edit(EventCommand.deletePick(id));

  /// Into the current event, whose other pick of that phase at that station is
  /// let go.
  void associate(String id) => _edit(EventCommand.associatePick(id));

  /// Out of its event. The pick stays in the workspace.
  void unassociate(String id) => _edit(EventCommand.unassociatePick(id));
}
