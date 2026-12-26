/// The live window's right column: one list of events out of three, and the
/// event that is open.
library;

import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/engine/session/engine_session.dart';
import 'package:quakeneko_pocket/core/workspace/auto_seen.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/events/domain/event_summary.dart';
import 'package:quakeneko_pocket/features/events/presentation/auto_events_list.dart';
import 'package:quakeneko_pocket/features/events/presentation/catalog_list.dart';
import 'package:quakeneko_pocket/features/events/presentation/event_menu.dart';
import 'package:quakeneko_pocket/features/events/presentation/event_parts.dart';
import 'package:quakeneko_pocket/features/events/presentation/event_summary_card.dart';
import 'package:quakeneko_pocket/features/events/presentation/events_column_controller.dart';
import 'package:quakeneko_pocket/features/events/presentation/saved_events_list.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/shell/workspace_shell.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

export 'package:quakeneko_pocket/features/events/presentation/event_menu.dart'
    show OnExportEvent;
export 'package:quakeneko_pocket/features/events/presentation/event_parts.dart'
    show OnReviewEvent;
export 'package:quakeneko_pocket/features/events/presentation/events_column_controller.dart';

/// The right column of the monitor wall, for a `WorkspaceShell`. Give its
/// `rightBar` an [EventsColumnBar] of the same [controller].
ShellTab<RightTab> eventsShellTab({
  required AppLocalizations l10n,
  required EventsColumnController controller,
  required OnReviewEvent onReview,
  required WidgetBuilder detailsBuilder,
  OnExportEvent? onExport,
}) => ShellTab(
  id: RightTab.event,
  label: l10n.eventpanelTitle,
  icon: Icons.format_list_bulleted,
  badge: const UnreadEventsDot(),
  builder: (context, {required visible}) => EventsColumn(
    controller: controller,
    onReview: onReview,
    detailsBuilder: detailsBuilder,
    onExport: onExport,
  ),
);

/// Lights while an automatic event is new or changed; on the folded column's
/// icon.
class UnreadEventsDot extends StatelessWidget {
  /// The dot, or nothing.
  const UnreadEventsDot({super.key});

  @override
  Widget build(BuildContext context) => _UnreadEvents(
    builder: (context, unread) => unread == 0
        ? const SizedBox.shrink()
        : QnDot(
            semanticLabel: AppLocalizations.of(context).a11yUnread(n: unread),
          ),
  );
}

class _UnreadEvents extends StatelessWidget {
  const _UnreadEvents({required this.builder});

  final Widget Function(BuildContext context, int unread) builder;

  @override
  Widget build(BuildContext context) {
    final session = context.read<EngineSession>();
    final workspace = context.read<WorkspaceController>();
    return ListenableBuilder(
      listenable: Listenable.merge([
        session.autoEvents,
        workspace.slice((state) => state.autoSeen),
      ]),
      builder: (context, _) => builder(
        context,
        unreadCount(session.autoEvents.value, workspace.state.autoSeen),
      ),
    );
  }
}

/// The column's bar: its name, and `自動 n │ 目錄 n │ 已存 n`.
///
/// Every group is always there with its count. A failed one carries a cross,
/// and the automatic one its unread events while its list is not shown.
class EventsColumnBar extends StatelessWidget {
  /// The bar of [controller].
  const EventsColumnBar({required this.controller, super.key});

  /// What the column shows.
  final EventsColumnController controller;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) => Row(
      children: [
        const Flexible(child: _ColumnTitle()),
        // First the groups, then the name in what they leave. A name of a
        // group cut short would say less than the same name a little smaller.
        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: constraints.maxWidth),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: AskSavedEvents(
              child: EventGroupFilter(controller: controller),
            ),
          ),
        ),
      ],
    ),
  );
}

/// The column's name, whole or not at all: beside the groups there is seldom
/// room for a part of it, and the groups say what the column lists.
class _ColumnTitle extends StatelessWidget {
  const _ColumnTitle();

  @override
  Widget build(BuildContext context) {
    final title = AppLocalizations.of(context).eventpanelTitle;
    final style = context.qnText.uiStrong;
    return Semantics(
      header: true,
      label: title,
      child: ExcludeSemantics(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final painter = TextPainter(
              text: TextSpan(text: title, style: style),
              maxLines: 1,
              textDirection: Directionality.of(context),
              textScaler: MediaQuery.textScalerOf(context),
            )..layout();
            final needed = painter.width + _ends;
            painter.dispose();
            if (needed > constraints.maxWidth) return const SizedBox.shrink();
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: _ends / 2),
              child: Text(title, maxLines: 1, style: style),
            );
          },
        ),
      ),
    );
  }

  static const double _ends = 13;
}

/// The choice of the group.
class EventGroupFilter extends StatelessWidget {
  /// The choice that [controller] holds.
  const EventGroupFilter({required this.controller, super.key});

  /// What the column shows.
  final EventsColumnController controller;

  @override
  Widget build(BuildContext context) {
    final session = context.read<EngineSession>();
    return ListenableBuilder(
      listenable: Listenable.merge([
        controller,
        session.catalog,
        session.savedEvents,
        session.monitor,
      ]),
      builder: (context, _) => _UnreadEvents(
        builder: (context, unread) {
          final l10n = AppLocalizations.of(context);
          final errors = groupErrors(
            catalog: session.catalog.value,
            monitor: session.monitor.value,
          );
          return QnSegmented<EventGroup>(
            semanticLabel: l10n.liveEventsFilter,
            value: controller.group,
            onSelected: (group) => controller.group = group,
            segments: [
              for (final group in EventGroup.values)
                _segment(
                  context,
                  l10n,
                  group,
                  count: groupCount(
                    group,
                    autoEvents: session.autoEvents.value,
                    catalog: session.catalog.value,
                    saved: session.savedEvents.value,
                  ),
                  error: errors[group],
                  unread: group == EventGroup.auto && controller.group != group
                      ? unread
                      : 0,
                ),
            ],
          );
        },
      ),
    );
  }

  QnSegment<EventGroup> _segment(
    BuildContext context,
    AppLocalizations l10n,
    EventGroup group, {
    required int count,
    required GroupError? error,
    required int unread,
  }) {
    final label = groupLabel(l10n, group);
    final failure = error == null ? null : groupErrorText(l10n, error);
    return QnSegment(
      value: group,
      label: label,
      semanticLabel: [
        '$label $count',
        ?failure,
        if (unread > 0) l10n.a11yUnread(n: unread),
      ].join(', '),
      tooltip: failure,
      badge: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 3,
        children: [
          Text('$count', maxLines: 1, style: context.qnText.monoMicroMuted),
          if (error != null) const StatusIcon(StatusLevel.danger),
          if (unread > 0) _UnreadCount(unread),
        ],
      ),
    );
  }
}

class _UnreadCount extends StatelessWidget {
  const _UnreadCount(this.count);

  final int count;

  @override
  Widget build(BuildContext context) => Container(
    constraints: BoxConstraints(minWidth: context.qnDensity.fontMicro + 4),
    padding: const EdgeInsets.symmetric(horizontal: 4),
    decoration: BoxDecoration(
      color: context.qnColors.accent,
      borderRadius: const BorderRadius.all(Radius.circular(9)),
    ),
    child: Text(
      count > 99 ? '99+' : '$count',
      maxLines: 1,
      textAlign: TextAlign.center,
      style: context.qnText.monoMicro.copyWith(
        color: context.qnColors.accentForeground,
        height: 1.3,
      ),
    ),
  );
}

/// The column under its bar: the failures of the groups not shown, the chosen
/// group's list, and the open event.
class EventsColumn extends StatelessWidget {
  /// The column [controller] is about.
  const EventsColumn({
    required this.controller,
    required this.onReview,
    required this.detailsBuilder,
    this.onExport,
    super.key,
  });

  /// What it shows.
  final EventsColumnController controller;

  /// See [OnReviewEvent].
  final OnReviewEvent onReview;

  /// The open event's read-only cards, built while its details are unfolded.
  /// They stand in this column's own scroll region.
  final WidgetBuilder detailsBuilder;

  /// See [EventSummaryCard.onExport].
  final OnExportEvent? onExport;

  /// Below this height, unfolded details take the place of the list: the two
  /// together would leave neither a readable height.
  static const double _roomForBoth = 420;

  @override
  Widget build(BuildContext context) {
    final session = context.read<EngineSession>();
    return ListenableBuilder(
      listenable: Listenable.merge([controller, session.event]),
      builder: (context, _) {
        final event = session.event.value;
        return LayoutBuilder(
          builder: (context, constraints) {
            final height = constraints.maxHeight;
            final lists = Expanded(
              child: LiveEventLists(
                group: controller.group,
                onReview: onReview,
              ),
            );
            if (event == null || !hasOpenedEvent(event)) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [lists, const _NoEvent()],
              );
            }
            final card = EventSummaryCard(
              event: event,
              details: controller.details,
              onDetails: (open) => controller.details = open,
              onReview: onReview,
              onOpenSaved: () => controller.group = EventGroup.saved,
              onExport: onExport,
            );
            return Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: controller.details
                  ? [
                      if (height >= _roomForBoth) lists,
                      Expanded(flex: 2, child: _framed(context, _open(card))),
                    ]
                  : [
                      lists,
                      ConstrainedBox(
                        constraints: BoxConstraints(
                          maxHeight: math.max(0, height * 0.6),
                        ),
                        child: _framed(
                          context,
                          SingleChildScrollView(child: card),
                        ),
                      ),
                    ],
            );
          },
        );
      },
    );
  }

  Widget _open(Widget card) => CustomScrollView(
    slivers: [
      SliverToBoxAdapter(child: card),
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(8, 4, 8, 8),
        sliver: SliverToBoxAdapter(child: Builder(builder: detailsBuilder)),
      ),
    ],
  );

  static Widget _framed(BuildContext context, Widget child) => DecoratedBox(
    decoration: BoxDecoration(
      color: context.qnColors.panel,
      border: Border(top: BorderSide(color: context.qnColors.border)),
    ),
    child: child,
  );
}

/// The place of the summary card while no event is open.
class _NoEvent extends StatelessWidget {
  const _NoEvent();

  @override
  Widget build(BuildContext context) => EventsColumn._framed(
    context,
    Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: Text(
        AppLocalizations.of(context).liveEventsNoneSelected,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: context.qnText.smMuted,
      ),
    ),
  );
}

/// The failures of the groups not shown, then the shown group. The shown one
/// says its own failure in its header.
class LiveEventLists extends StatelessWidget {
  /// The list of [group].
  const LiveEventLists({
    required this.group,
    required this.onReview,
    super.key,
  });

  /// The chosen group.
  final EventGroup group;

  /// See [OnReviewEvent].
  final OnReviewEvent onReview;

  @override
  Widget build(BuildContext context) => CustomScrollView(
    key: PageStorageKey(group),
    slivers: [
      SliverToBoxAdapter(child: _GroupErrorLines(group)),
      switch (group) {
        EventGroup.auto => AutoEventSlivers(onReview: onReview),
        EventGroup.catalog => CatalogSlivers(onReview: onReview),
        EventGroup.saved => SavedEventSlivers(onReview: onReview),
      },
    ],
  );
}

class _GroupErrorLines extends StatelessWidget {
  const _GroupErrorLines(this.shown);

  final EventGroup shown;

  @override
  Widget build(BuildContext context) {
    final session = context.read<EngineSession>();
    return ListenableBuilder(
      listenable: Listenable.merge([session.catalog, session.monitor]),
      builder: (context, _) {
        final l10n = AppLocalizations.of(context);
        final errors = groupErrors(
          catalog: session.catalog.value,
          monitor: session.monitor.value,
        );
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            for (final MapEntry(key: group, value: error) in errors.entries)
              if (group != shown)
                ListHeader(
                  children: [
                    const StatusIcon(StatusLevel.danger),
                    Expanded(
                      child: Text(
                        l10n.liveEventsGroupError(
                          group: groupLabel(l10n, group),
                          text: groupErrorText(l10n, error),
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: context.qnText.sm.copyWith(
                          color: context.qnColors.danger,
                        ),
                      ),
                    ),
                    if (group == EventGroup.catalog)
                      QnButton(
                        label: l10n.catalogRetry,
                        onPressed: () => refreshCatalog(context),
                      ),
                  ],
                ),
          ],
        );
      },
    );
  }
}
