import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/origin_text.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/parts.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Everything the locator says about its result. Nothing without an origin.
class OriginDetailsCard extends StatelessWidget {
  /// The details of [event]'s origin.
  const OriginDetailsCard(this.event, {super.key});

  /// The current event.
  final EventView event;

  @override
  Widget build(BuildContext context) {
    final origin = event.origin;
    if (origin == null) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final models = context.select<ConfigMirror, List<VelocityModelView>>(
      (config) => config.velocityModels.value,
    );
    final details = originDetails(l10n, origin, models);
    return TitledCard(
      title: l10n.eventpanelDetails,
      children: [
        StaleDim(
          stale: event.originStale,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Two short ones beside each other; the names after them can be
              // long, and have the line to themselves.
              for (var i = 0; i < 4; i += 2)
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 14,
                  children: [
                    Expanded(child: _Detail(details[i])),
                    Expanded(child: _Detail(details[i + 1])),
                  ],
                ),
              for (final detail in details.skip(4)) _Detail(detail),
            ],
          ),
        ),
      ],
    );
  }
}

class _Detail extends StatelessWidget {
  const _Detail(this.detail);

  final OriginDetail detail;

  @override
  Widget build(BuildContext context) {
    final text = context.qnText;
    return Tooltip(
      message: detail.hint ?? '',
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 4),
        decoration: BoxDecoration(
          border: Border(
            bottom: BorderSide(
              color: context.qnColors.border.withValues(alpha: 0.4),
            ),
          ),
        ),
        child: Wrap(
          spacing: 8,
          alignment: WrapAlignment.spaceBetween,
          children: [
            Text(detail.label, style: text.smMuted),
            Text(detail.value, style: text.monoSm),
          ],
        ),
      ),
    );
  }
}
