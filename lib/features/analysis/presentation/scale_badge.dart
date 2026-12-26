/// A level of an intensity scale in its colour.
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/app/theme/qn_theme.dart';
import 'package:quakeneko_pocket/core/display/intensity_scale.dart';
import 'package:quakeneko_pocket/features/analysis/presentation/analysis_charts.dart';

/// A level's mark: its text on its colour, neutral for a scale that gave no
/// value.
///
/// A colour under 3:1 on [surface] gets a ring. The colour itself is never
/// changed, because a level looks the same everywhere.
class ScaleBadge extends StatelessWidget {
  /// The badge that reads [label] in [style], on [surface].
  const ScaleBadge({
    required this.label,
    required this.style,
    required this.surface,
    required this.width,
    required this.height,
    required this.text,
    this.semanticLabel,
    super.key,
  });

  /// The level.
  final String label;

  /// Its colours.
  final ScaleStyle? style;

  /// What it is drawn on.
  final Color surface;

  /// Its least width; a longer label makes it wider.
  final double width;

  /// Its height.
  final double height;

  /// The style of its text.
  final TextStyle text;

  /// Read instead of [label].
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    final colors = context.qnColors;
    final style = this.style;
    final ringed =
        style != null && scaleNeedsRing(style.bg, surface.toARGB32());
    return Container(
      constraints: BoxConstraints(
        minWidth: width,
        minHeight: height,
        maxHeight: height,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 3),
      decoration: BoxDecoration(
        color: style == null ? colors.raised : Color(style.bg),
        borderRadius: QnRadius.all,
        border: ringed
            ? Border.all(color: colors.chartRing, width: scaleRing.width)
            : null,
      ),
      child: Center(
        widthFactor: 1,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Text(
            label,
            maxLines: 1,
            semanticsLabel: semanticLabel,
            style: text.copyWith(
              fontWeight: FontWeight.w700,
              color: style == null ? colors.foreground : Color(style.fg),
            ),
          ),
        ),
      ),
    );
  }
}
