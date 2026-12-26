/// The review desk's event lists: what the loaded data holds, the catalogue and
/// the event folder.
library;

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/event_list.dart';
import 'package:quakeneko_pocket/core/display/monitor_format.dart';
import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/engine/model/history.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/engine/session/engine_session.dart';
import 'package:quakeneko_pocket/core/window/event_actions.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/features/events/presentation/catalog_list.dart';
import 'package:quakeneko_pocket/features/events/presentation/event_parts.dart';
import 'package:quakeneko_pocket/features/events/presentation/saved_events_list.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// The events found in the loaded data, then the catalogue and the saved ones,
/// both folded until the user opens them.
///
/// Its height is its content's, so it can stand in a scrolling inspector; a
/// long list scrolls inside a part of the screen of its own.
class DeskEventLists extends StatefulWidget {
  /// The three lists.
  const DeskEventLists({required this.onPickTime, super.key});

  /// See [CatalogRow.onPickTime].
  final void Function(double t0, double t1) onPickTime;

  @override
  State<DeskEventLists> createState() => _DeskEventListsState();
}

class _DeskEventListsState extends State<DeskEventLists> {
  bool _catalogOpen = false;
  bool _savedOpen = false;

  @override
  Widget build(BuildContext context) {
    final session = context.read<EngineSession>();
    return AskSavedEvents(
      child: ListenableBuilder(
        listenable: Listenable.merge([
          session.event,
          session.mseed,
          session.history,
          session.catalog,
          session.savedEvents,
          context.read<ConfigMirror>().general,
        ]),
        builder: (context, _) {
          final l10n = AppLocalizations.of(context);
          final event = session.event.value;
          final detected = event == null
              ? const <EventListRow>[]
              : locatedEventRows(event);
          final catalog = session.catalog.value;
          final saved = session.savedEvents.value;
          final earthquakes = catalog?.items ?? const [];
          final files = saved?.items ?? const [];
          String? count(int n) => n == 0 ? null : '$n';
          return Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              QnSectionHeader(
                title: l10n.eventsDetected,
                count: detected.isEmpty
                    ? null
                    : l10n.eventsMultiCount(n: detected.length),
              ),
              _Rows(
                length: detected.length,
                empty: QnEmptyState(message: l10n.eventsDetectedNone),
                builder: (context, index) =>
                    _DetectedRow(detected[index], busy: event?.pending != null),
              ),
              QnSectionHeader(
                title: l10n.eventsCatalog,
                count: count(earthquakes.length),
                open: _catalogOpen,
                onToggle: () => setState(() => _catalogOpen = !_catalogOpen),
                actions: const [CatalogRefreshButton()],
              ),
              if (_catalogOpen) ...[
                Padding(
                  padding: const EdgeInsetsDirectional.fromSTEB(10, 4, 10, 0),
                  child: Text(
                    l10n.catalogSource,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.qnText.microMuted,
                  ),
                ),
                CatalogStatus(catalog),
                _Rows(
                  length: earthquakes.length,
                  empty: isEmptyCatalog(catalog)
                      ? QnEmptyState(message: l10n.catalogNone)
                      : null,
                  builder: (context, index) => CatalogRow(
                    earthquakes[index],
                    onPickTime: widget.onPickTime,
                  ),
                ),
              ],
              QnSectionHeader(
                title: l10n.eventsSaved,
                count: count(files.length),
                open: _savedOpen,
                onToggle: () => setState(() => _savedOpen = !_savedOpen),
                actions: const [SavedRefreshButton()],
              ),
              if (_savedOpen)
                _Rows(
                  length: files.length,
                  empty: SavedEmptyState(saved),
                  builder: (context, index) => SavedRow(files[index]),
                ),
            ],
          );
        },
      ),
    );
  }
}

/// Rows as tall as they are, up to a part of the screen, then scrolling.
class _Rows extends StatelessWidget {
  const _Rows({
    required this.length,
    required this.builder,
    required this.empty,
  });

  final int length;
  final IndexedWidgetBuilder builder;
  final Widget? empty;

  @override
  Widget build(BuildContext context) => length == 0
      ? empty ?? const SizedBox.shrink()
      : ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: MediaQuery.sizeOf(context).height * 0.4,
          ),
          child: ListView.builder(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            itemCount: length,
            itemBuilder: builder,
          ),
        );
}

/// An event located in the loaded data. A tap makes it the current one, shows
/// its waves, and has the map look at its epicentre.
class _DetectedRow extends StatelessWidget {
  const _DetectedRow(this.row, {required this.busy});

  final EventListRow row;
  final bool busy;

  void _select(BuildContext context) {
    final session = context.read<EngineSession>();
    if (!row.current) {
      context.read<EventActions>().command(EventCommand.selectEvent(row.id));
    }
    final workspace = context.read<WorkspaceController>();
    final bounds = switch ((session.history.value, session.mseed.value)) {
      (HistoryView(state: HistoryState.ready, :final t0?, :final t1?), _) => (
        t0: t0,
        t1: t1,
      ),
      (_, final files?) => (t0: files.t0, t1: files.t1),
      _ => null,
    };
    if (eventFocusWindow(row.time, bounds) case (:final t0, :final t1)) {
      workspace.enterEventWindow(FixedWindow(t0, t1));
    }
    workspace
      ..setEventPanel(collapsed: false)
      ..focusMap(row.epicentre);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = context.qnText;
    return EventRow(
      selected: row.current,
      onOpen: busy ? null : () => _select(context),
      reason: busy ? l10n.eventsBusy : null,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 2,
        children: [
          EventRowLine(
            leading: QnCount(row.label),
            magnitude: row.magnitude,
            lowerBound: row.magnitudeLowerBound,
            warnings: row.magnitudeWarnings,
            time: originStamp(row.time, zoneOffsetOf(context)),
            trailing: [Text(row.quality, style: text.monoSmMuted)],
          ),
          Row(
            spacing: 6,
            children: [
              Expanded(
                child: Text(
                  [
                    if (row.epicentre case (:final lat, :final lon))
                      latLonText(lat, lon),
                    row.depth(l10n),
                  ].join(' · '),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: text.monoMicroMuted,
                ),
              ),
              Text(
                '${row.event.nPicks}/${row.event.nStations}',
                maxLines: 1,
                style: text.monoMicroMuted,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
