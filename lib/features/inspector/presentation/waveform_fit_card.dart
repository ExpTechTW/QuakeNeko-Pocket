import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/display/event_panel.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/moment_tensor.dart';
import 'package:quakeneko_pocket/features/inspector/domain/cmt_fit.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/mechanism_card.dart';
import 'package:quakeneko_pocket/features/inspector/presentation/parts.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// The components of a fit, in the engine's order.
const List<String> _components = ['N', 'E', 'Z'];

/// The gap between the traces of a station.
const double _gap = 4;

/// Around a trace.
const double _pad = 4;

/// How well the moment tensor explains the waves: observed and synthetic
/// displacement of each station, three components on one scale.
class WaveformFitCard extends StatelessWidget {
  /// The fits of [event].
  const WaveformFitCard(this.event, {super.key});

  /// The current event.
  final EventView event;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.qnColors;
    final text = context.qnText;
    final cmt = event.cmt;
    final fits = cmt?.fits ?? const <CmtFitView>[];
    if (cmt == null || fits.isEmpty) {
      return TitledCard(
        title: l10n.eventWaveformFitTitle,
        children: [
          MissingResult(
            title: l10n.eventWaveformFitUnavailable,
            reason: cmt == null
                ? cmtMissingReason(l10n, event)
                : l10n.eventWaveformFitNotSaved,
          ),
        ],
      );
    }
    final window = sharedWindowS(fits);
    Widget legend(String label, Color color, {bool dashed = false}) => Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 4,
      children: [
        CustomPaint(
          painter: _KeyPainter(color, dashed: dashed),
          size: const Size(14, 2),
        ),
        Flexible(child: Text(label, style: text.micro)),
      ],
    );
    return TitledCard(
      title: l10n.eventWaveformFitTitle,
      children: [
        Text(
          l10n.eventWaveformFitMeta(
            lo: bandText(cmt.bandLo),
            hi: bandText(cmt.bandHi),
          ),
          style: text.microMuted,
        ),
        Wrap(
          spacing: 12,
          runSpacing: 2,
          children: [
            legend(l10n.eventWaveformFitObs, colors.foreground),
            legend(l10n.eventWaveformFitSyn, colors.chartModel, dashed: true),
          ],
        ),
        StaleDim(
          stale: staleBanners(event).magnitudes,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final fit in fits)
                _Station(fit: fit, ownScale: window == null),
              if (window != null) _ScaleBar(window),
            ],
          ),
        ),
      ],
    );
  }
}

class _Station extends StatelessWidget {
  const _Station({required this.fit, required this.ownScale});

  final CmtFitView fit;

  /// Whether the windows differ, so that each station has a scale of its own.
  final bool ownScale;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = context.qnText;
    final CmtFitView(:station) = fit;
    final distance = distanceText(fit.distKm);
    final azimuth = '${fit.azDeg.round()}';
    final shift = shiftText(fit.shiftS);
    final peak = fitPeak(fit);
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 6),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(
            color: context.qnColors.border.withValues(alpha: 0.3),
          ),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 4,
        children: [
          Tooltip(
            message: l10n.eventWaveformFitRowTip(
              station: station,
              dist: distance,
              az: azimuth,
              shift: shift,
            ),
            child: Row(
              spacing: 8,
              children: [
                // Without the network: `TW.NACB` is NACB.
                Text(
                  station.substring(station.indexOf('.') + 1),
                  style: text.monoMicro.copyWith(fontWeight: FontWeight.w600),
                ),
                Expanded(
                  child: Text(
                    '$distance km · $azimuth° · Δt $shift s',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.end,
                    style: text.monoMicroMuted,
                  ),
                ),
              ],
            ),
          ),
          Row(
            spacing: _gap,
            children: [
              for (final (index, name) in _components.indexed)
                Expanded(
                  child: _Component(
                    name: name,
                    cc: fit.cc[index],
                    observed: fit.obs[index],
                    synthetic: fit.syn[index],
                    peak: peak,
                  ),
                ),
            ],
          ),
          if (ownScale) _ScaleBar(fit.windowLenS),
        ],
      ),
    );
  }
}

class _Component extends StatelessWidget {
  const _Component({
    required this.name,
    required this.cc,
    required this.observed,
    required this.synthetic,
    required this.peak,
  });

  final String name;
  final double? cc;
  final List<double>? observed;
  final List<double>? synthetic;
  final double peak;

  @override
  Widget build(BuildContext context) {
    final colors = context.qnColors;
    final text = context.qnText;
    final (observed, synthetic) = (this.observed, this.synthetic);
    final drawn =
        observed != null &&
        synthetic != null &&
        observed.length >= 2 &&
        synthetic.length >= 2 &&
        peak > 0;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: _pad, vertical: 2),
      decoration: BoxDecoration(
        color: colors.background.withValues(alpha: 0.5),
        borderRadius: QnRadius.all,
        border: Border.all(color: colors.border.withValues(alpha: 0.4)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 2,
        children: [
          Tooltip(
            message: AppLocalizations.of(context).eventWaveformFitCcTip,
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: AlignmentDirectional.centerStart,
              child: Row(
                spacing: 4,
                children: [
                  Text(
                    name,
                    style: text.monoMicro.copyWith(fontWeight: FontWeight.w600),
                  ),
                  StatusIcon(ccLevel(cc), size: 10),
                  Text('CC ${fixed(cc, 2)}', style: text.monoMicro),
                ],
              ),
            ),
          ),
          SizedBox(
            height: 44,
            child: drawn
                ? RepaintBoundary(
                    child: CustomPaint(
                      painter: _FitPainter(
                        observed: observed,
                        synthetic: synthetic,
                        peak: peak,
                        colors: colors,
                      ),
                    ),
                  )
                : Center(
                    child: Text(
                      dash,
                      style: text.monoMicro.copyWith(color: colors.dim),
                    ),
                  ),
          ),
        ],
      ),
    );
  }
}

class _FitPainter extends CustomPainter {
  const _FitPainter({
    required this.observed,
    required this.synthetic,
    required this.peak,
    required this.colors,
  });

  final List<double> observed;
  final List<double> synthetic;
  final double peak;
  final QnColors colors;

  @override
  void paint(Canvas canvas, Size size) {
    final Size(:width, :height) = size;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeJoin = StrokeJoin.round
      ..color = colors.chartAxis;
    canvas.drawLine(Offset(0, height / 2), Offset(width, height / 2), paint);
    paint.strokeWidth = 1.5;
    Path trace(List<double> samples) => Path()
      ..addPolygon([
        for (final (:x, :y) in fitPoints(
          samples,
          peak: peak,
          width: width,
          height: height,
        ))
          Offset(x, y),
      ], false);
    canvas
      ..drawPath(trace(observed), paint..color = colors.foreground)
      ..drawPath(dashed(trace(synthetic)), paint..color = colors.chartModel);
  }

  @override
  bool shouldRepaint(_FitPainter old) =>
      peak != old.peak ||
      colors != old.colors ||
      !listEquals(observed, old.observed) ||
      !listEquals(synthetic, old.synthetic);
}

/// [path] in dashes of 4 with gaps of 2.
Path dashed(Path path) {
  final result = Path();
  for (final metric in path.computeMetrics()) {
    for (var at = 0.0; at < metric.length; at += 6) {
      result.addPath(metric.extractPath(at, at + 4), Offset.zero);
    }
  }
  return result;
}

/// A line of the legend.
class _KeyPainter extends CustomPainter {
  const _KeyPainter(this.color, {required this.dashed});

  final Color color;
  final bool dashed;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2;
    final y = size.height / 2;
    final (step, length) = dashed ? (6.0, 4.0) : (size.width, size.width);
    for (var x = 0.0; x < size.width; x += step) {
      canvas.drawLine(
        Offset(x, y),
        Offset(math.min(x + length, size.width), y),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(_KeyPainter old) =>
      color != old.color || dashed != old.dashed;
}

/// The time scale of the first trace column, whose traces span [windowS].
class _ScaleBar extends StatelessWidget {
  const _ScaleBar(this.windowS);

  final double windowS;

  @override
  Widget build(BuildContext context) {
    final seconds = scaleBarSeconds(windowS);
    if (seconds == null) return const SizedBox.shrink();
    final edge = BorderSide(color: context.qnColors.foreground);
    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final column = (constraints.maxWidth - 2 * _gap) / 3 - 2 * _pad;
          return Row(
            spacing: 4,
            children: [
              Container(
                width: column * math.min(1, seconds / windowS),
                height: 6,
                margin: const EdgeInsetsDirectional.only(start: _pad),
                decoration: BoxDecoration(
                  border: Border(left: edge, right: edge, bottom: edge),
                ),
              ),
              Text(
                '${bandText(seconds)} s',
                style: context.qnText.monoMicroMuted,
              ),
            ],
          );
        },
      ),
    );
  }
}
