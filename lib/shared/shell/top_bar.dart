/// The top bar's fields, in the same order in both windows.
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/shared/shell/fitting_row.dart';

/// The fields after the role chip, most essential first: a field that does not
/// fit moves into `⋯` with every one after it.
enum TopBarGroup {
  /// What the window shows: the source, or the review desk's data scope.
  data,

  /// The window's actions: open the review desk, or undo, redo and save.
  actions,

  /// Problems that were not read yet.
  problems,

  /// Jump to a time.
  time,

  /// The automatic monitor, live only.
  monitor,

  /// The log and the settings.
  tools,
}

/// The top bar: brand and role, then its fields in reading order.
///
/// Both windows read from left to right as what is this, where is its data
/// from, when is it, and at the end what can be done.
class TopBarFrame extends StatelessWidget {
  /// A top bar.
  const TopBarFrame({
    required this.role,
    required this.moreLabel,
    this.brand,
    this.data,
    this.monitor,
    this.time,
    this.problems,
    this.actions,
    this.tools,
    super.key,
  });

  /// The app's mark; it never moves.
  final Widget? brand;

  /// What the window is: live, or a review. It never moves.
  final Widget role;

  /// The name of `⋯`.
  final String moreLabel;

  /// See [TopBarGroup.data].
  final FittingGroup<TopBarGroup>? data;

  /// See [TopBarGroup.monitor].
  final FittingGroup<TopBarGroup>? monitor;

  /// See [TopBarGroup.time].
  final FittingGroup<TopBarGroup>? time;

  /// See [TopBarGroup.problems].
  final FittingGroup<TopBarGroup>? problems;

  /// See [TopBarGroup.actions].
  final FittingGroup<TopBarGroup>? actions;

  /// See [TopBarGroup.tools].
  final FittingGroup<TopBarGroup>? tools;

  static FittingGroup<TopBarGroup> _in(
    FittingGroup<TopBarGroup> group, {
    required bool end,
  }) => FittingGroup(
    id: group.id,
    entries: group.entries,
    separator: false,
    alignEnd: end,
    child: Padding(
      padding: const EdgeInsetsDirectional.only(start: 8),
      child: group.child,
    ),
  );

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 8),
    child: FittingRow<TopBarGroup>(
      priority: TopBarGroup.values,
      moreLabel: moreLabel,
      // The tools stand at the edge of the screen and are the first to go.
      reserveMore: false,
      leading: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 6,
        children: [
          ?brand,
          Flexible(child: role),
        ],
      ),
      groups: [
        for (final group in [data, monitor, time])
          if (group != null) _in(group, end: false),
        for (final group in [problems, actions, tools])
          if (group != null) _in(group, end: true),
      ],
    ),
  );
}
