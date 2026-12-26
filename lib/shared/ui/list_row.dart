/// Rows of a list, and what a list shows when it has none.
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/app/theme/qn_theme.dart';
import 'package:quakeneko_pocket/shared/ui/buttons.dart';
import 'package:quakeneko_pocket/shared/ui/pressable.dart';
import 'package:quakeneko_pocket/shared/ui/spinner.dart';
import 'package:quakeneko_pocket/shared/ui/status.dart';

/// One row: a title, an optional second line, and something at each end.
///
/// The selected row is `raised` with an accent bar at its start, so it can be
/// told from a row under a finger, which is only `raised`.
class QnListRow extends StatelessWidget {
  /// A row that reads [title].
  const QnListRow({
    required String this.title,
    this.subtitle,
    this.leading,
    this.trailing,
    this.mono = false,
    this.selected = false,
    this.onTap,
    this.onLongPress,
    this.onDoubleTap,
    this.reason,
    this.semanticLabel,
    this.divider = true,
    super.key,
  }) : child = null;

  /// A row with its own content.
  const QnListRow.custom({
    required Widget this.child,
    this.selected = false,
    this.onTap,
    this.onLongPress,
    this.onDoubleTap,
    this.reason,
    this.semanticLabel,
    this.divider = true,
    super.key,
  }) : title = null,
       subtitle = null,
       leading = null,
       trailing = null,
       mono = false;

  /// The first line.
  final String? title;

  /// The second line.
  final String? subtitle;

  /// Before the text.
  final Widget? leading;

  /// After the text.
  final Widget? trailing;

  /// Whether the title is a code or figures.
  final bool mono;

  /// The content of a custom row.
  final Widget? child;

  /// Whether this is the current one.
  final bool selected;

  /// What a tap does.
  final VoidCallback? onTap;

  /// What a long press does, usually the row's menu.
  final VoidCallback? onLongPress;

  /// What a double tap does.
  final VoidCallback? onDoubleTap;

  /// Why the row is disabled. A row with neither [onTap] nor a reason is not a
  /// control.
  final String? reason;

  /// Read instead of the row's text.
  final String? semanticLabel;

  /// Whether a line runs under it.
  final bool divider;

  @override
  Widget build(BuildContext context) {
    if (onTap == null && reason == null) return _face(context, lit: false);
    final row = QnPressable(
      role: QnControlRole.row,
      selected: selected,
      onPressed: onTap,
      onLongPress: onLongPress,
      onDoubleTap: onDoubleTap,
      reason: reason,
      semanticLabel: semanticLabel,
      fill: true,
      // Rows touch each other, so each is as tall as the list says: a gap
      // between two rows would be a dead stripe under the finger.
      minTouch: 0,
      focusRadius: BorderRadius.zero,
      builder: (context, state) => Opacity(
        opacity: state.enabled ? 1 : 0.5,
        child: _face(context, lit: state.lit),
      ),
    );
    return onTap == null || onLongPress == null
        ? row
        : GestureDetector(
            excludeFromSemantics: true,
            onSecondaryTap: onLongPress,
            child: row,
          );
  }

  Widget _face(BuildContext context, {required bool lit}) {
    final colors = context.qnColors;
    final density = context.qnDensity;
    final text = context.qnText;
    return Container(
      constraints: BoxConstraints(minHeight: density.listRow),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      foregroundDecoration: selected
          ? BoxDecoration(
              border: BorderDirectional(
                start: BorderSide(color: colors.accent, width: 2),
              ),
            )
          : null,
      decoration: BoxDecoration(
        color: selected || lit ? colors.raised : null,
        border: divider
            ? Border(bottom: BorderSide(color: colors.border))
            : null,
      ),
      child:
          child ??
          Row(
            spacing: 8,
            children: [
              ?leading,
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: mono ? text.monoSm : text.ui,
                    ),
                    if (subtitle case final subtitle?)
                      Text(
                        subtitle,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: text.microMuted,
                      ),
                  ],
                ),
              ),
              ?trailing,
            ],
          ),
    );
  }
}

/// Why an area is empty, and what to do about it: one muted centred line.
///
/// A failure ([StatusLevel.danger]) says what failed and offers a retry
/// through [onAction].
class QnEmptyState extends StatelessWidget {
  /// An area that says [message].
  const QnEmptyState({
    required this.message,
    this.level,
    this.busy = false,
    this.actionLabel,
    this.onAction,
    super.key,
  });

  /// What the area says.
  final String message;

  /// The level, when the emptiness is a problem.
  final StatusLevel? level;

  /// Whether the content is on its way.
  final bool busy;

  /// The name of [onAction].
  final String? actionLabel;

  /// What to do about it.
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final text = context.qnText;
    final level = this.level;
    // A folded panel, or a phone with its keyboard up, leaves less room than
    // two lines and a button need.
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 8,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 6,
              children: [
                if (busy)
                  QnSpinner(color: context.qnColors.mutedForeground)
                else if (level != null)
                  StatusIcon(level),
                Flexible(
                  child: Text(
                    message,
                    textAlign: TextAlign.center,
                    style: text.smMuted,
                  ),
                ),
              ],
            ),
            if (actionLabel case final label? when onAction != null)
              QnButton(label: label, onPressed: onAction),
          ],
        ),
      ),
    );
  }
}
