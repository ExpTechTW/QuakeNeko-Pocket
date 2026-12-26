/// How the monitored stations are, as three or four counts.
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/features/stations/presentation/tree_rows.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// `✓ n  ⚠ n  ✕ n`, and `– n` for stations without data when there are some.
/// A count filters the list to its stations until it is tapped again.
class HealthSummary extends StatelessWidget {
  /// The summary of [counts].
  const HealthSummary({
    required this.counts,
    required this.filter,
    required this.onLevel,
    super.key,
  });

  /// How many stations are at each level.
  final Map<StatusLevel, int> counts;

  /// The level the list is cut down to.
  final StatusLevel? filter;

  /// A count was tapped.
  final ValueChanged<StatusLevel> onLevel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.qnColors;
    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: l10n.liveHealthLabel,
      child: Wrap(
        spacing: 2,
        children: [
          for (final level in StatusLevel.values)
            if (level != StatusLevel.none ||
                (counts[level] ?? 0) > 0 ||
                filter == level)
              QnPressable(
                role: QnControlRole.choice,
                selected: filter == level,
                semanticLabel: '${healthWord(l10n, level)} ${counts[level]}',
                tooltip: filter == level
                    ? l10n.liveHealthClearTip
                    : l10n.liveHealthFilterTip(state: healthWord(l10n, level)),
                onPressed: () => onLevel(level),
                builder: (context, state) => Container(
                  constraints: BoxConstraints(
                    minHeight: context.qnDensity.control - 6,
                    minWidth: 40,
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  decoration: BoxDecoration(
                    color: filter == level || state.lit ? colors.raised : null,
                    borderRadius: QnRadius.all,
                    border: Border.all(
                      color: filter == level ? colors.accent : colors.border,
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    spacing: 4,
                    children: [
                      StatusIcon(level),
                      Text('${counts[level]}', style: context.qnText.monoSm),
                    ],
                  ),
                ),
              ),
        ],
      ),
    );
  }
}
