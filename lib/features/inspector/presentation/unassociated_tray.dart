import 'dart:async';
import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/display/event_list.dart';
import 'package:quakeneko_pocket/core/display/event_panel.dart';
import 'package:quakeneko_pocket/core/display/row_format.dart';
import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/pick.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/window/event_actions.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/event_table.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/focus_pick.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/parts.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// The picks that belong to no event. Not there while there are none.
class UnassociatedTray extends StatefulWidget {
  /// The tray of [event]'s workspace.
  const UnassociatedTray({
    required this.event,
    required this.opensUnfolded,
    required this.maxHeight,
    super.key,
  });

  /// The current event.
  final EventView event;

  /// Whether it is unfolded when it first appears for an event. After that only
  /// the user folds it: a pick that lands in the table above does not.
  final bool opensUnfolded;

  /// How tall the table may get.
  final double maxHeight;

  @override
  State<UnassociatedTray> createState() => _UnassociatedTrayState();
}

class _UnassociatedTrayState extends State<UnassociatedTray> {
  /// The fold of the event it was made for; another event starts anew.
  ({String event, bool open})? _fold;

  @override
  Widget build(BuildContext context) {
    final event = widget.event;
    final picks = unassociatedPicks(event);
    final count = math.max(event.unassociated, picks.length);
    if (_fold?.event != event.currentId) _fold = null;
    if (count == 0) return const SizedBox.shrink();
    final (event: _, :open) = _fold ??= (
      event: event.currentId,
      open: widget.opensUnfolded,
    );

    final l10n = AppLocalizations.of(context);
    final actions = context.read<EventActions>();
    final busy = event.pending == null ? null : l10n.eventsBusy;
    VoidCallback? all(EventCommand Function(String id) command) => busy != null
        ? null
        : () => unawaited(
            actions.sequence([for (final pick in picks) command(pick.id)]),
          );
    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: context.qnColors.border)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          QnSectionHeader(
            title: l10n.eventsUnassociated(count: count),
            open: open,
            onToggle: () =>
                setState(() => _fold = (event: event.currentId, open: !open)),
            actions: [
              if (open && picks.length > 1)
                QnButton(
                  label: l10n.eventsAssociateAll,
                  variant: QnButtonVariant.link,
                  reason: busy,
                  onPressed: all(EventCommand.associatePick),
                ),
              if (picks.isNotEmpty)
                QnButton.icon(
                  icon: Icons.delete_outline,
                  tooltip: l10n.eventsDeleteUnassociated,
                  reason: busy,
                  onPressed: all(EventCommand.deletePick),
                ),
            ],
          ),
          if (open)
            picks.isEmpty
                ? Padding(
                    padding: const EdgeInsets.all(8),
                    child: Text(
                      l10n.eventsUnassociatedNone,
                      textAlign: TextAlign.center,
                      style: context.qnText.smMuted,
                    ),
                  )
                : Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: _Table(
                      picks: picks,
                      busy: busy,
                      maxHeight: widget.maxHeight,
                    ),
                  ),
        ],
      ),
    );
  }
}

class _Table extends StatelessWidget {
  const _Table({
    required this.picks,
    required this.busy,
    required this.maxHeight,
  });

  final List<PickItem> picks;
  final String? busy;
  final double maxHeight;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.qnColors;
    final actions = context.read<EventActions>();
    final workspace = context.read<WorkspaceController>();
    final offset = context.select<ConfigMirror, int>(
      (config) => config.general.value.timezone.offsetSeconds,
    );
    final selected = context.select<WorkspaceController, String?>(
      (workspace) => workspace.state.selectedPick,
    );
    final methods = {
      for (final pick in picks) formatPickMethod(l10n, pick.method),
    };
    return EventTable(
      maxHeight: maxHeight,
      count: picks.length,
      columns: [
        EventColumn.fill(l10n.eventColStation, sample: 'NACB Z'),
        EventColumn(l10n.eventColPhase, sample: 'P'),
        EventColumn(l10n.eventColTime, sample: '00:00:00.000'),
        EventColumn(
          l10n.eventsColMethod,
          sample: methods.reduce((a, b) => a.length < b.length ? b : a),
        ),
        EventColumn(
          l10n.eventsColProbability,
          sample: probabilityText(0),
          align: ColumnAlign.end,
        ),
        const EventColumn.control('', width: 32),
        const EventColumn.control('', width: 32),
      ],
      row: (context, index) {
        final pick = picks[index];
        Widget control(String label, IconData icon, EventCommand command) =>
            CellButton(
              label: label,
              reason: busy,
              onPressed: busy == null ? () => actions.command(command) : null,
              child: Icon(
                icon,
                size: context.qnDensity.fontSm + 2,
                color: colors.mutedForeground,
              ),
            );
        return (
          selected: selected == pick.id,
          hint: pick.nslc,
          onTap: () => focusPick(
            workspace,
            id: pick.id,
            nslc: pick.nslc,
            time: pick.time,
          ),
          cells: [
            StationCell(pick.nslc),
            PhaseCell(pick.phase),
            Text(clockMs(pick.time, offset)),
            Text(
              formatPickMethod(l10n, pick.method),
              style: TextStyle(color: colors.mutedForeground),
            ),
            Text(probabilityText(pick.probability)),
            control(
              l10n.pickAssociate,
              Icons.add,
              EventCommand.associatePick(pick.id),
            ),
            control(
              l10n.inspectorPickDelete,
              Icons.close,
              EventCommand.deletePick(pick.id),
            ),
          ],
        );
      },
    );
  }
}
