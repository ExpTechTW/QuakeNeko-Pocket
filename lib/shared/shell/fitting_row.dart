/// A toolbar that moves what does not fit into its `⋯` menu.
library;

import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/app/theme/qn_theme.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/shell/toolbar_fit.dart';
import 'package:quakeneko_pocket/shared/ui/buttons.dart';
import 'package:quakeneko_pocket/shared/ui/menu.dart';
import 'package:quakeneko_pocket/shared/ui/panel.dart';

export 'package:quakeneko_pocket/shared/shell/toolbar_fit.dart';

/// One group of a [FittingRow]: what it is on the line, and in the menu.
@immutable
class FittingGroup<K> {
  /// The group [id].
  const FittingGroup({
    required this.id,
    required this.child,
    required this.entries,
    this.separator = true,
    this.alignEnd = false,
  });

  /// Which group it is.
  final K id;

  /// Its controls on the line.
  final Widget child;

  /// The same actions in `⋯`, with the same state and the same reasons.
  final List<QnMenuEntry> Function(BuildContext context) entries;

  /// Whether a line stands before it.
  final bool separator;

  /// Whether it and what follows stand at the end of the line.
  final bool alignEnd;
}

/// The one action of a [FittingRow] that never moves into the menu.
@immutable
class FittingPrimary<K> {
  /// The action, as [whole] or, when that does not fit, as [icon].
  const FittingPrimary({required this.whole, required this.icon, this.after});

  /// With its label.
  final Widget whole;

  /// Its icon alone.
  final Widget icon;

  /// The group it stands after, whether that is on the line or not; after the
  /// leading controls without one.
  final K? after;
}

/// A toolbar on one line.
///
/// [leading] always stays, and so does the room of `⋯` ([reserveMore]), so the
/// line does not move when the first group starts to wait in it. The groups are measured in
/// the same layout pass that places them: a label that grows moves a group in
/// that frame, never a frame later.
class FittingRow<K> extends StatefulWidget {
  /// A toolbar of [groups] in reading order.
  const FittingRow({
    required this.groups,
    required this.priority,
    this.leading = const SizedBox.shrink(),
    this.primary,
    this.status,
    this.statusAfter,
    this.reserveMore = true,
    this.semanticLabel,
    this.onMoved,
    super.key,
  });

  /// The controls that never move. Give their labels a `Flexible`: they are
  /// squeezed when even they do not fit.
  final Widget leading;

  /// The groups offered now, in reading order.
  final List<FittingGroup<K>> groups;

  /// Every group there can be, most essential first.
  final List<K> priority;

  /// The action that never moves.
  final FittingPrimary<K>? primary;

  /// A label that shows only when there is room to spare.
  final Widget? status;

  /// The group [status] stands after; at the primary action without one.
  final K? statusAfter;

  /// Whether the room of `⋯` is kept while nothing waits in it. False for a
  /// bar whose last group is the first to go: `⋯` then takes its place.
  final bool reserveMore;

  /// What the toolbar is.
  final String? semanticLabel;

  /// Called after a frame in which other groups moved, in priority order.
  final ValueChanged<List<K>>? onMoved;

  @override
  State<FittingRow<K>> createState() => _FittingRowState<K>();
}

class _FittingRowState<K> extends State<FittingRow<K>> {
  final MenuController _menu = MenuController();
  List<K> _moved = const [];

  void _onMoved(List<Object?> moved) {
    if (!mounted) return;
    final next = moved.cast<K>();
    setState(() => _moved = next);
    // Everything fits again: the menu closes, and stays closed.
    if (next.isEmpty && _menu.isOpen) _menu.close();
    widget.onMoved?.call(next);
  }

  int _indexAfter(K? id) =>
      id == null ? -1 : widget.groups.lastIndexWhere((group) => group.id == id);

  @override
  Widget build(BuildContext context) {
    final groups = widget.groups;
    final primary = widget.primary;
    final status = widget.status;
    final waiting = [
      for (final group in groups)
        if (_moved.contains(group.id)) group,
    ];
    final more = AppLocalizations.of(context).waveToolbarMore;
    final row = _FittingRowRenderWidget(
      groups: [
        for (final group in groups)
          _GroupSlot(id: group.id, alignEnd: group.alignEnd),
      ],
      priority: widget.priority.cast<Object?>(),
      primaryAfter: primary == null ? null : _indexAfter(primary.after),
      statusAfter: status == null
          ? null
          : widget.statusAfter == null && primary != null
          ? _indexAfter(primary.after)
          : _indexAfter(widget.statusAfter),
      reserveMore: widget.reserveMore,
      onMoved: _onMoved,
      children: [
        KeyedSubtree(key: const ValueKey('leading'), child: widget.leading),
        for (final group in groups)
          ExcludeFocus(
            key: ValueKey(group.id),
            excluding: _moved.contains(group.id),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [if (group.separator) const QnSeparator(), group.child],
            ),
          ),
        if (primary != null) ...[
          Row(
            key: const ValueKey('primary'),
            mainAxisSize: MainAxisSize.min,
            children: [const QnSeparator(), primary.whole],
          ),
          Padding(
            key: const ValueKey('primary icon'),
            padding: const EdgeInsetsDirectional.only(start: 2),
            child: primary.icon,
          ),
        ],
        if (status != null)
          Padding(
            key: const ValueKey('status'),
            padding: const EdgeInsetsDirectional.only(start: 4),
            child: status,
          ),
        Padding(
          key: const ValueKey('more'),
          padding: const EdgeInsetsDirectional.only(start: 2),
          child: QnMenu(
            controller: _menu,
            semanticLabel: more,
            entries: (context, _) => [
              for (final (index, group) in waiting.indexed) ...[
                if (index > 0) const QnMenuDivider(),
                ...group.entries(context),
              ],
            ],
            anchor: (context, controller) => ExcludeFocus(
              excluding: waiting.isEmpty,
              child: QnButton.icon(
                icon: Icons.more_horiz,
                tooltip: more,
                expanded: controller.isOpen,
                onPressed: controller.isOpen
                    ? controller.close
                    : controller.open,
              ),
            ),
          ),
        ),
      ],
    );
    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: widget.semanticLabel,
      child: SizedBox(height: context.qnDensity.toolbar, child: row),
    );
  }
}

/// What the render object needs to know about one group.
@immutable
class _GroupSlot {
  const _GroupSlot({required this.id, required this.alignEnd});

  final Object? id;
  final bool alignEnd;

  @override
  bool operator ==(Object other) =>
      other is _GroupSlot && other.id == id && other.alignEnd == alignEnd;

  @override
  int get hashCode => Object.hash(id, alignEnd);
}

/// Children: leading, the groups, the primary action twice (whole, icon) when
/// there is one, the status when there is one, `⋯`.
class _FittingRowRenderWidget extends MultiChildRenderObjectWidget {
  const _FittingRowRenderWidget({
    required this.groups,
    required this.priority,
    required this.primaryAfter,
    required this.statusAfter,
    required this.reserveMore,
    required this.onMoved,
    required super.children,
  });

  final List<_GroupSlot> groups;
  final List<Object?> priority;
  final int? primaryAfter;
  final int? statusAfter;
  final bool reserveMore;
  final ValueChanged<List<Object?>> onMoved;

  @override
  _RenderFittingRow createRenderObject(BuildContext context) =>
      _RenderFittingRow(onMoved)
        ..groups = groups
        ..priority = priority
        ..primaryAfter = primaryAfter
        ..statusAfter = statusAfter
        ..reserveMore = reserveMore;

  @override
  void updateRenderObject(
    BuildContext context,
    _RenderFittingRow renderObject,
  ) {
    renderObject
      ..onMoved = onMoved
      ..groups = groups
      ..priority = priority
      ..primaryAfter = primaryAfter
      ..statusAfter = statusAfter
      ..reserveMore = reserveMore;
  }
}

class _FittingParentData extends ContainerBoxParentData<RenderBox> {
  bool onLine = true;
}

class _RenderFittingRow extends RenderBox
    with
        ContainerRenderObjectMixin<RenderBox, _FittingParentData>,
        RenderBoxContainerDefaultsMixin<RenderBox, _FittingParentData> {
  _RenderFittingRow(this.onMoved);

  ValueChanged<List<Object?>> onMoved;

  List<_GroupSlot> _groups = const [];
  set groups(List<_GroupSlot> value) {
    if (listEquals(_groups, value)) return;
    _groups = value;
    markNeedsLayout();
  }

  List<Object?> _priority = const [];
  set priority(List<Object?> value) {
    if (listEquals(_priority, value)) return;
    _priority = value;
    markNeedsLayout();
  }

  int? _primaryAfter;
  set primaryAfter(int? value) {
    if (_primaryAfter == value) return;
    _primaryAfter = value;
    markNeedsLayout();
  }

  int? _statusAfter;
  set statusAfter(int? value) {
    if (_statusAfter == value) return;
    _statusAfter = value;
    markNeedsLayout();
  }

  bool _reserveMore = true;
  set reserveMore(bool value) {
    if (_reserveMore == value) return;
    _reserveMore = value;
    markNeedsLayout();
  }

  List<Object?> _moved = const [];
  bool _overflows = false;
  final LayerHandle<ClipRectLayer> _clip = LayerHandle();

  @override
  void setupParentData(RenderBox child) {
    if (child.parentData is! _FittingParentData) {
      child.parentData = _FittingParentData();
    }
  }

  static _FittingParentData _data(RenderBox child) =>
      child.parentData! as _FittingParentData;

  @override
  void performLayout() {
    final children = getChildrenAsList();
    final loose = BoxConstraints(maxHeight: constraints.maxHeight);
    for (final child in children) {
      child.layout(loose, parentUsesSize: true);
    }
    var next = 0;
    final leading = children[next++];
    final groups = children.sublist(next, next += _groups.length);
    final whole = _primaryAfter == null ? null : children[next++];
    final icon = _primaryAfter == null ? null : children[next++];
    final status = _statusAfter == null ? null : children[next++];
    final more = children[next];

    var height = 0.0;
    var wanted = 0.0;
    for (final child in children) {
      height = math.max(height, child.size.height);
      wanted += child.size.width;
    }
    size = constraints.constrain(
      Size(constraints.hasBoundedWidth ? constraints.maxWidth : wanted, height),
    );

    final fit = fitGroups<Object?>(
      available: size.width,
      fixed: leading.size.width + (_reserveMore ? more.size.width : 0),
      more: _reserveMore ? 0 : more.size.width,
      priority: _priority,
      widths: {
        for (final (index, group) in _groups.indexed)
          group.id: groups[index].size.width,
      },
      primary: whole == null || icon == null
          ? null
          : (whole: whole.size.width, icon: icon.size.width),
      status: status?.size.width,
    );
    final primary = fit.primaryIcon ? icon : whole;

    // Even what never moves does not fit: the leading controls give way.
    final hasMore = _reserveMore || fit.moved.isNotEmpty;
    final beside = (hasMore ? more.size.width : 0) + (primary?.size.width ?? 0);
    final left = math.max(0, size.width - beside).toDouble();
    if (leading.size.width > left) {
      leading.layout(loose.copyWith(maxWidth: left), parentUsesSize: true);
    }

    void show(RenderBox? child, {required bool onLine}) {
      if (child != null) _data(child).onLine = onLine;
    }

    show(whole, onLine: !fit.primaryIcon);
    show(icon, onLine: fit.primaryIcon);
    show(status, onLine: fit.status);
    show(more, onLine: fit.moved.isNotEmpty);

    final start = <RenderBox>[leading];
    final end = <RenderBox>[];
    var line = start;
    void after(int index) {
      if (_primaryAfter == index && primary != null) line.add(primary);
      if (_statusAfter == index && status != null && fit.status) {
        line.add(status);
      }
    }

    after(-1);
    for (final (index, group) in _groups.indexed) {
      final onLine = fit.shown.contains(group.id);
      show(groups[index], onLine: onLine);
      if (onLine) {
        if (group.alignEnd) line = end;
        line.add(groups[index]);
      }
      after(index);
    }
    if (hasMore) end.add(more);

    void place(RenderBox child, double x) =>
        _data(child).offset = Offset(x, (size.height - child.size.height) / 2);

    var x = 0.0;
    for (final child in start) {
      place(child, x);
      x += child.size.width;
    }
    var right = size.width;
    for (final child in end.reversed) {
      right -= child.size.width;
      place(child, right);
    }
    _overflows = x > right + 0.5;

    if (!listEquals(_moved, fit.moved)) {
      _moved = fit.moved;
      final moved = fit.moved;
      // The menu's entries are widgets, so they are built in the next frame.
      // The line itself is right in this one.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (attached) onMoved(moved);
      });
    }
  }

  @override
  double computeMinIntrinsicHeight(double width) => _height();

  @override
  double computeMaxIntrinsicHeight(double width) => _height();

  double _height() {
    var height = 0.0;
    for (final child in getChildrenAsList()) {
      height = math.max(height, child.getMaxIntrinsicHeight(double.infinity));
    }
    return height;
  }

  @override
  void paint(PaintingContext context, Offset offset) {
    if (!_overflows) {
      _clip.layer = null;
      _paintLine(context, offset);
      return;
    }
    _clip.layer = context.pushClipRect(
      needsCompositing,
      offset,
      Offset.zero & size,
      _paintLine,
      oldLayer: _clip.layer,
    );
  }

  void _paintLine(PaintingContext context, Offset offset) {
    for (final child in getChildrenAsList()) {
      final data = _data(child);
      if (data.onLine) context.paintChild(child, offset + data.offset);
    }
  }

  @override
  void dispose() {
    _clip.layer = null;
    super.dispose();
  }

  @override
  bool hitTestChildren(BoxHitTestResult result, {required Offset position}) {
    for (final child in getChildrenAsList().reversed) {
      final data = _data(child);
      if (!data.onLine) continue;
      final hit = result.addWithPaintOffset(
        offset: data.offset,
        position: position,
        hitTest: (result, position) =>
            child.hitTest(result, position: position),
      );
      if (hit) return true;
    }
    return false;
  }

  @override
  void visitChildrenForSemantics(RenderObjectVisitor visitor) {
    for (final child in getChildrenAsList()) {
      if (_data(child).onLine) visitor(child);
    }
  }
}
