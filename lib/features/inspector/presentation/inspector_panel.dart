import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/event_list.dart';
import 'package:quakeneko_pocket/core/display/event_panel.dart';
import 'package:quakeneko_pocket/core/display/review_layout.dart';
import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/history.dart';
import 'package:quakeneko_pocket/core/engine/model/message.dart';
import 'package:quakeneko_pocket/core/engine/session/engine_session.dart';
import 'package:quakeneko_pocket/core/window/event_actions.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/auto_locate_controller.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/locate_step.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/magnitude_step.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/origin_card.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/parts.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/picks_view.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/event/event_menu.dart';
import 'package:quakeneko_pocket/shared/event/event_message_line.dart';
import 'package:quakeneko_pocket/shared/event/event_state_chip.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Before the engine sent an event: an empty one, so that the column is always
/// there.
final EventView _waiting = EventView.empty.copyWith.prerequisites(
  locate: const MessageView(
    key: 'event.need_picks',
    args: {'picks': '0', 'stations': '0'},
  ),
);

/// The review desk's right column: the current event in four numbered steps,
/// one under another, and the lists of events.
///
/// Each section folds, in the workspace's `eventPanel.open`. A request in
/// `inspectorReveal` scrolls to its section, and stays with it through the job
/// it was made for: results that come in above would push it off a phone.
class InspectorPanel extends StatefulWidget {
  /// The column.
  const InspectorPanel({
    required this.autoLocate,
    required this.events,
    super.key,
  });

  /// Of this window. It outlives the column: see [AutoLocateController].
  final AutoLocateController autoLocate;

  /// The lists of events. It is laid out with a limited height, which it may
  /// leave unused, and scrolls by itself.
  final Widget events;

  @override
  State<InspectorPanel> createState() => _InspectorPanelState();
}

class _InspectorPanelState extends State<InspectorPanel> {
  final ScrollController _scroll = ScrollController();
  final GlobalKey _viewport = GlobalKey();
  final Map<EventSection, GlobalKey> _sections = {
    for (final section in reviewSections) section: GlobalKey(),
  };
  int? _revealed;

  /// The section to stay with, until its job ends or the user scrolls.
  EventSection? _held;

  /// Whether the job of [_held] has been seen to run.
  bool _heldRan = false;

  /// Under this height the lists of events scroll with the steps: pinned to the
  /// bottom they would leave a phone's steps a strip.
  static const double _pinsEventsFrom = 520;

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  /// Scrolls to the section of [reveal] once this frame has drawn it open.
  void _reveal(InspectorReveal reveal) {
    if (reveal.seq == _revealed) return;
    _revealed = reveal.seq;
    _held = reveal.section;
    _heldRan = false;
    _scrollTo(
      reveal.section,
      // Done, so that a column drawn anew does not scroll again.
      then: () => context.read<WorkspaceController>().clearReveal(reveal.seq),
    );
  }

  /// Keeps [_held] in view after a change of the event, whose job is [pending].
  void _hold(String? pending) {
    final held = _held;
    if (held == null) return;
    if (pending != null) {
      _heldRan = true;
    } else if (_heldRan) {
      _held = null;
    }
    if (_heldRan) _scrollTo(held);
  }

  /// Scrolls to [id] once this frame is drawn.
  void _scrollTo(EventSection id, {VoidCallback? then}) {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final section = _sections[id]?.currentContext;
      final viewport = _viewport.currentContext?.findRenderObject();
      if (section?.findRenderObject() case final RenderBox box
          when viewport is RenderBox && _scroll.hasClients) {
        final position = _scroll.position;
        _scroll.jumpTo(
          revealScrollTop(
            scrollTop: position.pixels,
            height: position.viewportDimension,
            scrollHeight: position.maxScrollExtent + position.viewportDimension,
            top:
                box.localToGlobal(Offset.zero, ancestor: viewport).dy +
                position.pixels,
            sectionHeight: box.size.height,
          ),
        );
      }
      then?.call();
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final workspace = context.read<WorkspaceController>();
    final sent = context.select<EngineSession, EventView?>(
      (session) => session.state.event,
    );
    final event = sent ?? _waiting;
    final open = context.select<WorkspaceController, Set<EventSection>>(
      (workspace) => workspace.state.eventPanel.open,
    );
    final reveal = context.select<WorkspaceController, InspectorReveal?>(
      (workspace) => workspace.state.inspectorReveal,
    );
    if (reveal != null) _reveal(reveal);
    _hold(event.pending);
    final rows = eventListRows(event);
    final screen = MediaQuery.sizeOf(context).height;

    Widget section(
      EventSection id,
      String title,
      Widget body, {
      int? count,
      bool numbered = true,
    }) => Column(
      key: _sections[id],
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        QnSectionHeader(
          title: title,
          number: numbered ? sectionNumber(id) : null,
          count: count?.toString(),
          open: open.contains(id),
          onToggle: () =>
              workspace.setEventPanel(open: {id: !open.contains(id)}),
        ),
        if (open.contains(id)) body,
      ],
    );
    Widget padded(Widget child) =>
        Padding(padding: const EdgeInsets.all(8), child: child);

    final steps = [
      for (final id in reviewSections)
        switch (id) {
          EventSection.magnitude => section(
            id,
            l10n.inspectorStepMagnitude,
            padded(MagnitudeStep(event)),
          ),
          EventSection.picks => section(
            id,
            l10n.inspectorStepPick,
            count: event.picks.length,
            PicksView(event: event, maxHeight: screen * 0.5),
          ),
          EventSection.locate => section(
            id,
            l10n.inspectorStepLocate,
            padded(
              LocateStep(
                event: event,
                autoLocate: widget.autoLocate,
                maxTableHeight: screen * 0.4,
              ),
            ),
          ),
          EventSection.summary || EventSection.events => section(
            id,
            l10n.reviewInspectorSummary,
            padded(
              event.origin == null
                  ? Text(
                      l10n.reviewInspectorNoOrigin,
                      style: context.qnText.smMuted,
                    )
                  : OriginCard(event: event),
            ),
          ),
        },
    ];
    final events = section(
      EventSection.events,
      l10n.eventsList,
      count: rows.length > 1 ? rows.length : null,
      numbered: false,
      ConstrainedBox(
        constraints: BoxConstraints(maxHeight: screen * 0.4),
        child: widget.events,
      ),
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final pinned = constraints.maxHeight >= _pinsEventsFrom;
        return QnPanelFrame(
          bar: _Header(sent: sent, rows: rows, width: constraints.maxWidth),
          body: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _Status(event),
              Expanded(
                child: NotificationListener<UserScrollNotification>(
                  onNotification: (_) {
                    _held = null;
                    return false;
                  },
                  child: SingleChildScrollView(
                    key: _viewport,
                    controller: _scroll,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [...steps, if (!pinned) events],
                    ),
                  ),
                ),
              ),
            ],
          ),
          footer: pinned ? events : null,
        );
      },
    );
  }
}

/// Under the header, above every section so that it is never missed: the
/// running location or what it still needs, and what the engine said last.
class _Status extends StatelessWidget {
  const _Status(this.event);

  final EventView event;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.qnColors;
    final blocked = event.prerequisites.locate;
    final hint =
        event.pending == null &&
            event.origin == null &&
            event.picks.isNotEmpty &&
            blocked != null
        ? disabledReason(
            l10n,
            EventSection.locate,
            pending: event.pending,
            prerequisite: blocked,
          )
        : null;
    Widget strip(Widget child, {Color? color}) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        border: Border(bottom: BorderSide(color: colors.border)),
      ),
      child: child,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (runningSection(event.pending) == EventSection.locate)
          strip(
            color: colors.accent.withValues(alpha: 0.1),
            RunningLine(l10n.eventAutoLocating, color: colors.accent),
          )
        else if (hint != null)
          strip(Text(hint, style: context.qnText.smMuted)),
        if (event.message case final message?)
          strip(
            color: colors.raised.withValues(alpha: 0.35),
            EventMessageLine(message),
          ),
      ],
    );
  }
}

/// The state of the event, the way to its neighbours, and what can be done with
/// it.
class _Header extends StatelessWidget {
  const _Header({required this.sent, required this.rows, required this.width});

  /// Null before the engine sent one.
  final EventView? sent;
  final List<EventListRow> rows;
  final double width;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final workspace = context.read<WorkspaceController>();
    final actions = context.read<EventActions>();
    final event = sent;
    final left = context.select<WorkspaceController, bool>(
      (workspace) =>
          workspace.state.savedRows != null ||
          workspace.state.savedWindow != null,
    );
    // Something was opened that the desk can go back from.
    final exits =
        left ||
        event != null &&
            (event.autoId != null ||
                event.reference != null ||
                event.path != null);
    void showLists() => workspace.setEventPanel(
      collapsed: false,
      open: {EventSection.events: true},
    );
    void exit() => actions.open(const OpenAction.newEvent());
    return QnBar(
      padding: const EdgeInsetsDirectional.only(start: 8, end: 2),
      children: [
        Expanded(
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: EventStateChip(event),
          ),
        ),
        if (rows.length > 1)
          _Switcher(
            rows: rows,
            locked: event?.pending != null,
            onList: showLists,
          ),
        if (exits)
          if (width >= 460)
            QnButton(
              label: l10n.eventpanelExit,
              icon: Icons.close,
              variant: QnButtonVariant.ghost,
              tooltip: l10n.eventpanelExitTip,
              onPressed: exit,
            )
          else
            QnButton.icon(
              icon: Icons.close,
              tooltip: l10n.eventpanelExit,
              onPressed: exit,
            ),
        EventMenu(event: event, onOpenSaved: showLists),
        QnButton.icon(
          icon: Icons.chevron_right,
          tooltip: l10n.eventpanelCollapse,
          onPressed: () => workspace.setEventPanel(collapsed: true),
        ),
      ],
    );
  }
}

/// `‹ #2/3 ›`: the event before, the lists, the event after.
class _Switcher extends StatelessWidget {
  const _Switcher({
    required this.rows,
    required this.locked,
    required this.onList,
  });

  final List<EventListRow> rows;
  final bool locked;
  final VoidCallback onList;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final found = rows.indexWhere((row) => row.current);
    final at = found < 0 ? 0 : found;
    Widget step(IconData icon, String name, int delta) => QnButton.icon(
      icon: icon,
      tooltip: name,
      reason: locked ? l10n.eventBusy : null,
      onPressed: locked
          ? null
          : () => _show(context, rows[(at + delta) % rows.length]),
    );
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        step(Icons.chevron_left, l10n.eventsPrevEvent, -1),
        QnPressable(
          onPressed: onList,
          tooltip: l10n.eventsList,
          semanticLabel: '${l10n.eventsList} #${at + 1}/${rows.length}',
          builder: (context, state) => Center(
            widthFactor: 1,
            child: Text(
              '#${at + 1}/${rows.length}',
              style: context.qnText.monoMicro.copyWith(
                color: state.lit ? context.qnColors.accent : null,
              ),
            ),
          ),
        ),
        step(Icons.chevron_right, l10n.eventsNextEvent, 1),
      ],
    );
  }

  /// Makes [row] the current event, in the middle of the records loaded.
  void _show(BuildContext context, EventListRow row) {
    if (!row.current) {
      context.read<EventActions>().command(
        EventCommand.selectEvent(row.event.id),
      );
    }
    final state = context.read<EngineSession>().state;
    final loaded = switch ((state.history, state.mseed)) {
      (HistoryView(state: HistoryState.ready, :final t0?, :final t1?), _) => (
        t0: t0,
        t1: t1,
      ),
      (_, MseedLoadedView(:final t0, :final t1)) => (t0: t0, t1: t1),
      _ => null,
    };
    if (eventFocusWindow(row.event.time, loaded) case (:final t0, :final t1)) {
      context.read<WorkspaceController>().enterEventWindow(FixedWindow(t0, t1));
    }
  }
}
