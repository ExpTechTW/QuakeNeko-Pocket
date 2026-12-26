/// Menus: a list of actions or choices beside a control or under a finger.
library;

import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' show SemanticsRole;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/app/theme/qn_theme.dart';
import 'package:quakeneko_pocket/shared/ui/buttons.dart';
import 'package:quakeneko_pocket/shared/ui/popover.dart';
import 'package:quakeneko_pocket/shared/ui/pressable.dart';

/// Something in a menu.
sealed class QnMenuEntry {
  const QnMenuEntry();
}

/// An action, a choice, or the way into a list of more.
@immutable
final class QnMenuItem extends QnMenuEntry {
  /// An entry that does [onPressed].
  const QnMenuItem({
    required this.label,
    this.onPressed,
    this.icon,
    this.detail,
    this.checked,
    this.reason,
    this.destructive = false,
    this.keepOpen = false,
  }) : children = null;

  /// An entry that shows [children] in the place of this menu.
  ///
  /// The desktop opens a second menu beside the first. A phone has no room
  /// beside it, so the list is replaced and gets a way back.
  const QnMenuItem.submenu({
    required this.label,
    required List<QnMenuEntry> this.children,
    this.icon,
    this.detail,
    this.reason,
  }) : onPressed = null,
       checked = null,
       destructive = false,
       keepOpen = false;

  /// What it does or is.
  final String label;

  /// What a tap does; null disables it.
  final VoidCallback? onPressed;

  /// An icon before the label.
  final IconData? icon;

  /// The value in force, or a short explanation, at the end.
  final String? detail;

  /// Whether the choice holds; null for an action.
  final bool? checked;

  /// Why it is disabled. An entry with a reason is off, whatever [onPressed]
  /// is, so it is null while the entry works.
  final String? reason;

  /// Whether something is lost.
  final bool destructive;

  /// Whether the menu stays open after a tap, for a stepper.
  final bool keepOpen;

  /// The entries of a submenu.
  final List<QnMenuEntry>? children;
}

/// The name of the entries under it.
@immutable
final class QnMenuHeading extends QnMenuEntry {
  /// A heading that reads [text].
  const QnMenuHeading(this.text);

  /// The words.
  final String text;
}

/// A line between two groups.
@immutable
final class QnMenuDivider extends QnMenuEntry {
  /// A line.
  const QnMenuDivider();
}

/// Anything else, such as a legend or a stepper.
///
/// It is measured to find the menu's width, so it cannot hold a widget that
/// only knows its size from its constraints (a `LayoutBuilder`, a list).
@immutable
final class QnMenuCustom extends QnMenuEntry {
  /// An entry drawn by [child].
  const QnMenuCustom(this.child);

  /// The content.
  final Widget child;
}

/// A menu that opens from [anchor].
///
/// Opened with a position (`controller.open(position: …)`, in the anchor's own
/// coordinates), it is a context menu of that point.
class QnMenu extends StatelessWidget {
  /// A menu of [entries].
  const QnMenu({
    required this.anchor,
    required this.entries,
    this.controller,
    this.semanticLabel,
    this.onOpen,
    this.onClose,
    super.key,
  });

  /// The control that opens it.
  final QnAnchorBuilder anchor;

  /// What is in it, asked again whenever the page rebuilds, so an open menu
  /// shows the state as it is.
  final List<QnMenuEntry> Function(BuildContext context, Offset? position)
  entries;

  /// A controller of the host.
  final MenuController? controller;

  /// Read when it opens.
  final String? semanticLabel;

  /// Called when it has opened.
  final VoidCallback? onOpen;

  /// Called when it has closed.
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) => QnPopover(
    controller: controller,
    anchor: anchor,
    padding: const EdgeInsets.all(4),
    semanticLabel: semanticLabel,
    onOpen: onOpen,
    onClose: onClose,
    content: (context, position) =>
        QnMenuList(entries: entries(context, position)),
  );
}

/// A button that opens a menu, with the arrow that says so.
class QnMenuButton extends StatelessWidget {
  /// A button that reads [label] and opens [entries].
  const QnMenuButton({
    required String this.label,
    required this.entries,
    this.icon,
    this.variant = QnButtonVariant.outline,
    this.enabled = true,
    this.reason,
    this.tooltip,
    this.semanticLabel,
    this.fill = false,
    super.key,
  });

  /// A button that is only an icon; [tooltip] says what it opens.
  const QnMenuButton.icon({
    required IconData this.icon,
    required String this.tooltip,
    required this.entries,
    this.variant = QnButtonVariant.ghost,
    this.enabled = true,
    this.reason,
    super.key,
  }) : label = null,
       semanticLabel = tooltip,
       fill = false;

  /// The text, usually the choice in force.
  final String? label;

  /// The icon before the text.
  final IconData? icon;

  /// What is in the menu.
  final List<QnMenuEntry> Function(BuildContext context) entries;

  /// How the button looks.
  final QnButtonVariant variant;

  /// Whether it opens.
  final bool enabled;

  /// Why it does not.
  final String? reason;

  /// What it opens.
  final String? tooltip;

  /// Read instead of [label].
  final String? semanticLabel;

  /// Whether it fills the width it is given.
  final bool fill;

  @override
  Widget build(BuildContext context) => QnMenu(
    entries: (context, _) => entries(context),
    semanticLabel: semanticLabel ?? tooltip ?? label,
    anchor: (context, controller) {
      final onPressed = !enabled
          ? null
          : controller.isOpen
          ? controller.close
          : controller.open;
      return label == null
          ? QnButton.icon(
              icon: icon!,
              tooltip: tooltip!,
              onPressed: onPressed,
              expanded: controller.isOpen,
              variant: variant,
              reason: reason,
            )
          : QnButton(
              label: label!,
              icon: icon,
              trailingIcon: Icons.arrow_drop_down,
              onPressed: onPressed,
              expanded: controller.isOpen,
              variant: variant,
              reason: reason,
              tooltip: tooltip,
              semanticLabel: semanticLabel,
              fill: fill,
            );
    },
  );
}

/// The context menu of [child]: a long press (or a second mouse button) opens
/// it at the finger.
class QnContextMenu extends StatefulWidget {
  /// A menu of [entries] over [child].
  const QnContextMenu({
    required this.entries,
    required this.child,
    this.semanticLabel,
    super.key,
  });

  /// What is in it for the touched point, in the coordinates of [child]. An
  /// empty list opens nothing.
  final List<QnMenuEntry> Function(BuildContext context, Offset position)
  entries;

  /// What is touched.
  final Widget child;

  /// Read when it opens.
  final String? semanticLabel;

  @override
  State<QnContextMenu> createState() => _QnContextMenuState();
}

class _QnContextMenuState extends State<QnContextMenu> {
  final MenuController _controller = MenuController();

  void _open(Offset position) {
    if (widget.entries(context, position).isEmpty) return;
    unawaited(HapticFeedback.selectionClick());
    _controller.open(position: position);
  }

  @override
  Widget build(BuildContext context) => QnMenu(
    controller: _controller,
    semanticLabel: widget.semanticLabel,
    entries: (context, position) =>
        widget.entries(context, position ?? Offset.zero),
    anchor: (context, _) => GestureDetector(
      behavior: HitTestBehavior.translucent,
      onLongPressStart: (details) => _open(details.localPosition),
      onSecondaryTapUp: (details) => _open(details.localPosition),
      child: widget.child,
    ),
  );
}

/// The entries of a menu, with the way into and out of its submenus.
class QnMenuList extends StatefulWidget {
  /// A list of [entries].
  const QnMenuList({required this.entries, super.key});

  /// What is in it.
  final List<QnMenuEntry> entries;

  @override
  State<QnMenuList> createState() => _QnMenuListState();
}

class _QnMenuListState extends State<QnMenuList> {
  /// The submenus entered, by label: an index would point at another entry
  /// after the list changed under an open menu.
  List<String> _path = const [];

  @override
  Widget build(BuildContext context) {
    var entries = widget.entries;
    QnMenuItem? parent;
    var depth = 0;
    for (final label in _path) {
      QnMenuItem? next;
      for (final entry in entries) {
        if (entry is QnMenuItem &&
            entry.label == label &&
            entry.children != null) {
          next = entry;
        }
      }
      if (next == null) break;
      parent = next;
      entries = next.children!;
      depth++;
    }
    final checks = entries.any(
      (entry) => entry is QnMenuItem && entry.checked != null,
    );
    final colors = context.qnColors;
    final text = context.qnText;
    return Semantics(
      role: SemanticsRole.menu,
      explicitChildNodes: true,
      child: ConstrainedBox(
        constraints: const BoxConstraints(minWidth: 144, maxWidth: 340),
        child: IntrinsicWidth(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (parent != null) ...[
                _MenuRow(
                  item: QnMenuItem(
                    label: parent.label,
                    icon: Icons.chevron_left,
                    onPressed: () =>
                        setState(() => _path = _path.sublist(0, depth - 1)),
                  ),
                  strong: true,
                ),
                const _MenuLine(),
              ],
              for (final entry in entries)
                switch (entry) {
                  QnMenuItem() => _MenuRow(
                    item: entry,
                    checks: checks,
                    onEnter: entry.children == null
                        ? null
                        : () => setState(
                            () => _path = [
                              ..._path.sublist(0, depth),
                              entry.label,
                            ],
                          ),
                  ),
                  QnMenuHeading(text: final heading) => Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    child: Text(
                      heading,
                      style: text.sm.copyWith(color: colors.mutedForeground),
                    ),
                  ),
                  QnMenuDivider() => const _MenuLine(),
                  QnMenuCustom(:final child) => child,
                },
            ],
          ),
        ),
      ),
    );
  }
}

class _MenuLine extends StatelessWidget {
  const _MenuLine();

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 4),
    child: SizedBox(
      height: 1,
      child: ColoredBox(color: context.qnColors.border),
    ),
  );
}

class _MenuRow extends StatelessWidget {
  const _MenuRow({
    required this.item,
    this.checks = false,
    this.strong = false,
    this.onEnter,
  });

  final QnMenuItem item;

  /// Whether the menu has a column for check marks.
  final bool checks;

  final bool strong;

  /// Opens the item's submenu.
  final VoidCallback? onEnter;

  @override
  Widget build(BuildContext context) {
    final colors = context.qnColors;
    final density = context.qnDensity;
    final text = context.qnText;
    final onPressed = item.onPressed;
    final color = item.destructive ? colors.danger : colors.foreground;
    return QnPressable(
      role: item.checked == null
          ? QnControlRole.menuItem
          : QnControlRole.menuCheck,
      selected: item.checked,
      reason: item.reason,
      fill: true,
      minTouch: math.max(density.listRow, QnDensity.minTouch),
      onPressed: item.reason != null
          ? null
          : onEnter ??
                (onPressed == null
                    ? null
                    : () {
                        // Closes first: what the entry does may open the next
                        // popover or leave the page.
                        if (!item.keepOpen && onEnter == null && !strong) {
                          MenuController.maybeOf(context)?.close();
                        }
                        onPressed();
                      }),
      builder: (context, state) => Opacity(
        opacity: state.enabled ? 1 : 0.5,
        child: Container(
          constraints: BoxConstraints(
            minHeight: math.max(density.listRow, QnDensity.minTouch),
          ),
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            borderRadius: QnRadius.all,
            // The menu itself is `raised`, so an entry under the finger takes
            // the panel colour instead.
            color: state.lit ? colors.panel : null,
          ),
          child: Row(
            spacing: 8,
            children: [
              if (checks)
                Icon(
                  Icons.check,
                  size: density.icon,
                  color: item.checked ?? false
                      ? colors.accent
                      : Colors.transparent,
                ),
              if (item.icon case final icon?)
                Icon(icon, size: density.icon, color: color),
              Expanded(
                child: Text(
                  item.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: (strong ? text.uiStrong : text.ui).copyWith(
                    color: color,
                  ),
                ),
              ),
              if (item.detail case final detail?)
                Text(detail, maxLines: 1, style: text.monoSmMuted),
              if (onEnter != null)
                Icon(
                  Icons.chevron_right,
                  size: density.icon,
                  color: colors.mutedForeground,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
