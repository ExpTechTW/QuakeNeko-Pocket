import 'package:quakeneko_pocket/core/display/event_panel.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';

/// Shows a pick in the waves: in the middle of a window of the span in force,
/// its row selected, and added first when its station has none.
///
/// [id] is the pick to select, null for an arrival that has none.
void focusPick(
  WorkspaceController workspace, {
  required String? id,
  required String nslc,
  required double time,
}) {
  final rows = [for (final row in workspace.state.rows) row.nslc];
  final shown = rowForPick(rows, nslc);
  if (shown == null) workspace.addRows([nslc]);
  if (time.isFinite) workspace.goTo(time);
  workspace
    ..select(shown ?? nslc)
    ..setSelectedPick(id);
}
