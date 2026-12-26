/// Progress: only ever what was measured.
library;

import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/app/theme/qn_theme.dart';

/// `done` of `total`, as a progress bar and its label show it.
///
/// All three are null while the total is not known: an unknown share is not
/// shown as a guess.
@immutable
class ProgressFigures {
  /// Figures that were worked out elsewhere.
  const ProgressFigures({this.fraction, this.count, this.percent});

  /// The figures of [done] out of [total], with [counted] (such as
  /// `3 / 8 stations`) in place of the bare `3 / 8`.
  factory ProgressFigures.of(num done, num total, {String? counted}) {
    final percent = progressPercent(done, total);
    if (percent == null) return const ProgressFigures();
    return ProgressFigures(
      fraction: math.min(1, math.max(0, done / total)),
      count: counted ?? '$done / $total',
      percent: '$percent%',
    );
  }

  /// 0 to 1.
  final double? fraction;

  /// `3 / 8`.
  final String? count;

  /// `38%`.
  final String? percent;
}

/// The whole percentage of [done] out of [total], or null without a total.
///
/// Never 100 before the work is done: 199 of 200 is 99, not a rounded 100.
int? progressPercent(num done, num total) {
  if (!(total > 0) || !done.isFinite || !total.isFinite) return null;
  final fraction = math.min(1.0, math.max(0.0, done / total));
  return fraction >= 1 ? 100 : math.min(99, (fraction * 100).round());
}

/// The one progress bar: 3 px, as long as the real [fraction].
///
/// While the total is unknown the whole track breathes and nothing moves along
/// it, so that it never suggests progress nobody reported. The fill is the
/// foreground colour: the accent means "the current one".
class QnProgressBar extends StatefulWidget {
  /// A bar at [fraction]; null while the total is not known.
  const QnProgressBar({required this.fraction, required this.label, super.key});

  /// 0 to 1, or null.
  final double? fraction;

  /// What is in progress.
  final String label;

  @override
  State<QnProgressBar> createState() => _QnProgressBarState();
}

class _QnProgressBarState extends State<QnProgressBar>
    with SingleTickerProviderStateMixin {
  AnimationController? _pulse;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sync();
  }

  @override
  void didUpdateWidget(QnProgressBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    _sync();
  }

  void _sync() {
    final breathe = widget.fraction == null && !QnMotion.reduced(context);
    if (breathe && _pulse == null) {
      _pulse = AnimationController(vsync: this, duration: QnMotion.pulse)
        ..repeat(reverse: true);
    } else if (!breathe) {
      _pulse?.dispose();
      _pulse = null;
    }
  }

  @override
  void dispose() {
    _pulse?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.qnColors;
    final fraction = widget.fraction?.clamp(0.0, 1.0);
    const pill = BorderRadius.all(Radius.circular(2));
    final pulse = _pulse;
    final breath = DecoratedBox(
      decoration: BoxDecoration(
        color: colors.mutedForeground,
        borderRadius: pill,
      ),
      child: const SizedBox.expand(),
    );
    return Semantics(
      container: true,
      label: widget.label,
      // Floored, like the bar itself: it says 37 until 38 is reached.
      value: fraction == null ? null : '${(fraction * 100).floor()}%',
      child: ExcludeSemantics(
        child: Container(
          height: 3,
          decoration: BoxDecoration(color: colors.border, borderRadius: pill),
          child: fraction == null
              ? pulse == null
                    ? Opacity(opacity: 0.35, child: breath)
                    : FadeTransition(
                        opacity: Tween<double>(begin: 0.2, end: 0.6).animate(
                          CurvedAnimation(
                            parent: pulse,
                            curve: Curves.easeInOut,
                          ),
                        ),
                        child: breath,
                      )
              : AnimatedFractionallySizedBox(
                  alignment: AlignmentDirectional.centerStart,
                  duration: QnMotion.of(context, QnMotion.progress),
                  curve: Curves.easeOut,
                  widthFactor: fraction,
                  heightFactor: 1,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: colors.foreground,
                      borderRadius: pill,
                    ),
                  ),
                ),
        ),
      ),
    );
  }
}

/// The words of a progress bar: the stage, then `done / total` and the
/// percentage once there is a total.
class QnProgressLabel extends StatelessWidget {
  /// The label of [stage] at [figures].
  const QnProgressLabel({
    required this.stage,
    required this.figures,
    this.end,
    super.key,
  });

  /// What is being done.
  final String stage;

  /// How far it is.
  final ProgressFigures figures;

  /// Shown last, such as a time estimate.
  final Widget? end;

  @override
  Widget build(BuildContext context) {
    final text = context.qnText;
    // The figures go to a second line in a narrow panel: a stage without its
    // name says less than one that takes two lines.
    return Wrap(
      spacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          stage,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: text.sm,
        ),
        for (final figure in [figures.count, figures.percent])
          if (figure != null)
            Text(figure, maxLines: 1, style: text.monoSmMuted),
        ?end,
      ],
    );
  }
}
