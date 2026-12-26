/// The events of the desk's workspace, as a list to step through.
library;

import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/display/event_list.dart';
import 'package:quakeneko_pocket/core/display/monitor_format.dart';
import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/engine/model/history.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/engine/session/engine_session.dart';
import 'package:quakeneko_pocket/core/window/event_actions.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/event/magnitude_warning.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// The workspace's events above the catalogue list of the inspector. Draws
/// nothing while there is one event and no pick outside it.
///
/// A tap opens the event and moves the waves to it. What the desktop shows on
/// a row under the pointer is in the row's menu, which a long press opens too.
class WorkspaceEvents extends StatelessWidget {
  /// The list of the desk above it, its rows at most [maxHeight] tall.
  const WorkspaceEvents({required this.maxHeight, super.key});

  /// The room for the rows before they scroll.
  final double maxHeight;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: context.read<EngineSession>().event,
    builder: (context, event, _) {
      if (event == null) return const SizedBox.shrink();
      final rows = eventListRows(event);
      final loose = math.max(
        event.unassociated,
        unassociatedPicks(event).length,
      );
      if (rows.length < 2 && loose == 0) return const SizedBox.shrink();
      return _List(
        rows: rows,
        busy: event.pending == null
            ? null
            : AppLocalizations.of(context).eventsBusy,
        maxHeight: maxHeight,
      );
    },
  );
}

/// The loaded range, which a window around an event stays inside. A finished
/// fetch counts before the files.
({double t0, double t1})? _loadedRange(EngineSession session) {
  final history = session.state.history;
  if (history?.state == HistoryState.ready) {
    if ((history?.t0, history?.t1) case (final t0?, final t1?)) {
      return (t0: t0, t1: t1);
    }
  }
  final files = session.state.mseed;
  return files == null ? null : (t0: files.t0, t1: files.t1);
}

void _showWaves(BuildContext context, EventListRow row) {
  final window = eventFocusWindow(
    row.time,
    _loadedRange(context.read<EngineSession>()),
  );
  if (window == null) return;
  context.read<WorkspaceController>().enterEventWindow(
    FixedWindow(window.t0, window.t1),
  );
}

void _open(BuildContext context, EventListRow row) {
  if (!row.current) {
    context.read<EventActions>().command(EventCommand.selectEvent(row.id));
  }
  _showWaves(context, row);
}

class _List extends StatelessWidget {
  const _List({
    required this.rows,
    required this.busy,
    required this.maxHeight,
  });

  final List<EventListRow> rows;

  /// Why no event can be opened or removed now.
  final String? busy;
  final double maxHeight;

  /// Opens the event [delta] rows on, round the end of the list.
  void _step(BuildContext context, int delta) {
    final at = math.max(0, rows.indexWhere((row) => row.current));
    _open(context, rows[(at + delta) % rows.length]);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final events = context.read<EventActions>();
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        QnBar(
          padding: const EdgeInsets.only(left: 8),
          children: [
            Expanded(
              child: Text(
                l10n.eventsListSummary(events: rows.length),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.qnText.monoSmMuted,
              ),
            ),
            if (rows.length > 1) ...[
              QnButton.icon(
                icon: Icons.chevron_left,
                tooltip: l10n.eventsPrevEvent,
                reason: busy,
                onPressed: busy == null ? () => _step(context, -1) : null,
              ),
              QnButton.icon(
                icon: Icons.chevron_right,
                tooltip: l10n.eventsNextEvent,
                reason: busy,
                onPressed: busy == null ? () => _step(context, 1) : null,
              ),
            ],
            QnButton.icon(
              icon: Icons.add,
              tooltip: l10n.eventpanelNew,
              onPressed: () => events.command(const EventCommand.newEvent()),
            ),
            QnMenuButton.icon(
              icon: Icons.more_horiz,
              tooltip: l10n.eventsMenu,
              entries: (context) => [
                QnMenuItem(
                  label: l10n.eventsClear,
                  destructive: true,
                  onPressed: () =>
                      events.run(const ConfirmAction.clearWorkspace()),
                ),
              ],
            ),
          ],
        ),
        ConstrainedBox(
          constraints: BoxConstraints(maxHeight: maxHeight),
          child: ListView.builder(
            shrinkWrap: true,
            padding: EdgeInsets.zero,
            itemCount: rows.length,
            itemBuilder: (context, index) => _Row(
              row: rows[index],
              busy: busy,
              key: ValueKey(rows[index].id),
            ),
          ),
        ),
      ],
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.row, required this.busy, super.key});

  final EventListRow row;
  final String? busy;

  List<QnMenuEntry> _menu(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final events = context.read<EventActions>();
    final workspace = context.read<WorkspaceController>();
    VoidCallback? remove({required bool keepPicks}) => busy == null
        ? () => events.run(
            ConfirmAction.removeEvent(id: row.id, keepPicks: keepPicks),
          )
        : null;
    return [
      if (row.time != null)
        QnMenuItem(
          label: l10n.eventsFocusWave,
          icon: Icons.center_focus_strong,
          onPressed: () => _showWaves(context, row),
        ),
      if (row.epicentre case final epicentre?)
        QnMenuItem(
          label: l10n.inspectorShowOnMap,
          icon: Icons.place_outlined,
          onPressed: () => workspace.showOnMap(epicentre),
        ),
      if (row.time != null || row.epicentre != null) const QnMenuDivider(),
      if (busy case final busy?) QnMenuHeading(busy),
      QnMenuItem(
        label: l10n.eventsRemoveKeep,
        reason: busy,
        onPressed: remove(keepPicks: true),
      ),
      QnMenuItem(
        label: l10n.eventsRemoveAll,
        icon: Icons.delete_outline,
        destructive: true,
        reason: busy,
        onPressed: remove(keepPicks: false),
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return QnContextMenu(
      semanticLabel: l10n.eventsRowMenu,
      entries: (context, _) => _menu(context),
      child: QnListRow.custom(
        selected: row.current,
        reason: busy,
        onTap: busy == null ? () => _open(context, row) : null,
        child: Row(
          children: [
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 2,
                children: [_Facts(row), _Origin(row)],
              ),
            ),
            QnMenuButton.icon(
              icon: Icons.more_horiz,
              tooltip: l10n.eventsRowMenu,
              entries: _menu,
            ),
          ],
        ),
      ),
    );
  }
}

/// Number, magnitude, time, and the chips on a line of their own when the row
/// is narrow.
class _Facts extends StatelessWidget {
  const _Facts(this.row);

  final EventListRow row;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.qnColors;
    final text = context.qnText;
    final offset = context.select<ConfigMirror, num>(
      (config) => config.general.value.timezone.offsetSeconds,
    );
    final strong = text.monoSm.copyWith(fontWeight: FontWeight.w600);
    return Wrap(
      spacing: 6,
      runSpacing: 2,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 4),
          decoration: BoxDecoration(
            color: row.current ? colors.accent : colors.raised,
            borderRadius: QnRadius.allSmall,
          ),
          child: Text(
            row.label,
            style: text.monoMicro.copyWith(
              fontWeight: FontWeight.w600,
              color: row.current
                  ? colors.accentForeground
                  : colors.mutedForeground,
            ),
          ),
        ),
        Semantics(
          label: row.magnitudeTitle(l10n),
          excludeSemantics: row.magnitudeTitle(l10n) != null,
          child: Text(
            row.magnitude,
            style: row.magnitude == dash
                ? strong.copyWith(color: colors.mutedForeground)
                : strong,
          ),
        ),
        MagnitudeWarning(row.magnitudeWarnings, inControl: true),
        Text(clockText(row.time, offset), style: text.monoSm),
        for (final chip in row.chips) _Chip(chip),
      ],
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip(this.chip);

  final EventChip chip;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final accent = context.qnColors.accent;
    return switch (chip) {
      EventChip.unlocated => QnChip(label: l10n.eventsChipUnlocated),
      EventChip.stale => QnChip(label: l10n.eventsChipStale, color: accent),
      EventChip.dirty => QnChip(
        label: l10n.eventpanelUnsaved,
        icon: Icons.circle,
        color: accent,
      ),
      EventChip.catalog => QnChip(label: l10n.eventsCatalog),
      EventChip.auto => QnChip(label: l10n.eventsAuto),
    };
  }
}

/// Place and depth, the quality letter, picks and stations.
class _Origin extends StatelessWidget {
  const _Origin(this.row);

  final EventListRow row;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final style = context.qnText.monoMicroMuted;
    final depth = row.depth(l10n);
    final epicentre = row.epicentre;
    final event = row.event;
    return Row(
      spacing: 8,
      children: [
        Expanded(
          child: Text(
            epicentre == null
                ? depth
                : '${latLonText(epicentre.lat, epicentre.lon)} · $depth',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: style,
          ),
        ),
        Text(row.quality, style: style),
        Text(
          '${event.nPicks}/${event.nStations}',
          semanticsLabel: l10n.eventsPicksTip(
            picks: event.nPicks,
            stations: event.nStations,
          ),
          style: style,
        ),
      ],
    );
  }
}
