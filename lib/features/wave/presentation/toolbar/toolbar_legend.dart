/// What the lines over the waves stand for.
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Picks solid in their phase's colour, unassociated ones grey and dashed, the
/// arrivals the location predicts dashed in their own colours.
class ToolbarLegend extends StatelessWidget {
  /// The legend; it takes more than one line where it is given less room.
  const ToolbarLegend({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.qnColors;
    final micro = context.qnText.micro;
    return Semantics(
      container: true,
      label: l10n.waveLegendTip,
      child: ExcludeSemantics(
        child: Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            for (final (name, color, dashed) in [
              ('P', colors.phaseP, false),
              ('S', colors.phaseS, false),
              (l10n.pickUnassociated, colors.mutedForeground, true),
              (l10n.waveLegendPredP, colors.phasePPred, true),
              (l10n.waveLegendPredS, colors.phaseSPred, true),
            ])
              Row(
                mainAxisSize: MainAxisSize.min,
                spacing: 4,
                children: [
                  _Line(color: color, dashed: dashed),
                  Text(name, style: micro.copyWith(color: color)),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _Line extends StatelessWidget {
  const _Line({required this.color, required this.dashed});

  final Color color;
  final bool dashed;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 2,
    height: 12,
    child: dashed
        ? Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              for (var i = 0; i < 3; i++)
                ColoredBox(
                  color: color,
                  child: const SizedBox(width: 2, height: 3),
                ),
            ],
          )
        : ColoredBox(color: color),
  );
}
