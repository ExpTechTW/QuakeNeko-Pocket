/// The shell of one window, driven by its [WorkspaceController].
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/shared/shell/app_shell.dart';

export 'package:quakeneko_pocket/shared/shell/app_shell.dart';

/// The names of the buttons that fold and unfold the side panels.
@immutable
class ShellLabels {
  /// The names, in the app's language.
  const ShellLabels({
    required this.collapseLeft,
    required this.expandLeft,
    required this.collapseRight,
    required this.expandRight,
  });

  /// Folds the left panel.
  final String collapseLeft;

  /// Unfolds the left panel.
  final String expandLeft;

  /// Folds the right panel.
  final String collapseRight;

  /// Unfolds the right panel.
  final String expandRight;
}

/// An [AppShell] whose tabs, folds, widths and dialog are the workspace's.
///
/// It listens to those fields only: the crosshair and the time window change
/// many times a second, and nothing here depends on them.
class WorkspaceShell extends StatelessWidget {
  /// The shell of [workspace].
  const WorkspaceShell({
    required this.workspace,
    required this.center,
    required this.labels,
    this.topBar,
    this.statusBar,
    this.leftTabs = const [],
    this.leftActions = const [],
    this.right,
    this.rightBar,
    this.rightActions = const [],
    this.modal,
    super.key,
  });

  /// The page's state.
  final WorkspaceController workspace;

  /// The waves.
  final Widget center;

  /// The names of the fold buttons.
  final ShellLabels labels;

  /// Across the top.
  final Widget? topBar;

  /// Across the bottom.
  final Widget? statusBar;

  /// The tabs of the left panel; without any there is no left panel.
  final List<ShellTab<LeftTab>> leftTabs;

  /// Controls in the left panel's bar.
  final List<Widget> leftActions;

  /// The right column. It has one content, and no tabs.
  final ShellTab<RightTab>? right;

  /// What stands in the right column's bar in place of its name.
  final WidgetBuilder? rightBar;

  /// Controls in the right column's bar.
  final List<Widget> rightActions;

  /// Builds the dialog of a modal.
  final Widget Function(BuildContext context, WorkspaceModal modal)? modal;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: workspace.slice(
      (state) => (
        left: state.left,
        rightFolded: state.eventPanel.collapsed,
        leftWidth: state.leftWidth,
        rightWidth: state.rightWidth,
        modal: state.modal,
      ),
    ),
    builder: (context, state, _) {
      final right = this.right;
      final open = state.modal;
      return AppShell(
        topBar: topBar,
        center: center,
        statusBar: statusBar,
        left: leftTabs.isEmpty
            ? null
            : ShellPanel<LeftTab>(
                tabs: leftTabs,
                selected: state.left.tab,
                collapsed: state.left.collapsed,
                // Choosing a tab opens the panel, from the rail too.
                onSelected: (tab) =>
                    workspace.setLeft(tab: tab, collapsed: false),
                onCollapsed: (collapsed) =>
                    workspace.setLeft(collapsed: collapsed),
                width: state.leftWidth,
                limits: leftWidthLimits,
                onWidth: workspace.setLeftWidth,
                collapseLabel: labels.collapseLeft,
                expandLabel: labels.expandLeft,
                actions: leftActions,
              ),
        right: right == null
            ? null
            : ShellPanel<RightTab>(
                tabs: [right],
                selected: right.id,
                collapsed: state.rightFolded,
                onSelected: (_) => workspace.setEventPanel(collapsed: false),
                onCollapsed: (collapsed) =>
                    workspace.setEventPanel(collapsed: collapsed),
                width: state.rightWidth,
                limits: rightWidthLimits,
                onWidth: workspace.setRightWidth,
                collapseLabel: labels.collapseRight,
                expandLabel: labels.expandRight,
                bar: rightBar,
                actions: rightActions,
              ),
        modal: open == null ? null : modal?.call(context, open),
        onCloseModal: workspace.closeModal,
      );
    },
  );
}
