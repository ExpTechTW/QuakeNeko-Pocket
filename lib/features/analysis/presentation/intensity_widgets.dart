/// What stands over the map in its intensity mode: the caption, the legend and
/// the tip of a station.
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/display/intensity_scale.dart';
import 'package:quakeneko_pocket/core/engine/model/intensity.dart';
import 'package:quakeneko_pocket/features/analysis/domain/intensity.dart';
import 'package:quakeneko_pocket/features/analysis/presentation/analysis_charts.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// The scale, the window that was read with how many of its stations, how far
/// a running reading has got, and why the last one failed.
class IntensityCaption extends StatelessWidget {
  /// The caption of a reading on [scale], times in the zone [offsetSeconds]
  /// east of UTC.
  const IntensityCaption({
    required this.scale,
    required this.view,
    required this.pending,
    required this.done,
    required this.error,
    required this.offsetSeconds,
    super.key,
  });

  /// The scale on the map.
  final IntensityScaleId scale;

  /// The reading on the map.
  final IntensityMapView? view;

  /// Whether another one runs.
  final bool pending;

  /// How far it has got.
  final ({int done, int total})? done;

  /// Why the last one failed.
  final String? error;

  /// The display zone.
  final double offsetSeconds;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.qnColors;
    final text = context.qnText;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: colors.panel,
        borderRadius: QnRadius.all,
        border: Border.all(color: colors.border),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 2,
          children: [
            Text(
              intensityScaleName(scale, l10n),
              style: text.sm.copyWith(fontWeight: FontWeight.w500),
            ),
            if (view case final view?)
              Text(
                intensityCaption(view, offsetSeconds, l10n),
                style: text.monoSm,
              ),
            if (pending)
              Text(switch (done) {
                (:final done, :final total) => l10n.mapIntensityProgress(
                  done: done,
                  total: total,
                ),
                null => l10n.mapIntensityReading,
              }, style: text.monoSmMuted),
            if (error case final error?)
              Text(
                intensityErrorText(error, l10n),
                style: text.sm.copyWith(color: colors.danger),
              ),
          ],
        ),
      ),
    );
  }
}

/// The scale's felt steps as one column of colours, the highest on top, and
/// the dot of a station that measured something below the first. A station that
/// measured nothing has no mark, and so no entry.
///
/// It gets smaller where the map is too low for it.
class IntensityLegend extends StatelessWidget {
  /// The legend of [scale].
  const IntensityLegend({required this.scale, super.key});

  /// The scale on the map.
  final IntensityScaleId scale;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.qnColors;
    final text = context.qnText;
    final line = MediaQuery.textScalerOf(context).scale(text.micro.fontSize!);
    final steps = legendSteps(scale);
    final surface = colors.panel.toARGB32();
    Border? ring(ScaleStyle style) => scaleNeedsRing(style.bg, surface)
        ? Border.all(color: colors.chartRing, width: scaleRing.width)
        : null;
    final edge = BorderSide(color: colors.foreground.withValues(alpha: 0.3));
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.bottomLeft,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(intensityScaleName(scale, l10n), style: text.microMuted),
          const SizedBox(height: 4),
          for (final step in steps.reversed)
            Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 6,
              children: [
                Container(
                  width: 12,
                  height: line * 1.2,
                  decoration: BoxDecoration(
                    color: Color(step.style.bg),
                    border: ring(step.style) ?? Border(left: edge, right: edge),
                  ),
                ),
                Text(step.label, style: text.monoMicro.copyWith(height: 1.2)),
              ],
            ),
          const SizedBox(height: 4),
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 6,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 2),
                child: Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Color(belowScaleStyle.bg),
                    border: ring(belowScaleStyle),
                  ),
                ),
              ),
              Text(
                l10n.mapLegendBelowScale(step: steps.first.label),
                style: text.micro,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// What was read at one station.
class IntensityTip extends StatelessWidget {
  /// The tip of [station] on [scale].
  const IntensityTip({required this.station, required this.scale, super.key});

  /// The station.
  final StationIntensity station;

  /// The scale on the map.
  final IntensityScaleId scale;

  @override
  Widget build(BuildContext context) {
    final text = context.qnText;
    final tip = intensityTip(station, scale, AppLocalizations.of(context));
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text.rich(
          TextSpan(
            text: tip.code,
            style: text.mono,
            children: [
              if (tip.name.isNotEmpty)
                TextSpan(
                  text: ' ${tip.name}',
                  style: text.ui.copyWith(
                    color: context.qnColors.mutedForeground,
                  ),
                ),
            ],
          ),
        ),
        if (tip.reading case final reading?) Text(reading, style: text.mono),
        if (tip.peaks case final peaks?) Text(peaks, style: text.monoSmMuted),
        Text(tip.instrument, style: text.monoSmMuted),
      ],
    );
  }
}
