/// Buttons.
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/app/theme/qn_theme.dart';
import 'package:quakeneko_pocket/shared/ui/pressable.dart';
import 'package:quakeneko_pocket/shared/ui/spinner.dart';

/// How much a button asks for attention.
enum QnButtonVariant {
  /// The one main action of a view: accent fill.
  primary,

  /// An action among others, with a frame.
  outline,

  /// An action that is already in force: accent text on `raised`.
  secondary,

  /// An action in a bar, with no frame.
  ghost,

  /// Something that is lost.
  destructive,

  /// An action inside a sentence.
  link,
}

/// A button with a label, an icon, or both.
///
/// Every size is one control height. A disabled button needs a [reason]; it is
/// what the user sees on a tap or a long press.
class QnButton extends StatelessWidget {
  /// A button that reads [label].
  const QnButton({
    required String this.label,
    required this.onPressed,
    this.icon,
    this.trailingIcon,
    this.variant = QnButtonVariant.outline,
    this.selected,
    this.expanded,
    this.busy = false,
    this.fill = false,
    this.reason,
    this.tooltip,
    this.semanticLabel,
    this.onLongPress,
    this.focusNode,
    this.autofocus = false,
    super.key,
  });

  /// A button that is only an icon; [tooltip] says what it does.
  const QnButton.icon({
    required IconData this.icon,
    required String this.tooltip,
    required this.onPressed,
    this.variant = QnButtonVariant.ghost,
    this.selected,
    this.expanded,
    this.busy = false,
    this.reason,
    this.onLongPress,
    this.focusNode,
    this.autofocus = false,
    super.key,
  }) : label = null,
       trailingIcon = null,
       fill = false,
       semanticLabel = tooltip;

  /// The text.
  final String? label;

  /// The icon before the text.
  final IconData? icon;

  /// The icon after the text, such as the arrow of a menu.
  final IconData? trailingIcon;

  /// What a tap does; null disables the button.
  final VoidCallback? onPressed;

  /// How it looks.
  final QnButtonVariant variant;

  /// Whether it is on, for a button that switches something.
  final bool? selected;

  /// Whether what it opens is open.
  final bool? expanded;

  /// Shows a spinner in place of the icon. The host also withholds
  /// [onPressed]; a busy button that can be pressed again is a second request.
  final bool busy;

  /// Whether it fills the width it is given.
  final bool fill;

  /// Why it is disabled.
  final String? reason;

  /// What it does, when the label does not say.
  final String? tooltip;

  /// Read instead of [label].
  final String? semanticLabel;

  /// What a long press does.
  final VoidCallback? onLongPress;

  /// A focus node of the host.
  final FocusNode? focusNode;

  /// Whether it takes the focus when it appears.
  final bool autofocus;

  @override
  Widget build(BuildContext context) => QnPressable(
    onPressed: onPressed,
    onLongPress: onLongPress,
    reason: reason,
    tooltip: tooltip,
    semanticLabel: semanticLabel,
    selected: selected,
    expanded: expanded,
    focusNode: focusNode,
    autofocus: autofocus,
    fill: fill,
    builder: (context, state) => QnButtonFace(
      state: state,
      variant: variant,
      active: (selected ?? false) || (expanded ?? false),
      label: label,
      icon: icon,
      trailingIcon: trailingIcon,
      busy: busy,
    ),
  );
}

/// How a button looks, for controls that behave differently but look alike
/// (segments, tabs).
class QnButtonFace extends StatelessWidget {
  /// The look of [variant] in [state].
  const QnButtonFace({
    required this.state,
    this.variant = QnButtonVariant.ghost,
    this.active = false,
    this.label,
    this.icon,
    this.trailingIcon,
    this.badge,
    this.busy = false,
    this.height,
    super.key,
  });

  /// What is being done to the control.
  final QnPressState state;

  /// The look.
  final QnButtonVariant variant;

  /// Whether it is on: `raised`, accent text, and an accent line under it, so
  /// that the colour is not the only sign.
  final bool active;

  /// The text.
  final String? label;

  /// The icon before the text.
  final IconData? icon;

  /// The icon after the text.
  final IconData? trailingIcon;

  /// A mark after the text, such as a count.
  final Widget? badge;

  /// Shows a spinner in place of the icon.
  final bool busy;

  /// The height, when it is not a control's.
  final double? height;

  @override
  Widget build(BuildContext context) {
    final colors = context.qnColors;
    final density = context.qnDensity;
    final height = this.height ?? density.control;
    final label = this.label;
    final primary = variant == QnButtonVariant.primary;
    final foreground = active && !primary
        ? colors.accent
        : switch (variant) {
            QnButtonVariant.primary => colors.accentForeground,
            QnButtonVariant.secondary || QnButtonVariant.link => colors.accent,
            QnButtonVariant.destructive => colors.danger,
            _ => colors.foreground,
          };
    final fill = switch (variant) {
      QnButtonVariant.primary =>
        state.lit ? colors.accent.withValues(alpha: 0.9) : colors.accent,
      QnButtonVariant.secondary => colors.raised,
      QnButtonVariant.link => null,
      _ => active || state.lit ? colors.raised : null,
    };
    final text = context.qnText.uiStrong.copyWith(
      color: foreground,
      height: 1.1,
      decoration: variant == QnButtonVariant.link && state.lit
          ? TextDecoration.underline
          : null,
      decorationColor: foreground,
    );
    Widget? mark(IconData? icon) =>
        icon == null ? null : Icon(icon, size: density.icon, color: foreground);
    final leading = busy
        ? QnSpinner(size: density.font, color: foreground)
        : mark(icon);

    return Opacity(
      opacity: state.enabled ? 1 : 0.5,
      child: AnimatedContainer(
        duration: QnMotion.of(context, QnMotion.quick),
        constraints: BoxConstraints(minHeight: height, minWidth: height),
        padding: EdgeInsets.symmetric(horizontal: label == null ? 0 : 8),
        decoration: BoxDecoration(
          color: fill ?? Colors.transparent,
          borderRadius: QnRadius.all,
          border: Border.all(
            color: variant == QnButtonVariant.outline
                ? colors.border
                : Colors.transparent,
          ),
        ),
        child: CustomPaint(
          foregroundPainter: active && !primary
              ? _ActiveLinePainter(colors.accent, label == null ? 0 : 8)
              : null,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 4,
            children: [
              ?leading,
              if (label != null)
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    softWrap: false,
                    overflow: TextOverflow.ellipsis,
                    style: text,
                  ),
                ),
              ?badge,
              ?mark(trailingIcon),
            ],
          ),
        ),
      ),
    );
  }
}

/// The accent line along the bottom edge of a control that is on.
///
/// Painted from inside the padding, so it reaches out over it.
class _ActiveLinePainter extends CustomPainter {
  _ActiveLinePainter(this.color, this.outset);

  final Color color;
  final double outset;

  @override
  void paint(Canvas canvas, Size size) {
    // Two pixels in from the sides: the corners are round.
    canvas.drawRect(
      Rect.fromLTRB(
        2 - outset,
        size.height - 1,
        size.width + outset - 2,
        size.height,
      ),
      Paint()..color = color,
    );
  }

  @override
  bool shouldRepaint(_ActiveLinePainter oldDelegate) =>
      oldDelegate.color != color || oldDelegate.outset != outset;
}
