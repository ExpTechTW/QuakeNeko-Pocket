/// The wave pane's actions, for a hardware keyboard.
library;

import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/core/engine/model/pick.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/pick_commands.dart';

/// What a key can do to the rows of [scope].
///
/// Each action that has a condition answers whether it did something: a key
/// that did nothing goes to whoever asks next.
final class WavePaneController {
  /// The actions of [scope]. Give it to the pane as well: only the pane knows
  /// the touch in progress.
  WavePaneController(this.scope) : _picks = PickCommands(scope);

  /// The window of the pane.
  final WindowScope scope;

  final PickCommands _picks;

  /// Set by the pane while it is on screen.
  bool Function()? cancelStageTouch;

  /// The pick a mouse points at. Set by the pane too.
  String? Function()? pointedPick;

  /// Ends the touch in progress and undoes it.
  bool cancelTouch() => cancelStageTouch?.call() ?? false;

  /// Moves the window by [fraction] of its length, back when negative.
  void pan(double fraction) => scope.workspace.pan(fraction);

  /// Makes the window [factor] times as long.
  void zoom(double factor) => scope.workspace.zoom(factor);

  /// To the window before.
  void back() => scope.workspace.back();

  /// Follows now again. The desk has no now.
  void goLive() {
    if (scope.mode == WindowMode.live) scope.events.returnToLive();
  }

  /// Draws the selected rows, or all of them, as [kind].
  bool view(RowKind kind) {
    final state = scope.workspace.state;
    if (state.rows.isEmpty) return false;
    if (state.selection.isEmpty) {
      scope.workspace.setAllKind(kind);
    } else {
      scope.workspace.setKind(state.selection, kind);
    }
    return true;
  }

  /// Between no filter and the last one.
  void toggleFilter() => scope.workspace.toggleFilter();

  /// To the row above.
  void selectPrevious() => scope.workspace.selectPrev();

  /// To the row below.
  void selectNext() => scope.workspace.selectNext();

  /// Selects every row.
  void selectAll() => scope.workspace.selectAll();

  /// Places [phase] at the crosshair, on a row that has a time axis.
  bool placePick(PickPhase phase) {
    final cursor = scope.workspace.state.cursor;
    final nslc = cursor?.nslc;
    if (!_picks.editable || cursor == null || nslc == null) return false;
    if (!cursor.t.isFinite) return false;
    final row = scope.frames.wave.value.frame?.rows
        .where((row) => row.label == nslc)
        .firstOrNull;
    if (row == null || row.mode == QnfrMode.xy) return false;
    _picks.place(nslc, phase, cursor.t);
    return true;
  }

  /// Sets the first motion of the selected pick.
  bool setPolarity(Polarity polarity) =>
      _withPick((pick) => _picks.polarity(pick.id, polarity));

  /// Sets the weight of the selected pick, 0 to 4.
  bool setWeight(int weight) =>
      _withPick((pick) => _picks.weight(pick.id, weight));

  /// Deletes the selected pick.
  bool deletePick() => _withPick((pick) => _picks.remove(pick.id));

  /// Gives the selected pick to the current event.
  bool associatePick() => _withPick((pick) => _picks.associate(pick.id));

  /// Takes the selected pick from the current event.
  bool unassociatePick() => _withPick((pick) => _picks.unassociate(pick.id));

  /// Moves the selected pick by [seconds].
  bool nudgePick(double seconds) =>
      _withPick((pick) => _picks.move(pick.id, pick.time + seconds));

  /// On the pick under the pointer, or else on the selected one.
  bool _withPick(void Function(PickItem pick) change) {
    if (!_picks.editable) return false;
    final id = pointedPick?.call() ?? scope.workspace.state.selectedPick;
    final event = scope.session.event.value;
    if (id == null || event == null) return false;
    final pick = [
      ...event.picks,
      ...event.otherPicks,
    ].where((pick) => pick.id == id).firstOrNull;
    if (pick == null) return false;
    change(pick);
    return true;
  }
}
