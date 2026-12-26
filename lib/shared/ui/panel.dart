/// Frames: panels, sections, cards and the lines between them.
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/app/theme/qn_theme.dart';
import 'package:quakeneko_pocket/shared/ui/pressable.dart';
import 'package:quakeneko_pocket/shared/ui/status.dart';

/// A bar across the top of a panel, as tall as a toolbar, with a line under
/// it.
class QnBar extends StatelessWidget {
  /// A bar holding [children].
  const QnBar({
    required this.children,
    this.padding = const EdgeInsets.symmetric(horizontal: 4),
    this.spacing = 2,
    this.line = true,
    super.key,
  });

  /// What is in the bar.
  final List<Widget> children;

  /// Whether a line parts it from what is under it. False where the next part
  /// draws its own.
  final bool line;

  /// The room at both ends.
  final EdgeInsetsGeometry padding;

  /// The room between the children.
  final double spacing;

  @override
  Widget build(BuildContext context) => Container(
    // At least: large text makes the bar taller, not the text clipped.
    constraints: BoxConstraints(minHeight: context.qnDensity.toolbar),
    padding: padding,
    decoration: BoxDecoration(
      color: context.qnColors.panel,
      border: line
          ? Border(bottom: BorderSide(color: context.qnColors.border))
          : null,
    ),
    child: Row(spacing: spacing, children: children),
  );
}

/// A panel: an optional bar, a body that takes the rest, an optional footer.
class QnPanelFrame extends StatelessWidget {
  /// A panel around [body].
  const QnPanelFrame({required this.body, this.bar, this.footer, super.key});

  /// Usually a [QnBar].
  final Widget? bar;

  /// The content.
  final Widget body;

  /// What stays at the bottom while the body scrolls.
  final Widget? footer;

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: context.qnColors.panel,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ?bar,
        Expanded(child: body),
        if (footer case final footer?)
          DecoratedBox(
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: context.qnColors.border)),
            ),
            child: footer,
          ),
      ],
    ),
  );
}

/// A card inside a panel: a frame, no shadow.
class QnCard extends StatelessWidget {
  /// A card around [child].
  const QnCard({
    required this.child,
    this.padding = const EdgeInsets.all(8),
    super.key,
  });

  /// The content.
  final Widget child;

  /// The room around it.
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) => Container(
    padding: padding,
    decoration: BoxDecoration(
      color: context.qnColors.panel,
      borderRadius: QnRadius.all,
      border: Border.all(color: context.qnColors.border),
    ),
    child: child,
  );
}

/// The title of a section, which folds it when [onToggle] is given.
///
/// Only the user folds a section. Nothing opens or closes one by itself.
class QnSectionHeader extends StatelessWidget {
  /// The header of [title].
  const QnSectionHeader({
    required this.title,
    this.number,
    this.count,
    this.level,
    this.open,
    this.onToggle,
    this.actions = const [],
    super.key,
  });

  /// The name of the section.
  final String title;

  /// Its place in a sequence of steps.
  final int? number;

  /// How many things it holds.
  final String? count;

  /// How the step is.
  final StatusLevel? level;

  /// Whether it is unfolded; null for a section that does not fold.
  final bool? open;

  /// Folds or unfolds it.
  final VoidCallback? onToggle;

  /// Controls at the end.
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final colors = context.qnColors;
    final density = context.qnDensity;
    final text = context.qnText;
    final open = this.open;

    Widget face({required bool lit}) => Container(
      constraints: BoxConstraints(minHeight: density.sectionHeader),
      padding: const EdgeInsets.symmetric(horizontal: 8),
      color: lit ? colors.raised : null,
      child: Row(
        spacing: 6,
        children: [
          if (open != null)
            Icon(
              open ? Icons.expand_more : Icons.chevron_right,
              size: density.icon,
              color: colors.mutedForeground,
            ),
          if (number != null) Text('$number', style: text.monoSmMuted),
          Flexible(
            child: Text(
              title,
              maxLines: 1,
              softWrap: false,
              overflow: TextOverflow.ellipsis,
              style: text.sm.copyWith(fontWeight: FontWeight.w500),
            ),
          ),
          if (count case final count?) QnCount(count),
          if (level case final level?) StatusIcon(level),
        ],
      ),
    );

    return DecoratedBox(
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: colors.border)),
      ),
      child: Row(
        children: [
          Expanded(
            child: onToggle == null
                ? Semantics(header: true, child: face(lit: false))
                : QnPressable(
                    onPressed: onToggle,
                    expanded: open,
                    fill: true,
                    focusRadius: BorderRadius.zero,
                    builder: (context, state) => face(lit: state.lit),
                  ),
          ),
          if (actions.isNotEmpty) ...[...actions, const SizedBox(width: 4)],
        ],
      ),
    );
  }
}

/// The line between two groups of a column.
class QnDivider extends StatelessWidget {
  /// A line as wide as the column.
  const QnDivider({super.key});

  @override
  Widget build(BuildContext context) =>
      Divider(height: 1, thickness: 1, color: context.qnColors.border);
}

/// The line between two groups of a bar.
class QnSeparator extends StatelessWidget {
  /// An upright line.
  const QnSeparator({super.key});

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(horizontal: 6),
    child: SizedBox(
      width: 1,
      height: 16,
      child: ColoredBox(color: context.qnColors.border),
    ),
  );
}
