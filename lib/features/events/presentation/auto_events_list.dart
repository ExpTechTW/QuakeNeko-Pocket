/// The monitor's events, newest first.
library;

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/display/monitor_format.dart';
import 'package:quakeneko_pocket/core/engine/engine_commands.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/engine/model/monitor.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/engine/session/engine_session.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/auto_seen.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/events/domain/event_summary.dart';
import 'package:quakeneko_pocket/features/events/presentation/event_parts.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Sends a monitor command. A refusal is logged: the engine shows a failed
/// monitor in its own state.
Future<void> sendMonitorCommand(
  EngineWindow window,
  MonitorCommand command,
) async {
  try {
    await window.monitor(command.toJson());
  } catch (error, stackTrace) {
    Log.handle(error, stackTrace, 'monitor command ${command.type} failed');
  }
}

/// Opens [item] and shows it on the map, as a tap on its row does. The waves
/// follow once the engine has answered.
void openAutoEvent(
  AutoEventItem item, {
  required EventActions events,
  required WorkspaceController workspace,
}) {
  events.open(OpenAction.autoEvent(item.id));
  workspace.focusMap((lat: item.origin.lat, lon: item.origin.lon));
}

/// The automatic events as slivers: the monitor's state, then the rows.
///
/// It lives only while its group is shown. The unread dots compare with what
/// had been seen before it opened, and everything it lists counts as seen.
class AutoEventSlivers extends StatefulWidget {
  /// The list. [onReview] hands the open event to the review desk.
  const AutoEventSlivers({required this.onReview, super.key});

  /// See [OnReviewEvent].
  final OnReviewEvent onReview;

  @override
  State<AutoEventSlivers> createState() => _AutoEventSliversState();
}

class _AutoEventSliversState extends State<AutoEventSlivers> {
  late final EngineSession _session = context.read<EngineSession>();
  late final WorkspaceController _workspace = context
      .read<WorkspaceController>();

  /// What had been seen when the list opened.
  late final AutoSeen _baseline;
  bool _onTop = false;

  @override
  void initState() {
    super.initState();
    _baseline = _workspace.state.autoSeen;
    _session.autoEvents.addListener(_markSeen);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // A full-screen page over this one hides the list without taking it down.
    final onTop = ModalRoute.isCurrentOf(context) ?? true;
    if (onTop && !_onTop) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _markSeen());
    }
    _onTop = onTop;
  }

  @override
  void dispose() {
    _session.autoEvents.removeListener(_markSeen);
    super.dispose();
  }

  void _markSeen() {
    if (mounted && _onTop) _workspace.markAutoSeen(_session.autoEvents.value);
  }

  void _open(AutoEventItem item) => openAutoEvent(
    item,
    events: context.read<EventActions>(),
    workspace: _workspace,
  );

  void _share(AutoEventItem item, {required bool opened}) {
    if (!opened) {
      context.read<EventActions>().open(OpenAction.autoEvent(item.id));
    }
    _workspace.openModal(
      WorkspaceModal.shareReport(waitAutoId: opened ? null : item.id),
    );
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge([
      _session.autoEvents,
      _session.event,
      _session.savedEvents,
      _session.monitor,
      context.read<ConfigMirror>().general,
    ]),
    builder: (context, _) {
      final l10n = AppLocalizations.of(context);
      final items = _session.autoEvents.value;
      final opened = _session.event.value?.autoId;
      final reviewed = reviewedAutoIds(_session.savedEvents.value);
      final offset = zoneOffsetOf(context);
      return SliverMainAxisGroup(
        slivers: [
          PinnedHeaderSliver(child: _MonitorLine(_session.monitor.value)),
          if (items.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: _empty(l10n, _session.monitor.value?.state),
            )
          else
            SliverList.builder(
              itemCount: items.length,
              findChildIndexCallback: (key) {
                final index = items.indexWhere(
                  (item) => ValueKey(item.id) == key,
                );
                return index < 0 ? null : index;
              },
              itemBuilder: (context, index) {
                final item = items[index];
                final isOpen = item.id == opened;
                return AutoEventRow(
                  key: ValueKey(item.id),
                  item: item,
                  offsetSeconds: offset,
                  unread: isUnread(item, _baseline),
                  opened: isOpen,
                  reviewed: reviewed.contains(item.id),
                  onOpen: () => _open(item),
                  onReview: () => reviewOpenEvent(context, widget.onReview),
                  onShare: () => _share(item, opened: isOpen),
                  onDelete: () =>
                      _workspace.openModal(WorkspaceModal.deleteAuto(item.id)),
                );
              },
            ),
        ],
      );
    },
  );

  Widget _empty(AppLocalizations l10n, MonitorState? state) {
    if (monitorActive(state)) return QnEmptyState(message: l10n.monitorNone);
    return QnEmptyState(
      message: '${l10n.monitorNone}\n${l10n.monitorNoneHint}',
      actionLabel: l10n.monitorStart,
      onAction: () => unawaited(
        sendMonitorCommand(
          context.read<WindowScope>().window,
          const MonitorCommand.start(),
        ),
      ),
    );
  }
}

/// The monitor's state over its events, with its failure in words.
class _MonitorLine extends StatelessWidget {
  const _MonitorLine(this.monitor);

  final MonitorView? monitor;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.qnColors;
    final text = context.qnText;
    final state = monitor?.state;
    final failed = state == MonitorState.error;
    final failure = failed ? monitor?.error?.trim() ?? '' : '';
    return ListHeader(
      children: [
        StatusLight(monitorColor(colors, state)),
        Text(
          monitorStateText(l10n, state) ?? dash,
          maxLines: 1,
          style: failed ? text.sm.copyWith(color: colors.danger) : text.smMuted,
        ),
        if (failure.isNotEmpty)
          Expanded(
            child: Text(
              failure,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: text.sm.copyWith(color: colors.danger),
            ),
          ),
        if (monitor?.replay != null)
          Text(
            l10n.monitorReplay,
            maxLines: 1,
            style: text.sm.copyWith(color: colors.accent),
          ),
      ],
    );
  }
}

/// One automatic event.
///
/// The desktop's share and delete buttons are one menu here, on the button at
/// the end and on a long press: two targets a finger can hit would leave the
/// time and the status no room.
class AutoEventRow extends StatelessWidget {
  /// The row of [item].
  const AutoEventRow({
    required this.item,
    required this.offsetSeconds,
    required this.unread,
    required this.opened,
    required this.reviewed,
    required this.onOpen,
    required this.onReview,
    required this.onShare,
    required this.onDelete,
    super.key,
  });

  /// What the monitor says about it.
  final AutoEventItem item;

  /// The display zone.
  final int offsetSeconds;

  /// Whether it arrived or changed since the list was last shown.
  final bool unread;

  /// Whether it is the event the workspace has open.
  final bool opened;

  /// Whether a saved event was reviewed from it.
  final bool reviewed;

  /// Opens it.
  final VoidCallback onOpen;

  /// Hands it to the review desk, once it is open.
  final VoidCallback onReview;

  /// Shares its report as an image.
  final VoidCallback onShare;

  /// Asks before deleting it.
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Opacity(
      opacity: item.status == AutoEventStatus.withdrawn ? 0.5 : 1,
      child: QnMenu(
        semanticLabel: l10n.a11yMore,
        entries: (context, _) => [
          QnMenuItem(
            label: l10n.shareButton,
            icon: Icons.share_outlined,
            onPressed: onShare,
          ),
          QnMenuItem(
            label: l10n.monitorDelete,
            icon: Icons.delete_outline,
            destructive: true,
            onPressed: onDelete,
          ),
        ],
        anchor: (context, menu) => EventRow(
          selected: opened,
          onOpen: onOpen,
          onReview: onReview,
          onLongPress: menu.open,
          child: Row(
            children: [
              Expanded(child: _content(context, l10n)),
              QnButton.icon(
                icon: Icons.more_vert,
                tooltip: l10n.a11yMore,
                expanded: menu.isOpen,
                onPressed: () => menu.isOpen ? menu.close() : menu.open(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _content(BuildContext context, AppLocalizations l10n) {
    final text = context.qnText;
    final quality = switch (item.origin.quality) {
      final quality? when quality.isNotEmpty => quality,
      _ => dash,
    };
    final depth = autoDepthText(item.origin.depthKm);
    return Stack(
      clipBehavior: Clip.none,
      children: [
        if (unread)
          PositionedDirectional(
            start: -8,
            top: 7,
            child: QnDot(semanticLabel: l10n.monitorUnread),
          ),
        Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 2,
          children: [
            LayoutBuilder(
              builder: (context, constraints) => EventRowLine(
                magnitude: magnitudeBadge(item.magnitude),
                lowerBound: item.magnitude?.lowerBound ?? false,
                warnings: item.magnitude?.warnings ?? const [],
                time: originStamp(item.origin.time, offsetSeconds),
                trailing: [
                  if (reviewed)
                    _reviewed(l10n, words: constraints.maxWidth >= 340),
                  AutoStatusTag(item),
                ],
              ),
            ),
            Row(
              spacing: 6,
              children: [
                Expanded(
                  child: Text(
                    placeText(item),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: text.sm,
                  ),
                ),
                Text(
                  '$depth  $quality  ${picksText(item)}',
                  maxLines: 1,
                  softWrap: false,
                  semanticsLabel: [
                    '${l10n.monitorDepth} $depth',
                    '${l10n.monitorQuality} $quality',
                    l10n.monitorPicksTip(
                      picks: item.picks,
                      stations: item.stations,
                    ),
                  ].join('. '),
                  style: text.monoSmMuted,
                ),
              ],
            ),
          ],
        ),
      ],
    );
  }

  /// The mark of a reviewed event. In a narrow column the check stands alone,
  /// so that the time stays whole.
  Widget _reviewed(AppLocalizations l10n, {required bool words}) => Semantics(
    label: l10n.liveEventsReviewedTip,
    excludeSemantics: true,
    child: words
        ? QnChip(label: l10n.liveEventsReviewed, level: StatusLevel.ok)
        : const StatusIcon(StatusLevel.ok),
  );
}
