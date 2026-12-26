import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/event_format.dart';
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
import 'package:quakeneko_pocket/features/inspector/presentation/unassociated_tray.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/event/auto_pick_button.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// The picks of the current event: how many, undo and redo, a table, and the
/// picks that belong to no event.
///
/// On the monitor wall, and where it is [readOnly], nothing of it can be edited;
/// a tap still shows the pick in the waves.
class PicksView extends StatelessWidget {
  /// The picks of [event].
  const PicksView({
    required this.event,
    required this.maxHeight,
    this.readOnly = false,
    super.key,
  });

  /// The current event.
  final EventView event;

  /// How tall the table may get.
  final double maxHeight;

  /// Whether it only shows the picks, on the desk too.
  final bool readOnly;

  @override
  Widget build(BuildContext context) {
    final editable =
        !readOnly && context.read<EventActions>().mode == WindowMode.desk;
    final rows = pickRows(event);
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _Toolbar(event: event, editable: editable),
        if (rows.isEmpty)
          const _NoPicks()
        else
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: _PickTable(
              event: event,
              rows: rows,
              editable: editable,
              maxHeight: maxHeight,
            ),
          ),
        if (editable)
          UnassociatedTray(
            event: event,
            opensUnfolded: rows.isEmpty,
            maxHeight: maxHeight,
          ),
      ],
    );
  }
}

class _Toolbar extends StatelessWidget {
  const _Toolbar({required this.event, required this.editable});

  final EventView event;
  final bool editable;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final actions = context.read<EventActions>();
    final busy = event.pending == null ? null : l10n.eventBusy;
    Widget step(IconData icon, String name, EventCommand command) =>
        QnButton.icon(
          icon: icon,
          tooltip: name,
          reason: busy,
          onPressed: busy == null ? () => actions.command(command) : null,
        );
    return Container(
      constraints: BoxConstraints(minHeight: context.qnDensity.sectionHeader),
      padding: const EdgeInsets.symmetric(horizontal: 8),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: context.qnColors.border)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              pickSummary(l10n, event.picks),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: context.qnText.monoSmMuted,
            ),
          ),
          if (editable) ...[
            const AutoPickButton(),
            step(Icons.undo, l10n.keysUndo, const EventCommand.undo()),
            step(Icons.redo, l10n.keysRedo, const EventCommand.redo()),
          ],
        ],
      ),
    );
  }
}

/// How to begin.
class _NoPicks extends StatelessWidget {
  const _NoPicks();

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.qnColors;
    Widget key(String phase, Color color) => Container(
      constraints: const BoxConstraints(minWidth: 26),
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.1),
        borderRadius: QnRadius.all,
        border: Border.all(color: color.withValues(alpha: 0.4)),
      ),
      child: Text(
        phase,
        textAlign: TextAlign.center,
        style: context.qnText.monoSm.copyWith(
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        spacing: 10,
        children: [
          ExcludeSemantics(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 8,
              children: [key('P', colors.phaseP), key('S', colors.phaseS)],
            ),
          ),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 260),
            child: Text(
              offersAutoPick(context)
                  ? l10n.eventEmptyPicks
                  : l10n.eventEmptyPicksManual,
              textAlign: TextAlign.center,
              style: context.qnText.smMuted,
            ),
          ),
        ],
      ),
    );
  }
}

class _PickTable extends StatelessWidget {
  const _PickTable({
    required this.event,
    required this.rows,
    required this.editable,
    required this.maxHeight,
  });

  final EventView event;
  final List<PickRow> rows;
  final bool editable;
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
    final busy = event.pending == null ? null : l10n.eventsBusy;
    return EventTable(
      maxHeight: maxHeight,
      count: rows.length,
      columns: [
        EventColumn.fill(l10n.eventColStation, sample: 'NACB Z'),
        EventColumn(l10n.eventColPhase, sample: 'P'),
        EventColumn(l10n.eventColTime, sample: '00:00:00.000'),
        EventColumn.control(l10n.eventColPolarity, width: 32),
        EventColumn.control(l10n.eventColWeight, width: 32),
        EventColumn(
          l10n.eventColResidual,
          sample: signed(-0.12, 2),
          align: ColumnAlign.end,
        ),
        if (editable) const EventColumn.control('', width: 32),
      ],
      row: (context, index) {
        final (:pick, code: _, component: _, :residual) = rows[index];
        final PickItem(:id, :polarity, :weight) = pick;
        final known = PickPhase.tryParse(pick.phase) != null;
        VoidCallback? edit(EventCommand command) =>
            busy == null && known ? () => actions.command(command) : null;
        final glyph = Text(
          polarity.glyph,
          style: polarity == Polarity.unknown
              ? TextStyle(color: colors.mutedForeground)
              : null,
        );
        return (
          selected: selected == id,
          onTap: () =>
              focusPick(workspace, id: id, nslc: pick.nslc, time: pick.time),
          hint: pick.isManual
              ? pick.nslc
              : '${pick.nslc} · ${l10n.inspectorPickAuto} '
                    '(${formatPickMethod(l10n, pick.method)} '
                    '${probabilityText(pick.probability)})',
          cells: [
            StationCell(pick.nslc),
            PhaseCell(pick.phase),
            Text(clockMs(pick.time, offset)),
            if (editable)
              CellButton(
                label: l10n.eventPolarityCycle(value: polarity.glyph),
                reason: busy,
                onPressed: edit(EventCommand.setPolarity(id, polarity.next)),
                child: glyph,
              )
            else
              glyph,
            if (editable)
              CellButton(
                label: l10n.eventWeightCycle(value: weight),
                reason: busy,
                onPressed: edit(EventCommand.setWeight(id, nextWeight(weight))),
                child: Text('$weight'),
              )
            else
              Text('$weight'),
            StaleDim(
              stale: residual != null && event.originStale,
              // Ten seconds and more, of a wrong pick, are drawn smaller.
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  signed(residual, 2),
                  style: residual == null ? TextStyle(color: colors.dim) : null,
                ),
              ),
            ),
            if (editable)
              CellButton(
                label: l10n.inspectorPickDelete,
                reason: busy,
                onPressed: edit(EventCommand.deletePick(id)),
                child: Icon(
                  Icons.close,
                  size: context.qnDensity.fontSm + 2,
                  color: colors.mutedForeground,
                ),
              ),
          ],
        );
      },
    );
  }
}
