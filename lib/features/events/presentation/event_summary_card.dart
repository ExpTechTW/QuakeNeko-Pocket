/// The bottom of the event column: the event that is open, in short.
library;

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/display/event_panel.dart';
import 'package:quakeneko_pocket/core/display/monitor_format.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/engine/session/engine_session.dart';
import 'package:quakeneko_pocket/core/window/event_actions.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/features/events/domain/event_summary.dart';
import 'package:quakeneko_pocket/features/events/presentation/event_menu.dart';
import 'package:quakeneko_pocket/features/events/presentation/event_parts.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/event/magnitude_warning.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Magnitude, status, time, place, depth, quality and picks of [event], and the
/// ways on from here.
///
/// Read-only: editing is the review desk's. The desktop has the review and the
/// details button on a line of their own; here they share the line of the
/// figures, since on a phone every line is one row less of the list above.
class EventSummaryCard extends StatelessWidget {
  /// The card of [event].
  const EventSummaryCard({
    required this.event,
    required this.details,
    required this.onDetails,
    required this.onReview,
    required this.onOpenSaved,
    this.onExport,
    super.key,
  });

  /// The open event.
  final EventView event;

  /// Whether its cards are unfolded.
  final bool details;

  /// Unfolds or folds them.
  final ValueChanged<bool> onDetails;

  /// See [OnReviewEvent].
  final OnReviewEvent onReview;

  /// Shows the saved list.
  final VoidCallback onOpenSaved;

  /// See [LiveEventMenu.onExport].
  final OnExportEvent? onExport;

  @override
  Widget build(BuildContext context) {
    final session = context.read<EngineSession>();
    final config = context.read<ConfigMirror>();
    final workspace = context.read<WorkspaceController>();
    return ListenableBuilder(
      listenable: Listenable.merge([
        session.autoEvents,
        config.general,
        config.velocityModels,
        workspace.slice(
          (state) => state.savedRows != null || state.savedWindow != null,
        ),
      ]),
      builder: (context, _) {
        final l10n = AppLocalizations.of(context);
        final page = workspace.state;
        return Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(10, 2, 4, 4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 2,
            children: [
              ..._lines(
                context,
                l10n,
                EventSummary.of(event, session.autoEvents.value),
                canExit:
                    page.savedRows != null ||
                    page.savedWindow != null ||
                    hasNamedEvent(event),
              ),
              if (messageText(
                    l10n,
                    event.message,
                    models: config.velocityModels.value,
                  )
                  case final message?)
                Text(
                  message,
                  style: isFailure(event.message!.key)
                      ? context.qnText.sm.copyWith(
                          color: context.qnColors.danger,
                        )
                      : context.qnText.sm,
                ),
            ],
          ),
        );
      },
    );
  }

  List<Widget> _lines(
    BuildContext context,
    AppLocalizations l10n,
    EventSummary summary, {
    required bool canExit,
  }) {
    final text = context.qnText;
    return [
      Row(
        spacing: 6,
        children: [
          Text(
            summary.magnitude,
            maxLines: 1,
            softWrap: false,
            semanticsLabel: summary.magnitudeLowerBound
                ? '${summary.magnitude}. ${l10n.eventMagLowerBound}'
                : null,
            style: text.monoFigure,
          ),
          if (summary.magnitudeWarnings.isNotEmpty)
            MagnitudeWarning(summary.magnitudeWarnings),
          Expanded(
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: switch ((summary.row, summary.source)) {
                (final row?, _) => AutoStatusTag(row),
                (_, final source?) when source != EventGroup.auto => QnChip(
                  label: groupLabel(l10n, source),
                ),
                _ => null,
              },
            ),
          ),
          LiveEventMenu(
            event: event,
            onReview: () => onReview(event),
            onOpenSaved: onOpenSaved,
            onExport: onExport,
          ),
          if (canExit)
            QnButton.icon(
              icon: Icons.close,
              tooltip: l10n.eventpanelExitTip,
              onPressed: () => context.read<EventActions>().returnToLive(),
            ),
        ],
      ),
      Row(
        spacing: 6,
        children: [
          Text(
            originStamp(summary.time, zoneOffsetOf(context)),
            maxLines: 1,
            style: text.monoSmMuted,
          ),
          Expanded(
            child: Text(
              summary.place,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: text.sm,
            ),
          ),
        ],
      ),
      Row(
        spacing: 2,
        children: [
          Expanded(
            child: Text(
              [
                depthText(
                  l10n,
                  summary.depthKm,
                  depthFixed: summary.depthFixed,
                  source: summary.depthSource,
                  digits: 1,
                ),
                summary.quality ?? dash,
                '${countText(summary.picks)}/${countText(summary.stations)}',
              ].join(' · '),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: text.monoSmMuted,
            ),
          ),
          QnButton(
            label: l10n.liveEventsReview,
            tooltip: l10n.liveEventsReviewTip,
            variant: QnButtonVariant.primary,
            onPressed: () => onReview(event),
          ),
          QnButton(
            label: l10n.liveEventsDetails,
            icon: details ? Icons.expand_more : Icons.chevron_right,
            variant: QnButtonVariant.ghost,
            expanded: details,
            onPressed: () => onDetails(!details),
          ),
        ],
      ),
    ];
  }
}
