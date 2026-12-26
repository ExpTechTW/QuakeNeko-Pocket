/// The events in the event folder.
library;

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/monitor_format.dart';
import 'package:quakeneko_pocket/core/engine/model/catalog.dart';
import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/engine/session/engine_session.dart';
import 'package:quakeneko_pocket/core/window/event_actions.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/events/domain/event_summary.dart';
import 'package:quakeneko_pocket/features/events/presentation/event_parts.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Asks once for the saved list when it has not arrived.
///
/// The engine sends it at its start; this is for a window that was not there.
class AskSavedEvents extends StatefulWidget {
  /// Asks when it is first built, around [child].
  const AskSavedEvents({required this.child, super.key});

  /// What needs the list.
  final Widget child;

  @override
  State<AskSavedEvents> createState() => _AskSavedEventsState();
}

class _AskSavedEventsState extends State<AskSavedEvents> {
  @override
  void initState() {
    super.initState();
    if (context.read<EngineSession>().savedEvents.value == null) {
      context.read<EventActions>().command(
        const EventCommand.listSavedEvents(),
      );
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}

/// The saved events as slivers: a bar with refresh, then the rows.
///
/// The desktop writes the folder's path in the bar and opens it. An app's own
/// folder on a phone has no path a user could follow, so the bar names the list
/// instead.
class SavedEventSlivers extends StatelessWidget {
  /// The list. [onReview] hands the open event to the review desk.
  const SavedEventSlivers({required this.onReview, super.key});

  /// See [OnReviewEvent].
  final OnReviewEvent onReview;

  @override
  Widget build(BuildContext context) {
    final session = context.read<EngineSession>();
    return ListenableBuilder(
      listenable: Listenable.merge([
        session.savedEvents,
        session.event,
        context.read<ConfigMirror>().general,
      ]),
      builder: (context, _) {
        final l10n = AppLocalizations.of(context);
        final saved = session.savedEvents.value;
        final items = saved?.items ?? const <SavedEvent>[];
        return SliverMainAxisGroup(
          slivers: [
            PinnedHeaderSliver(
              child: ListHeader(
                children: [
                  Expanded(
                    child: Text(
                      l10n.eventsSaved,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: context.qnText.smMuted,
                    ),
                  ),
                  const SavedRefreshButton(),
                ],
              ),
            ),
            if (items.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: SavedEmptyState(saved),
              )
            else
              SliverList.builder(
                itemCount: items.length,
                itemBuilder: (context, index) =>
                    SavedRow(items[index], onReview: onReview),
              ),
          ],
        );
      },
    );
  }
}

/// Reads the event folder again.
class SavedRefreshButton extends StatelessWidget {
  /// The button.
  const SavedRefreshButton({super.key});

  @override
  Widget build(BuildContext context) => QnButton.icon(
    icon: Icons.refresh,
    tooltip: AppLocalizations.of(context).eventsSavedRefresh,
    onPressed: () => context.read<EventActions>().command(
      const EventCommand.listSavedEvents(),
    ),
  );
}

/// That there is no saved event, or that the folder is being read.
class SavedEmptyState extends StatelessWidget {
  /// For [saved], null before it arrived.
  const SavedEmptyState(this.saved, {super.key});

  /// The list.
  final SavedEventsView? saved;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return saved == null
        ? QnEmptyState(message: l10n.eventsSavedLoading, busy: true)
        : QnEmptyState(message: l10n.eventsSavedNone);
  }
}

/// One saved event. A tap opens it, and the map looks at its epicentre when it
/// has one.
class SavedRow extends StatelessWidget {
  /// The row of [item]. Without [onReview], Enter does what a tap does.
  const SavedRow(this.item, {this.onReview, super.key});

  /// The file.
  final SavedEvent item;

  /// See [OnReviewEvent].
  final OnReviewEvent? onReview;

  @override
  Widget build(BuildContext context) {
    final text = context.qnText;
    final onReview = this.onReview;
    return EventRow(
      selected: isOpenFile(item, context.read<EngineSession>().event.value),
      onOpen: () {
        context.read<EventActions>().open(OpenAction.savedEvent(item.path));
        context.read<WorkspaceController>().focusMap(savedEpicentre(item));
      },
      onReview: onReview == null
          ? null
          : () => reviewOpenEvent(context, onReview),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 2,
        children: [
          EventRowLine(
            magnitude: magnitudeLabel(item.magnitude, item.magType),
            time: originStamp(item.time, zoneOffsetOf(context)),
            trailing: [
              Text(
                AppLocalizations.of(context).eventsSavedPicks(n: item.nPicks),
                maxLines: 1,
                style: text.smMuted,
              ),
            ],
          ),
          Text(
            item.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: text.monoSm,
          ),
        ],
      ),
    );
  }
}
