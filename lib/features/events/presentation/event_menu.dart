/// The menu of the event the live window has open.
library;

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/window/event_actions.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Exports the open event in a format.
typedef OnExportEvent = void Function(EventExportFormat format);

/// Review, save, export, share and the saved list, for [event].
///
/// The live window edits nothing, so what the review desk's menu adds (a new
/// event, removing one, clearing) is not here.
class LiveEventMenu extends StatelessWidget {
  /// The menu of [event].
  const LiveEventMenu({
    required this.event,
    required this.onReview,
    required this.onOpenSaved,
    this.onExport,
    super.key,
  });

  /// The event.
  final EventView event;

  /// Hands it to the review desk.
  final VoidCallback onReview;

  /// Shows the saved list.
  final VoidCallback onOpenSaved;

  /// Exports it. Without one, the engine writes the file beside the saved
  /// event, which on a phone nobody can open.
  final OnExportEvent? onExport;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final events = context.read<EventActions>();
    // One job at a time: the engine refuses these while one runs.
    final busy = event.pending == null ? null : l10n.eventBusy;
    VoidCallback? unlessBusy(VoidCallback action) =>
        busy == null ? action : null;
    final onExport =
        this.onExport ??
        (format) => events.command(EventCommand.exportEvent(format));
    return QnMenuButton.icon(
      icon: Icons.more_horiz,
      tooltip: l10n.eventpanelMenu,
      entries: (context) => [
        QnMenuItem(label: l10n.modeAnalyzeInManual, onPressed: onReview),
        QnMenuItem(
          label: l10n.eventpanelSave,
          reason: busy,
          onPressed: unlessBusy(
            () => events.command(const EventCommand.saveEvent()),
          ),
        ),
        QnMenuItem.submenu(
          label: l10n.eventpanelExport,
          reason: busy,
          children: [
            for (final (format, label) in const [
              (EventExportFormat.hypo71, 'HYPO71'),
              (EventExportFormat.quakeml, 'QuakeML'),
              (EventExportFormat.json, 'JSON'),
            ])
              QnMenuItem(
                label: label,
                reason: busy,
                onPressed: unlessBusy(() => onExport(format)),
              ),
          ],
        ),
        QnMenuItem(
          label: l10n.shareButton,
          reason: event.origin == null ? l10n.shareLocateFirst : null,
          onPressed: event.origin == null
              ? null
              : () => context.read<WorkspaceController>().openModal(
                  const WorkspaceModal.shareReport(),
                ),
        ),
        const QnMenuDivider(),
        QnMenuItem(label: l10n.eventpanelOpenSaved, onPressed: onOpenSaved),
      ],
    );
  }
}
