import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/display/event_panel.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/event_table.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/focus_pick.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/parts.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// The arrivals the location was made from, the nearest first. One it did not
/// use is muted. A tap shows its pick in the waves.
class ArrivalsTable extends StatelessWidget {
  /// The arrivals of [event].
  const ArrivalsTable({
    required this.event,
    required this.maxHeight,
    super.key,
  });

  /// The current event.
  final EventView event;

  /// How tall it may get.
  final double maxHeight;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final rows = arrivalRows(event);
    if (rows.isEmpty) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 20),
        child: Text(
          l10n.eventLocateFirst,
          textAlign: TextAlign.center,
          style: context.qnText.smMuted,
        ),
      );
    }
    final muted = context.qnColors.mutedForeground;
    final workspace = context.read<WorkspaceController>();
    final offset = context.select<ConfigMirror, int>(
      (config) => config.general.value.timezone.offsetSeconds,
    );
    return StaleDim(
      stale: event.originStale,
      child: EventTable(
        maxHeight: maxHeight,
        count: rows.length,
        columns: [
          EventColumn.fill(l10n.eventColStation, sample: 'NACB Z'),
          EventColumn(l10n.eventColPhase, sample: 'P'),
          EventColumn(l10n.eventColTime, sample: '00:00:00.000'),
          for (final (label, sample) in [
            (l10n.eventColDistance, '000.0'),
            (l10n.eventColAzimuth, '000'),
            (l10n.eventColResidual, signed(-0.12, 2)),
            (l10n.eventColWeight, '0.00'),
          ])
            EventColumn(label, sample: sample, align: ColumnAlign.end),
        ],
        row: (context, index) {
          final (:arrival, code: _, component: _, :time) = rows[index];
          final style = arrival.used ? null : TextStyle(color: muted);
          return (
            selected: false,
            hint: arrival.nslc,
            onTap: () => _focus(workspace, arrival, time),
            cells: [
              StationCell(arrival.nslc),
              PhaseCell(arrival.phase ?? '', used: arrival.used),
              for (final value in [
                clockMs(time, offset),
                fixed(arrival.distanceKm, 1),
                fixed(arrival.azimuth, 0),
                signed(arrival.residual, 2),
                fixed(arrival.weight, 2),
              ])
                Text(value, style: style),
            ],
          );
        },
      ),
    );
  }

  void _focus(
    WorkspaceController workspace,
    ArrivalView arrival,
    double? time,
  ) {
    for (final pick in event.picks) {
      if (pick.phase == arrival.phase &&
          stationKey(pick.nslc) == stationKey(arrival.nslc)) {
        focusPick(workspace, id: pick.id, nslc: pick.nslc, time: pick.time);
        return;
      }
    }
    if (time != null) {
      focusPick(workspace, id: null, nslc: arrival.nslc, time: time);
    }
  }
}
