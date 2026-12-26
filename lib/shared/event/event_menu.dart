import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/notice.dart';
import 'package:quakeneko_pocket/core/engine/session/engine_session.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/core/window/event_actions.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/files/share_file.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// What can be done with the current event as a whole.
///
/// The desk makes, removes and clears events; the monitor wall hands its event
/// to the desk instead, through [onOpenManual].
///
/// An export goes on to the system's share sheet once the engine has written
/// it: nobody can open the folder it is in on Android.
class EventMenu extends StatefulWidget {
  /// The menu of [event].
  const EventMenu({
    required this.event,
    required this.onOpenSaved,
    this.onOpenManual,
    this.share = shareFile,
    super.key,
  });

  /// Null before the engine sent one.
  final EventView? event;

  /// Shows the list of saved events.
  final VoidCallback onOpenSaved;

  /// Opens the event on the desk. The monitor wall's only.
  final VoidCallback? onOpenManual;

  /// Where an exported file goes.
  final ShareFile share;

  @override
  State<EventMenu> createState() => _EventMenuState();
}

class _EventMenuState extends State<EventMenu> {
  StreamSubscription<Notice>? _written;

  @override
  void dispose() {
    unawaited(_written?.cancel());
    super.dispose();
  }

  void _export(EventExportFormat format) {
    unawaited(_written?.cancel());
    _written = context.read<EngineSession>().notices.listen((notice) {
      if (notice is! EventNotice) return;
      final message = notice.event.message;
      final path = message?.args['path'];
      switch (message?.key) {
        case 'event.exported'
            when message?.args['format'] == format.wire && path != null:
          unawaited(_share(path));
        // An event without a file is saved first.
        case 'event.export_failed' ||
            'event.save_failed' ||
            'event.no_events_dir':
          break;
        case _:
          return;
      }
      unawaited(_written?.cancel());
      _written = null;
    });
    context.read<EventActions>().command(EventCommand.exportEvent(format));
  }

  Future<void> _share(String path) async {
    try {
      await widget.share(path, origin: shareOrigin(context));
    } catch (error, stackTrace) {
      Log.handle(error, stackTrace, 'an exported event could not be shared');
      if (!mounted) return;
      final l10n = AppLocalizations.of(context);
      await showQnModal<void>(
        context,
        builder: (context, close) => QnModalFrame(
          title: l10n.eventpanelExport,
          onClose: close,
          child: Text(l10n.filesShareFailed(error: '$error')),
        ),
      );
    }
  }

  List<QnMenuEntry> _entries(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final actions = context.read<EventActions>();
    final event = widget.event;
    final current = event?.currentId;
    final desk = actions.mode == WindowMode.desk;
    final busy = event?.pending != null ? l10n.eventBusy : null;
    final located = event?.origin != null;

    /// A command that has to wait for a running job.
    QnMenuItem idle(
      String label,
      VoidCallback onPressed, {
      bool destructive = false,
    }) => QnMenuItem(
      label: label,
      onPressed: busy == null ? onPressed : null,
      reason: busy,
      destructive: destructive,
    );

    return [
      if (desk)
        QnMenuItem(
          label: l10n.eventpanelNew,
          onPressed: () => actions.open(const OpenAction.newEvent()),
        )
      else if (widget.onOpenManual case final onOpenManual?)
        QnMenuItem(label: l10n.modeAnalyzeInManual, onPressed: onOpenManual),
      idle(
        l10n.eventpanelSave,
        () => actions.command(const EventCommand.saveEvent()),
      ),
      if (busy == null)
        QnMenuItem.submenu(
          label: l10n.eventpanelExport,
          children: [
            for (final (format, name) in const [
              (EventExportFormat.hypo71, 'HYPO71'),
              (EventExportFormat.quakeml, 'QuakeML'),
              (EventExportFormat.json, 'JSON'),
            ])
              QnMenuItem(label: name, onPressed: () => _export(format)),
          ],
        )
      else
        QnMenuItem(label: l10n.eventpanelExport, reason: busy),
      QnMenuItem(
        label: l10n.shareButton,
        onPressed: located
            ? () => context.read<WorkspaceController>().openModal(
                const WorkspaceModal.shareReport(),
              )
            : null,
        reason: located ? null : l10n.shareLocateFirst,
      ),
      const QnMenuDivider(),
      QnMenuItem(
        label: l10n.eventpanelOpenSaved,
        onPressed: widget.onOpenSaved,
      ),
      if (desk && current != null) ...[
        const QnMenuDivider(),
        idle(
          l10n.eventsRemoveKeep,
          () => actions.run(
            ConfirmAction.removeEvent(id: current, keepPicks: true),
          ),
        ),
        idle(
          l10n.eventsRemoveAll,
          () => actions.run(
            ConfirmAction.removeEvent(id: current, keepPicks: false),
          ),
          destructive: true,
        ),
      ],
      if (desk) ...[
        const QnMenuDivider(),
        idle(
          l10n.eventsClear,
          () => actions.run(const ConfirmAction.clearWorkspace()),
          destructive: true,
        ),
      ],
    ];
  }

  @override
  Widget build(BuildContext context) => QnMenuButton.icon(
    icon: Icons.more_horiz,
    tooltip: AppLocalizations.of(context).eventpanelMenu,
    entries: _entries,
  );
}
