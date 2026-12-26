/// One choice out of a few, all of them in view.
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/app/theme/qn_theme.dart';
import 'package:quakeneko_pocket/shared/ui/buttons.dart';
import 'package:quakeneko_pocket/shared/ui/pressable.dart';

/// One choice of a [QnSegmented].
@immutable
class QnSegment<T> {
  /// The choice [value], called [label], or drawn as [icon] alone.
  const QnSegment({
    required this.value,
    required this.label,
    this.icon,
    this.iconOnly = false,
    this.badge,
    this.semanticLabel,
    this.tooltip,
    this.reason,
  });

  /// What is chosen.
  final T value;

  /// Its name; read aloud and shown on a long press when [iconOnly].
  final String label;

  /// An icon before the name.
  final IconData? icon;

  /// Whether only the icon is drawn.
  final bool iconOnly;

  /// A mark after the name, such as a count. It is not read aloud:
  /// [semanticLabel] says what it shows.
  final Widget? badge;

  /// Read instead of [label].
  final String? semanticLabel;

  /// What there is to know about the choice, on a long press.
  final String? tooltip;

  /// Why this one cannot be chosen now; null when it can.
  final String? reason;
}

/// Exclusive choices as one control: at most one is on.
///
/// Two buttons beside each other say that both can be pressed; this says that
/// one replaces the other. Pressing the chosen one again calls [onSelected]
/// again, since what it does may be worth repeating (fit, reset).
class QnSegmented<T> extends StatelessWidget {
  /// A control over [segments].
  const QnSegmented({
    required this.segments,
    required this.value,
    required this.onSelected,
    this.semanticLabel,
    this.reason,
    this.fill = false,
    super.key,
  });

  /// The choices, in order.
  final List<QnSegment<T>> segments;

  /// The one that is on; null when none is, as for a mixed selection.
  final T? value;

  /// Called with the pressed one; null disables the whole control.
  final ValueChanged<T>? onSelected;

  /// What is being chosen.
  final String? semanticLabel;

  /// Why the whole control is disabled.
  final String? reason;

  /// Whether the segments share the width given, in equal parts.
  final bool fill;

  @override
  Widget build(BuildContext context) {
    final colors = context.qnColors;
    final density = context.qnDensity;
    final current = segments.indexWhere((segment) => segment.value == value);
    final onSelected = this.onSelected;
    // The frame is drawn behind a row that is as tall as a finger needs, so
    // the segments keep their touch height inside a shorter control.
    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: semanticLabel,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned.fill(
            child: Align(
              child: Container(
                height: density.control,
                decoration: BoxDecoration(
                  borderRadius: QnRadius.all,
                  border: Border.all(color: colors.border),
                ),
              ),
            ),
          ),
          QnRovingFocus(
            count: segments.length,
            current: current < 0 ? null : current,
            builder: (context, nodes) => Row(
              mainAxisSize: fill ? MainAxisSize.max : MainAxisSize.min,
              children: [
                for (final (index, segment) in segments.indexed)
                  Flexible(
                    fit: fill ? FlexFit.tight : FlexFit.loose,
                    child: QnPressable(
                      role: QnControlRole.choice,
                      selected: index == current,
                      semanticLabel: segment.semanticLabel ?? segment.label,
                      tooltip:
                          segment.tooltip ??
                          (segment.iconOnly ? segment.label : null),
                      reason: segment.reason ?? reason,
                      focusNode: nodes[index],
                      fill: fill,
                      minTouch: QnDensity.minTouch,
                      onPressed: onSelected == null || segment.reason != null
                          ? null
                          : () => onSelected(segment.value),
                      builder: (context, state) => QnButtonFace(
                        state: state,
                        active: index == current,
                        icon: segment.icon,
                        label: segment.iconOnly ? null : segment.label,
                        badge: segment.badge,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
