import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/event_panel.dart';
import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/history.dart';
import 'package:quakeneko_pocket/core/engine/session/engine_session.dart';
import 'package:quakeneko_pocket/core/window/event_actions.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Whether an automatic pick can be offered: on the desk, over records that are
/// loaded. The monitor picks inside the engine.
bool offersAutoPick(BuildContext context) =>
    context.read<EventActions>().mode == WindowMode.desk &&
    context.select<EngineSession, bool>(
      (session) =>
          session.state.mseed != null ||
          session.state.history?.state == HistoryState.ready,
    );

/// Picks the wave rows and the window on screen automatically. Over picks made
/// by hand it asks first.
///
/// Nothing where [offersAutoPick] is false.
class AutoPickButton extends StatelessWidget {
  /// With its name, or only its icon.
  const AutoPickButton({this.iconOnly = false, super.key});

  /// For a bar without room for the name.
  final bool iconOnly;

  @override
  Widget build(BuildContext context) {
    if (!offersAutoPick(context)) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final event =
        context.select<EngineSession, EventView?>(
          (session) => session.state.event,
        ) ??
        EventView.empty;
    // The rows and the window decide whether it can run.
    final rows = context.select<WorkspaceController, int>(
      (workspace) => workspace.state.rows.length,
    );
    final local = context.select<WorkspaceController, String?>(
      (workspace) => _command(l10n, workspace).reason,
    );
    final reason = disabledReason(
      l10n,
      EventSection.picks,
      pending: event.pending,
      prerequisite: event.prerequisites.autopick,
      local: local,
    );
    final running = runningSection(event.pending) == EventSection.picks;
    final blocked =
        event.pending != null ||
        event.prerequisites.autopick != null ||
        local != null;
    final onPressed = blocked ? null : () => _run(context, l10n, event);
    return iconOnly
        ? QnButton.icon(
            icon: Icons.auto_awesome,
            tooltip: l10n.inspectorRunAuto,
            variant: QnButtonVariant.primary,
            busy: running,
            reason: reason,
            onPressed: onPressed,
          )
        : QnButton(
            label: l10n.inspectorRunAuto,
            icon: Icons.auto_awesome,
            variant: QnButtonVariant.primary,
            busy: running,
            reason: reason,
            tooltip: l10n.eventAutopickHint(rows: rows),
            onPressed: onPressed,
          );
  }

  static ({EventCommand? command, String? reason}) _command(
    AppLocalizations l10n,
    WorkspaceController workspace,
  ) => autoPickCommand(
    l10n,
    rows: workspace.state.rows,
    window: workspace.state.window,
    now: workspace.now,
  );

  void _run(BuildContext context, AppLocalizations l10n, EventView event) {
    final workspace = context.read<WorkspaceController>();
    // Read again: a live window has moved on since the last frame.
    final command = _command(l10n, workspace).command;
    if (command == null) return;
    final manual = [
      ...event.picks,
      ...event.otherPicks,
    ].where((pick) => pick.isManual).length;
    if (manual > 0) {
      workspace.openModal(
        WorkspaceModal.confirmAutopick(manualCount: manual, command: command),
      );
    } else {
      context.read<EventActions>().command(command);
    }
  }
}
