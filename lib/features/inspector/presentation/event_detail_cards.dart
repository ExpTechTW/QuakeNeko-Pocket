import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/session/engine_session.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/arrivals_table.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/magnitude_card.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/mechanism_card.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/origin_card.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/origin_details_card.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/picks_view.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/waveform_fit_card.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/event/event_state_chip.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Everything known about the open event, for the monitor wall: an overview,
/// its picks and its arrivals.
///
/// It is as tall as its content, and scrolls with the page it stands in. It
/// reads the event from the window's session, and draws nothing without one.
class EventDetailCards extends StatelessWidget {
  /// The cards, [readOnly] unless a desk shows them.
  const EventDetailCards({this.readOnly = true, super.key});

  /// Whether the picks cannot be edited. On the monitor wall they never can.
  final bool readOnly;

  @override
  Widget build(BuildContext context) {
    final event = context.select<EngineSession, EventView?>(
      (session) => session.state.event,
    );
    if (event == null) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final tableHeight = MediaQuery.sizeOf(context).height * 0.5;
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 4, 8, 8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 8,
        children: [
          _Card(
            title: l10n.eventpanelTabOverview,
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 8,
                children: [
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: EventStateChip(event),
                  ),
                  if (event.origin != null) OriginCard(event: event),
                  MagnitudeCard(event),
                  FocalMechanismCard(event),
                  WaveformFitCard(event),
                  if (event.origin != null) OriginDetailsCard(event),
                ],
              ),
            ),
          ),
          _Card(
            title: l10n.eventpanelTabPicks,
            count: event.picks.length,
            child: PicksView(
              event: event,
              maxHeight: tableHeight,
              readOnly: readOnly,
            ),
          ),
          _Card(
            title: l10n.eventpanelTabArrivals,
            count: event.origin?.arrivals.length ?? 0,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: ArrivalsTable(event: event, maxHeight: tableHeight),
            ),
          ),
        ],
      ),
    );
  }
}

class _Card extends StatelessWidget {
  const _Card({required this.title, required this.child, this.count});

  final String title;
  final int? count;
  final Widget child;

  @override
  Widget build(BuildContext context) => QnCard(
    padding: EdgeInsets.zero,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        QnSectionHeader(title: title, count: count?.toString()),
        child,
      ],
    ),
  );
}
