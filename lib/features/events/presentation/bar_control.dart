/// A top-bar control that shows a state and opens what is behind it.
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/features/events/presentation/event_parts.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// A light, the state beside it, and the arrow of something that opens.
class BarControl extends StatelessWidget {
  /// A control for [controller]'s popover.
  const BarControl({
    required this.controller,
    required this.light,
    required this.semanticLabel,
    required this.children,
    this.tooltip,
    super.key,
  });

  /// What it opens.
  final MenuController controller;

  /// The light.
  final StatusLight light;

  /// Its state in words.
  final String semanticLabel;

  /// The state, in [BarText]s.
  final List<Widget> children;

  /// What it does.
  final String? tooltip;

  @override
  Widget build(BuildContext context) => QnPressable(
    onPressed: controller.isOpen ? controller.close : controller.open,
    expanded: controller.isOpen,
    tooltip: tooltip,
    semanticLabel: semanticLabel,
    builder: (context, state) => Container(
      constraints: BoxConstraints(minHeight: context.qnDensity.control),
      padding: const EdgeInsetsDirectional.only(start: 8, end: 4),
      decoration: BoxDecoration(
        color: state.lit || controller.isOpen ? context.qnColors.raised : null,
        borderRadius: QnRadius.all,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 6,
        children: [
          light,
          ...children,
          Icon(
            Icons.expand_more,
            size: context.qnDensity.fontSm + 3,
            color: context.qnColors.mutedForeground,
          ),
        ],
      ),
    ),
  );
}

/// A piece of a [BarControl], cut short at [maxWidth]: an error's text must not
/// push the rest of the bar into the menu.
class BarText extends StatelessWidget {
  /// [text], muted unless it has a [color].
  const BarText(
    this.text, {
    this.maxWidth = 160,
    this.color,
    this.mono = false,
    super.key,
  });

  /// The words.
  final String text;

  /// How much of the bar it may take.
  final double maxWidth;

  /// Its colour.
  final Color? color;

  /// Whether it is a name or a figure.
  final bool mono;

  @override
  Widget build(BuildContext context) => ConstrainedBox(
    constraints: BoxConstraints(maxWidth: maxWidth),
    child: Text(
      text,
      maxLines: 1,
      softWrap: false,
      overflow: TextOverflow.ellipsis,
      style: (mono ? context.qnText.monoSm : context.qnText.sm).copyWith(
        color: color ?? context.qnColors.mutedForeground,
      ),
    ),
  );
}
