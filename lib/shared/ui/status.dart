/// Status: a level, its icon and its chip.
///
/// Colour is never the only sign. Every level has its own shape beside the
/// colour, and the words are the caller's.
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/app/theme/qn_theme.dart';
import 'package:quakeneko_pocket/core/display/status_level.dart';
import 'package:quakeneko_pocket/shared/ui/pressable.dart';

export 'package:quakeneko_pocket/core/display/status_level.dart';

/// How a [StatusLevel] is drawn.
extension StatusLevelLook on StatusLevel {
  /// The token of this level.
  Color colorOf(QnColors colors) => switch (this) {
    StatusLevel.ok => colors.ok,
    StatusLevel.warn => colors.warn,
    StatusLevel.danger => colors.danger,
    StatusLevel.none => colors.mutedForeground,
  };

  /// The shape of this level.
  IconData get icon => switch (this) {
    StatusLevel.ok => Icons.check,
    StatusLevel.warn => Icons.warning_amber_rounded,
    StatusLevel.danger => Icons.close,
    StatusLevel.none => Icons.remove,
  };
}

/// The icon of a [StatusLevel]. Decorative: the words beside it say the same.
class StatusIcon extends StatelessWidget {
  /// The icon of [level].
  const StatusIcon(this.level, {this.size, super.key});

  /// The level.
  final StatusLevel level;

  /// The size, a caption's by default.
  final double? size;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: Icon(
      level.icon,
      size: size ?? context.qnDensity.fontMicro + 2,
      color: level.colorOf(context.qnColors),
    ),
  );
}

/// A short state in a frame.
///
/// With a [level] it carries the level's icon and tint; the words stay in the
/// foreground colour, so they read on the tint in both themes. [color] tints a
/// chip that names a mode (live, review) instead of a level.
class QnChip extends StatelessWidget {
  /// A chip that reads [label].
  const QnChip({
    required this.label,
    this.level,
    this.color,
    this.icon,
    this.mono = false,
    this.onPressed,
    this.reason,
    this.tooltip,
    super.key,
  }) : assert(level == null || color == null, 'a level has its own colour');

  /// The words.
  final String label;

  /// The level it states.
  final StatusLevel? level;

  /// The tint of a chip that states no level.
  final Color? color;

  /// An icon in place of the level's.
  final IconData? icon;

  /// Whether the words are figures or codes.
  final bool mono;

  /// What a tap does; a chip without one is not a control.
  final VoidCallback? onPressed;

  /// Why a chip that is a control is disabled.
  final String? reason;

  /// What the chip means, on a long press.
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    if (onPressed == null && reason == null && tooltip == null) {
      return _face(context, lit: false);
    }
    return QnPressable(
      onPressed: onPressed,
      reason: reason ?? (onPressed == null ? tooltip : null),
      tooltip: tooltip,
      builder: (context, state) => _face(context, lit: state.lit),
    );
  }

  Widget _face(BuildContext context, {required bool lit}) {
    final colors = context.qnColors;
    final text = context.qnText;
    final level = this.level;
    final tint = level == null || level == StatusLevel.none
        ? color
        : level.colorOf(colors);
    final icon = this.icon;
    return Container(
      constraints: BoxConstraints(minHeight: context.qnDensity.fontMicro + 8),
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
      decoration: BoxDecoration(
        color: tint == null
            ? colors.raised
            : tint.withValues(alpha: lit ? 0.2 : 0.1),
        borderRadius: QnRadius.allSmall,
        border: Border.all(
          color: tint == null ? colors.border : tint.withValues(alpha: 0.5),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 4,
        children: [
          if (icon != null)
            Icon(
              icon,
              size: context.qnDensity.fontMicro + 2,
              color: tint ?? colors.mutedForeground,
            )
          else if (level != null)
            StatusIcon(level),
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              softWrap: false,
              overflow: TextOverflow.ellipsis,
              style: mono ? text.monoMicro : text.micro,
            ),
          ),
        ],
      ),
    );
  }
}

/// How many, beside a title.
class QnCount extends StatelessWidget {
  /// The count [text], such as `12` or `3/8`.
  const QnCount(this.text, {super.key});

  /// The figures.
  final String text;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 1),
    decoration: BoxDecoration(
      color: context.qnColors.raised,
      borderRadius: const BorderRadius.all(Radius.circular(9)),
    ),
    child: Text(
      text,
      maxLines: 1,
      style: context.qnText.monoMicroMuted.copyWith(height: 1.2),
    ),
  );
}

/// Something not seen yet.
class QnDot extends StatelessWidget {
  /// A dot that reads [semanticLabel] aloud.
  const QnDot({required this.semanticLabel, this.color, super.key});

  /// What the dot says.
  final String semanticLabel;

  /// The colour, the accent by default.
  final Color? color;

  @override
  Widget build(BuildContext context) => Semantics(
    label: semanticLabel,
    child: Container(
      width: 6,
      height: 6,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: color ?? context.qnColors.accent,
      ),
    ),
  );
}
