/// The words beside a mouse pointer on the wave stage.
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/display/event_panel.dart';
import 'package:quakeneko_pocket/core/display/row_format.dart';
import 'package:quakeneko_pocket/core/engine/model/pick.dart';
import 'package:quakeneko_pocket/features/wave/domain/wave_marks.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/stage_mouse.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Shows [mouse]'s tip below and right of the pointer, or on the other side of
/// it near an edge.
class PointerTips extends StatelessWidget {
  /// The tips of [mouse], over the whole stage.
  const PointerTips({
    required this.mouse,
    required this.offsetSeconds,
    super.key,
  });

  /// Whose pointer it is.
  final StageMouse mouse;

  /// The display zone, seconds east of UTC.
  final int offsetSeconds;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder(
    valueListenable: mouse.tip,
    builder: (context, tip, _) => tip == null
        ? const SizedBox.shrink()
        : CustomSingleChildLayout(
            delegate: _Beside(tip.at, tip.what is ArmedTip ? 8 : 12),
            child: _content(context, tip.what),
          ),
  );

  Widget _content(BuildContext context, PointerTip what) {
    final l10n = AppLocalizations.of(context);
    final colors = context.qnColors;
    final text = context.qnText;
    if (what case ArmedTip(:final phase)) {
      return Text(
        phase.wire,
        style: text.monoSm.copyWith(
          height: 1,
          fontWeight: FontWeight.w600,
          color: phase == PickPhase.s ? colors.phaseS : colors.phaseP,
        ),
      );
    }
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.raised,
        border: Border.all(color: colors.border),
        borderRadius: QnRadius.all,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: switch (what) {
            ArmedTip() => const [],
            BlockedTip(:final busy) => [
              Text(
                busy ? l10n.eventsBusy : l10n.waveNoTime,
                style: text.smMuted,
              ),
            ],
            PickTip(:final mark, :final busy) => [
              if (mark.owner != MarkOwner.current)
                Text(
                  l10n.pickTip(
                    owner: mark.owner == MarkOwner.unassociated
                        ? l10n.pickUnassociated
                        : l10n.pickEvent(number: '${mark.number ?? '?'}'),
                    method: formatPickMethod(l10n, mark.method),
                    probability: probabilityText(mark.probability),
                  ),
                  style: text.monoSmMuted,
                ),
              if (busy) Text(l10n.eventsBusy, style: text.smMuted),
            ],
            MovedTip(:final mark, :final time) => [
              Text.rich(
                TextSpan(
                  text: '${clockMs(time, offsetSeconds)} ',
                  children: [
                    TextSpan(
                      text: '(${signed(time - mark.time, 2)}s)',
                      style: TextStyle(color: colors.mutedForeground),
                    ),
                  ],
                ),
                style: text.monoSm,
              ),
            ],
          },
        ),
      ),
    );
  }
}

/// Puts a tip [gap] beside the pointer, inside the rows.
class _Beside extends SingleChildLayoutDelegate {
  const _Beside(this.at, this.gap);

  final Offset at;
  final double gap;

  @override
  BoxConstraints getConstraintsForChild(BoxConstraints constraints) =>
      constraints.loosen();

  @override
  Offset getPositionForChild(Size size, Size childSize) {
    double side(double at, double length, double room) {
      final after = at + gap;
      return after + length <= room - 4
          ? after
          : (at - gap - length).clamp(4, double.infinity);
    }

    return Offset(
      side(at.dx, childSize.width, size.width),
      side(at.dy, childSize.height, size.height),
    );
  }

  @override
  bool shouldRelayout(_Beside oldDelegate) =>
      oldDelegate.at != at || oldDelegate.gap != gap;
}
