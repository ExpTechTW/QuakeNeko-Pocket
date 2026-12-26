/// The one shell of the monitor wall and the review desk: a top bar, the waves
/// with a panel at each side, a status bar.
///
/// It draws what it is told. Which tab shows, whether a panel is folded and
/// how wide it is belong to the page's state, and only the user changes them:
/// the shell reports a touch, it never folds anything by itself.
library;

import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/app/theme/qn_theme.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/shared/shell/shell_layout.dart';
import 'package:quakeneko_pocket/shared/ui/buttons.dart';
import 'package:quakeneko_pocket/shared/ui/modal.dart';
import 'package:quakeneko_pocket/shared/ui/panel.dart';
import 'package:quakeneko_pocket/shared/ui/tabs.dart';

export 'package:quakeneko_pocket/shared/shell/shell_layout.dart';

/// One tab of a side panel.
@immutable
class ShellTab<T extends Object> {
  /// The tab [id].
  const ShellTab({
    required this.id,
    required this.label,
    required this.icon,
    required this.builder,
    this.badge,
    this.keepAlive = false,
  });

  /// Which tab it is.
  final T id;

  /// Its name.
  final String label;

  /// Its icon on the rail.
  final IconData icon;

  /// Builds its content. `visible` is false while a kept one is hidden: it
  /// should then stop what costs time.
  final Widget Function(BuildContext context, {required bool visible}) builder;

  /// A mark after its name and on its icon, such as an unread dot.
  final Widget? badge;

  /// Whether the content stays built once it was shown, while another tab
  /// shows or the panel is folded. For what is dear to build (a map) or would
  /// lose what was typed; a list keeps its scroll position without it.
  final bool keepAlive;
}

/// A side panel: what it holds and the state it is in.
@immutable
class ShellPanel<T extends Object> {
  /// A panel of [tabs].
  const ShellPanel({
    required this.tabs,
    required this.selected,
    required this.collapsed,
    required this.onSelected,
    required this.onCollapsed,
    required this.width,
    required this.limits,
    required this.onWidth,
    required this.collapseLabel,
    required this.expandLabel,
    this.bar,
    this.actions = const [],
  });

  /// The tabs, at least one. A panel with one tab shows its name as a title.
  final List<ShellTab<T>> tabs;

  /// The tab that shows; the first one when it is not among [tabs], which is
  /// the case when a stored layout names a tab this window does not have.
  final T selected;

  /// Whether the panel is folded.
  final bool collapsed;

  /// The user chose a tab, on the bar or on the rail. The host unfolds the
  /// panel with it.
  final ValueChanged<T> onSelected;

  /// The user folded or unfolded the panel.
  final ValueChanged<bool> onCollapsed;

  /// The width as a column.
  final double width;

  /// What [width] may be.
  final SideWidthLimits limits;

  /// The user let go of the panel's edge, or double-tapped it to reset it.
  final ValueChanged<double> onWidth;

  /// The name of the button that folds it.
  final String collapseLabel;

  /// The name of the button that unfolds it.
  final String expandLabel;

  /// What stands in the bar in place of the names of the tabs, such as a title
  /// with a filter.
  final WidgetBuilder? bar;

  /// Controls between the tabs and the fold button.
  final List<Widget> actions;

  /// The tab that shows.
  ShellTab<T> get tab =>
      tabs.firstWhere((tab) => tab.id == selected, orElse: () => tabs.first);

  /// Reports a touch on [tab]. A method, because a caller that has the panel
  /// as `ShellPanel<Object>` cannot call [onSelected] with an `Object`.
  void select(ShellTab<Object> tab) => onSelected(tab.id as T);
}

enum _Slot {
  center,
  dismiss,
  left,
  leftRail,
  leftEdge,
  right,
  rightRail,
  rightEdge,
}

/// The page around the waves.
class AppShell extends StatefulWidget {
  /// A shell around [center].
  const AppShell({
    required this.center,
    this.topBar,
    this.statusBar,
    this.left,
    this.right,
    this.modal,
    this.onCloseModal,
    super.key,
  });

  /// Across the top, as tall as it likes to be (a toolbar's height).
  final Widget? topBar;

  /// The waves.
  final Widget center;

  /// Across the bottom, as tall as the density says.
  final Widget? statusBar;

  /// The left panel.
  final ShellPanel<Object>? left;

  /// The right panel.
  final ShellPanel<Object>? right;

  /// The open dialog, or null.
  final Widget? modal;

  /// Closes [modal].
  final VoidCallback? onCloseModal;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  /// The width under a finger that drags an edge. A drag only lays out again;
  /// the panel's content is not rebuilt for every pixel.
  final ValueNotifier<double?> _leftDrag = ValueNotifier(null);
  final ValueNotifier<double?> _rightDrag = ValueNotifier(null);

  @override
  void dispose() {
    _leftDrag.dispose();
    _rightDrag.dispose();
    super.dispose();
  }

  /// A panel folded, or the window turned, under a finger that was dragging
  /// its edge: the end of that drag never comes.
  void _dropDrags(ShellMode mode) {
    final columns = mode == ShellMode.tablet;
    if (!columns || (widget.left?.collapsed ?? true)) _leftDrag.value = null;
    if (!columns || (widget.right?.collapsed ?? true)) _rightDrag.value = null;
  }

  void _dismissPanels() {
    for (final panel in [widget.left, widget.right]) {
      if (panel != null && !panel.collapsed) panel.onCollapsed(true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final media = MediaQuery.of(context);
    // The window, not the room left over by a keyboard: typing on a tablet
    // must not turn it into a phone.
    final mode = ShellMode.of(media.size);
    _dropDrags(mode);
    final colors = context.qnColors;
    final density = context.qnDensity;
    final left = widget.left;
    final right = widget.right;
    final overlaid =
        mode == ShellMode.phone &&
        [left, right].any((panel) => panel != null && !panel.collapsed);
    // The bars and the body share the page's height, so the keyboard covers
    // the status bar before it covers a panel.
    final covered =
        media.viewInsets.bottom -
        media.padding.bottom -
        (widget.statusBar == null ? 0 : density.statusBar);

    LayoutId slot(_Slot id, Widget child) =>
        LayoutId(key: ValueKey(id), id: id, child: child);

    final page = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (widget.topBar case final topBar?)
          _Strip(edge: _StripEdge.top, child: topBar),
        Expanded(
          child: ColoredBox(
            // Under the notch, beside a rail or an open panel.
            color: colors.panel,
            child: SafeArea(
              top: widget.topBar == null,
              bottom: widget.statusBar == null,
              child: ColoredBox(
                color: colors.background,
                child: ClipRect(
                  child: CustomMultiChildLayout(
                    delegate: _ShellDelegate(
                      mode: mode,
                      rail: density.sectionHeader < 40
                          ? 40
                          : density.sectionHeader,
                      bar: density.toolbar,
                      covered: covered < 0 ? 0 : covered,
                      left: _side(left),
                      right: _side(right),
                      leftDrag: _leftDrag,
                      rightDrag: _rightDrag,
                    ),
                    children: [
                      slot(_Slot.center, widget.center),
                      if (overlaid)
                        slot(
                          _Slot.dismiss,
                          // Only a tap closes the panel. A drag or a pinch
                          // goes through to the waves, which can be read
                          // beside an open panel.
                          GestureDetector(
                            behavior: HitTestBehavior.translucent,
                            excludeFromSemantics: true,
                            onTap: _dismissPanels,
                          ),
                        ),
                      if (left != null) ...[
                        if (left.collapsed)
                          slot(
                            _Slot.leftRail,
                            _Folded(panel: left, isLeft: true, mode: mode),
                          ),
                        slot(
                          _Slot.left,
                          _Panel(panel: left, isLeft: true, mode: mode),
                        ),
                      ],
                      if (right != null) ...[
                        if (right.collapsed)
                          slot(
                            _Slot.rightRail,
                            _Folded(panel: right, isLeft: false, mode: mode),
                          ),
                        slot(
                          _Slot.right,
                          _Panel(panel: right, isLeft: false, mode: mode),
                        ),
                      ],
                      if (mode == ShellMode.tablet) ...[
                        if (left != null && !left.collapsed)
                          slot(
                            _Slot.leftEdge,
                            _Edge(panel: left, isLeft: true, drag: _leftDrag),
                          ),
                        if (right != null && !right.collapsed)
                          slot(
                            _Slot.rightEdge,
                            _Edge(
                              panel: right,
                              isLeft: false,
                              drag: _rightDrag,
                            ),
                          ),
                      ],
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        if (widget.statusBar case final statusBar?)
          _Strip(
            edge: _StripEdge.bottom,
            // Its height is part of where the panels end above a keyboard.
            child: SizedBox(height: density.statusBar, child: statusBar),
          ),
      ],
    );
    return Scaffold(
      // The keyboard covers the waves rather than squeeze them: they would be
      // laid out again for every frame of its animation. The panels, menus and
      // dialogs move out of its way themselves.
      resizeToAvoidBottomInset: false,
      body: QnModalHost(
        modal: widget.modal,
        onClose: widget.onCloseModal ?? () {},
        child: page,
      ),
    );
  }

  static ShellSide? _side(ShellPanel<Object>? panel) => panel == null
      ? null
      : ShellSide(
          collapsed: panel.collapsed,
          width: panel.width,
          minWidth: panel.limits.min,
        );
}

class _ShellDelegate extends MultiChildLayoutDelegate {
  _ShellDelegate({
    required this.mode,
    required this.rail,
    required this.bar,
    required this.covered,
    required this.left,
    required this.right,
    required this.leftDrag,
    required this.rightDrag,
  }) : super(relayout: Listenable.merge([leftDrag, rightDrag]));

  final ShellMode mode;
  final double rail;
  final double bar;
  final double covered;
  final ShellSide? left;
  final ShellSide? right;
  final ValueNotifier<double?> leftDrag;
  final ValueNotifier<double?> rightDrag;

  /// How far around a panel's edge a finger takes hold of it.
  static const double _grip = 16;

  static ShellSide? _dragged(ShellSide? side, double? width) =>
      side == null || width == null
      ? side
      : ShellSide(
          collapsed: side.collapsed,
          width: width,
          minWidth: side.minWidth,
        );

  @override
  void performLayout(Size size) {
    final geometry = ShellGeometry.of(
      mode: mode,
      size: size,
      rail: rail,
      bar: bar,
      covered: covered,
      left: _dragged(left, leftDrag.value),
      right: _dragged(right, rightDrag.value),
    );
    void place(_Slot slot, Rect? rect) {
      if (!hasChild(slot)) return;
      final at = rect ?? Rect.zero;
      layoutChild(slot, BoxConstraints.tight(at.size));
      positionChild(slot, at.topLeft);
    }

    Rect? grip(double? x) =>
        x == null ? null : Rect.fromLTWH(x - _grip / 2, 0, _grip, size.height);

    place(_Slot.center, geometry.center);
    place(_Slot.dismiss, geometry.center);
    place(_Slot.left, geometry.left);
    place(_Slot.leftRail, geometry.leftRail);
    place(_Slot.leftEdge, grip(geometry.left?.right));
    place(_Slot.right, geometry.right);
    place(_Slot.rightRail, geometry.rightRail);
    place(_Slot.rightEdge, grip(geometry.right?.left));
  }

  @override
  bool shouldRelayout(_ShellDelegate oldDelegate) =>
      oldDelegate.mode != mode ||
      oldDelegate.rail != rail ||
      oldDelegate.bar != bar ||
      oldDelegate.covered != covered ||
      oldDelegate.left != left ||
      oldDelegate.right != right ||
      oldDelegate.leftDrag != leftDrag ||
      oldDelegate.rightDrag != rightDrag;
}

enum _StripEdge { top, bottom }

/// The top or the status bar, running under the notch and the home indicator
/// with its content clear of them.
class _Strip extends StatelessWidget {
  const _Strip({required this.edge, required this.child});

  final _StripEdge edge;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final line = BorderSide(color: context.qnColors.border);
    final top = edge == _StripEdge.top;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.qnColors.panel,
        border: top ? Border(bottom: line) : Border(top: line),
      ),
      child: SafeArea(top: top, bottom: !top, child: child),
    );
  }
}

/// The line between a panel and the waves.
Border _panelLine(
  BuildContext context,
  ShellMode mode, {
  required bool isLeft,
}) {
  final line = BorderSide(color: context.qnColors.border);
  if (mode == ShellMode.portrait) return Border(top: line);
  return isLeft ? Border(right: line) : Border(left: line);
}

/// A folded panel: a rail of icons at its side, or, in the portrait stack, a
/// bar of names.
class _Folded extends StatelessWidget {
  const _Folded({
    required this.panel,
    required this.isLeft,
    required this.mode,
  });

  final ShellPanel<Object> panel;
  final bool isLeft;
  final ShellMode mode;

  @override
  Widget build(BuildContext context) {
    final portrait = mode == ShellMode.portrait;
    return Container(
      decoration: BoxDecoration(
        color: context.qnColors.panel,
        border: _panelLine(context, mode, isLeft: isLeft),
      ),
      child: portrait
          ? _TabBar(panel: panel, isLeft: isLeft, mode: mode)
          : SingleChildScrollView(
              padding: const EdgeInsets.symmetric(vertical: 2),
              child: Column(
                spacing: 2,
                children: [
                  QnButton.icon(
                    icon: isLeft ? Icons.chevron_right : Icons.chevron_left,
                    tooltip: panel.expandLabel,
                    onPressed: () => panel.onCollapsed(false),
                  ),
                  for (final tab in panel.tabs)
                    Stack(
                      children: [
                        QnButton.icon(
                          icon: tab.icon,
                          tooltip: tab.label,
                          onPressed: () => panel.select(tab),
                        ),
                        if (tab.badge case final badge?)
                          PositionedDirectional(
                            top: 7,
                            end: 6,
                            child: IgnorePointer(child: badge),
                          ),
                      ],
                    ),
                ],
              ),
            ),
    );
  }
}

/// The names of the tabs and the button that folds the panel.
class _TabBar extends StatelessWidget {
  const _TabBar({
    required this.panel,
    required this.isLeft,
    required this.mode,
  });

  final ShellPanel<Object> panel;
  final bool isLeft;
  final ShellMode mode;

  @override
  Widget build(BuildContext context) {
    final folded = panel.collapsed;
    final icon = switch ((mode == ShellMode.portrait, folded, isLeft)) {
      (true, true, _) => Icons.expand_less,
      (true, false, _) => Icons.expand_more,
      (false, _, true) => Icons.chevron_left,
      (false, _, false) => Icons.chevron_right,
    };
    final fold = QnButton.icon(
      icon: icon,
      tooltip: folded ? panel.expandLabel : panel.collapseLabel,
      onPressed: () => panel.onCollapsed(!folded),
    );
    return QnBar(
      // A folded one stands on the next bar, which has a line of its own.
      line: !folded,
      children: [
        Expanded(
          child: panel.bar != null
              ? Builder(builder: panel.bar!)
              : panel.tabs.length == 1
              ? Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Row(
                    spacing: 6,
                    children: [
                      Flexible(
                        child: Text(
                          panel.tabs.single.label,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: context.qnText.uiStrong,
                        ),
                      ),
                      ?panel.tabs.single.badge,
                    ],
                  ),
                )
              : Align(
                  alignment: AlignmentDirectional.centerStart,
                  child: QnTabs<ShellTab<Object>>(
                    tabs: [
                      for (final tab in panel.tabs)
                        QnTab(value: tab, label: tab.label, badge: tab.badge),
                    ],
                    value: panel.tab,
                    onSelected: panel.select,
                  ),
                ),
        ),
        ...panel.actions,
        fold,
      ],
    );
  }
}

/// An open panel. A folded one stays here, off the stage, for the tabs that
/// are kept alive.
class _Panel extends StatefulWidget {
  const _Panel({required this.panel, required this.isLeft, required this.mode});

  final ShellPanel<Object> panel;
  final bool isLeft;
  final ShellMode mode;

  @override
  State<_Panel> createState() => _PanelState();
}

class _PanelState extends State<_Panel> {
  /// The kept tabs that have been shown.
  final Set<Object> _kept = {};

  @override
  Widget build(BuildContext context) {
    final panel = widget.panel;
    final shown = panel.collapsed ? null : panel.tab;
    if (shown != null && shown.keepAlive) _kept.add(shown.id);
    return Offstage(
      offstage: panel.collapsed,
      child: Container(
        decoration: BoxDecoration(
          color: context.qnColors.panel,
          border: _panelLine(context, widget.mode, isLeft: widget.isLeft),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _TabBar(panel: panel, isLeft: widget.isLeft, mode: widget.mode),
            Expanded(
              child: ClipRect(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    for (final tab in panel.tabs)
                      if (tab == shown || _kept.contains(tab.id))
                        _content(context, tab, visible: tab == shown),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _content(
    BuildContext context,
    ShellTab<Object> tab, {
    required bool visible,
  }) => Offstage(
    // Not a storage key: every list in the tab would share one position. A tab
    // keeps its own with `QnKeepScroll`.
    key: ValueKey((widget.isLeft, tab.id)),
    offstage: !visible,
    child: TickerMode(
      enabled: visible,
      child: ExcludeFocus(
        excluding: !visible,
        child: Material(
          type: MaterialType.transparency,
          textStyle: context.qnText.ui,
          child: Builder(
            builder: (context) => tab.builder(context, visible: visible),
          ),
        ),
      ),
    ),
  );
}

/// The edge of a column, to drag. A double tap resets the width.
class _Edge extends StatefulWidget {
  const _Edge({required this.panel, required this.isLeft, required this.drag});

  final ShellPanel<Object> panel;
  final bool isLeft;
  final ValueNotifier<double?> drag;

  @override
  State<_Edge> createState() => _EdgeState();
}

class _EdgeState extends State<_Edge> {
  double _start = 0;
  double _moved = 0;
  bool _hovered = false;

  void _onStart(DragStartDetails details) {
    _start = widget.panel.width;
    _moved = 0;
    widget.drag.value = _start;
  }

  void _onUpdate(DragUpdateDetails details) {
    _moved += widget.isLeft ? details.delta.dx : -details.delta.dx;
    // From where the drag began, not step by step: a finger that went past
    // the limit and comes back finds the edge under it again.
    widget.drag.value = clampSideWidth(_start + _moved, widget.panel.limits);
  }

  void _end({required bool commit}) {
    final width = widget.drag.value;
    if (commit && width != null) widget.panel.onWidth(width);
    widget.drag.value = null;
  }

  @override
  Widget build(BuildContext context) => MouseRegion(
    cursor: SystemMouseCursors.resizeColumn,
    onEnter: (_) => setState(() => _hovered = true),
    onExit: (_) => setState(() => _hovered = false),
    child: GestureDetector(
      behavior: HitTestBehavior.translucent,
      excludeFromSemantics: true,
      // The edge stays under the finger: without this it trails by the
      // distance that told the drag from a tap.
      dragStartBehavior: DragStartBehavior.down,
      onHorizontalDragStart: _onStart,
      onHorizontalDragUpdate: _onUpdate,
      onHorizontalDragEnd: (_) => _end(commit: true),
      onHorizontalDragCancel: () => _end(commit: true),
      onDoubleTap: () => widget.panel.onWidth(widget.panel.limits.initial),
      child: ValueListenableBuilder(
        valueListenable: widget.drag,
        builder: (context, width, _) => Center(
          child: SizedBox(
            width: 3,
            height: double.infinity,
            child: ColoredBox(
              color: width != null
                  ? context.qnColors.accent
                  : _hovered
                  ? context.qnColors.accent.withValues(alpha: 0.5)
                  : Colors.transparent,
            ),
          ),
        ),
      ),
    ),
  );
}
