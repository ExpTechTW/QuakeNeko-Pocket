/// The shell of one window, driven by its [WorkspaceController].
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/shell/app_shell.dart';

export 'package:quakeneko_pocket/shared/shell/app_shell.dart';

/// An [AppShell] whose tabs, folds, widths and dialog are the workspace's.
///
/// It listens to those fields only: the crosshair and the time window change
/// many times a second, and nothing here depends on them.
class WorkspaceShell extends StatefulWidget {
  /// The shell of [workspace].
  const WorkspaceShell({
    required this.workspace,
    required this.center,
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
  State<WorkspaceShell> createState() => _WorkspaceShellState();
}

class _WorkspaceShellState extends State<WorkspaceShell> {
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _fitPanels();
  }

  @override
  void didUpdateWidget(WorkspaceShell old) {
    super.didUpdateWidget(old);
    if (!identical(old.workspace, widget.workspace)) _fitPanels();
  }

  /// Tells the page how many panels fit. After the frame: it may fold one, and
  /// a listener cannot be told to rebuild while the tree is being built.
  void _fitPanels() {
    final onePanel =
        ShellMode.of(MediaQuery.sizeOf(context)) == ShellMode.phone;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) widget.workspace.onePanel = onePanel;
    });
  }

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: widget.workspace.slice(
      (state) => (
        left: state.left,
        rightFolded: state.eventPanel.collapsed,
        leftWidth: state.leftWidth,
        rightWidth: state.rightWidth,
        modal: state.modal,
      ),
    ),
    builder: (context, state, _) {
      final right = widget.right;
      final open = state.modal;
      final l10n = AppLocalizations.of(context);
      return AppShell(
        topBar: widget.topBar,
        center: widget.center,
        statusBar: widget.statusBar,
        left: widget.leftTabs.isEmpty
            ? null
            : ShellPanel<LeftTab>(
                tabs: widget.leftTabs,
                // A stored layout can name a tab this window does not have.
                selected: widget.leftTabs.any((tab) => tab.id == state.left.tab)
                    ? state.left.tab
                    : widget.leftTabs.first.id,
                collapsed: state.left.collapsed,
                // Choosing a tab opens the panel, from the rail too.
                onSelected: (tab) =>
                    widget.workspace.setLeft(tab: tab, collapsed: false),
                onCollapsed: (collapsed) =>
                    widget.workspace.setLeft(collapsed: collapsed),
                width: state.leftWidth,
                limits: leftWidthLimits,
                onWidth: widget.workspace.setLeftWidth,
                collapseLabel: l10n.panelCollapse,
                expandLabel: l10n.panelExpand,
                actions: widget.leftActions,
              ),
        right: right == null
            ? null
            : ShellPanel<RightTab>(
                tabs: [right],
                selected: right.id,
                collapsed: state.rightFolded,
                onSelected: (_) =>
                    widget.workspace.setEventPanel(collapsed: false),
                onCollapsed: (collapsed) =>
                    widget.workspace.setEventPanel(collapsed: collapsed),
                width: state.rightWidth,
                limits: rightWidthLimits,
                onWidth: widget.workspace.setRightWidth,
                collapseLabel: l10n.eventpanelCollapse,
                expandLabel: l10n.eventpanelExpand,
                bar: widget.rightBar,
                actions: widget.rightActions,
              ),
        modal: open == null ? null : widget.modal?.call(context, open),
        onCloseModal: widget.workspace.closeModal,
      );
    },
  );
}
