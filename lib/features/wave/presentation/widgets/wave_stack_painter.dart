/// Draws one cached column stack.
library;

import 'dart:ui' show PointMode;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/features/wave/presentation/widgets/wave_geometry.dart';
import 'package:quakeneko_pocket/features/wave/presentation/widgets/wave_stack_layers.dart';
import 'package:quakeneko_pocket/features/wave/presentation/widgets/wave_stack_style.dart';

/// Paints [layers].
///
/// A live vsync changes [elapsed] and nothing else. The trace and the coverage
/// are translated by [snapShiftPx]; row labels and separators stay put. Tick
/// positions are shifted, and their labels come from [tickLabels].
final class WaveStackPainter extends CustomPainter {
  /// [elapsed] is the repaint listenable. [shouldRepaint] does not read it.
  WaveStackPainter({
    required this.layers,
    required this.style,
    required this.elapsed,
    required this.tickLabels,
  }) : super(repaint: elapsed);

  /// Geometry built for the current frame and size.
  final WaveStackLayers layers;

  /// Style these layers were built with. Compared by value.
  final WaveStackStyle style;

  /// Seconds since the frame arrived. Ignored when [WaveStackLayers.live] is false.
  final ValueNotifier<double> elapsed;

  /// Tick-label painters. Looked up while painting; not laid out here.
  final WaveTickLabelCache tickLabels;

  /// Window the trace is showing, including live extrapolation.
  ///
  /// The pixel shift is [snapShiftPx] of this elapsed time. The edges
  /// themselves stay on the scheduler clock, so a half second is half a
  /// second even when the translation sits on a device pixel.
  WaveWindow get window {
    final raw = layers.live ? elapsed.value : 0.0;
    final elapsedS = raw.isFinite && raw > 0 ? raw : 0.0;
    return waveWindow(
      live: layers.live,
      spanS: layers.span,
      frameNow: layers.anchor,
      fixedT1: layers.anchor,
      elapsedS: elapsedS,
    );
  }

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty || layers.width <= 0 || layers.height <= 0) {
      return;
    }
    canvas.drawRect(layers.bounds, layers.backgroundPaint);
    if (layers.frame == null) {
      return;
    }
    final raw = layers.live ? elapsed.value : 0.0;
    final elapsedS = raw.isFinite && raw > 0 ? raw : 0.0;
    final shift = snapShiftPx(
      elapsedS: elapsedS,
      spanS: layers.span,
      width: layers.width,
      devicePixelRatio: layers.dpr,
    );
    for (final row in layers.rows) {
      // The clip is in screen space, so it is applied before the translate.
      // One clip per row keeps a sample past yMax out of the next row.
      canvas
        ..save()
        ..clipRect(row.clip)
        ..translate(-shift, 0);
      for (final mark in row.coverage) {
        _paintCoverage(canvas, mark);
      }
      final points = row.points;
      if (points != null) {
        canvas.drawRawPoints(PointMode.lines, points, layers.tracePaint);
      }
      canvas.restore();
      final label = row.label;
      if (label != null) {
        canvas
          ..save()
          ..clipRect(row.clip);
        final plate = row.labelPlate;
        if (plate != null) {
          canvas.drawRRect(plate, layers.labelBackgroundPaint);
        }
        label.paint(canvas, row.labelOffset);
        canvas.restore();
      }
      canvas.drawLine(
        row.separatorStart,
        row.separatorEnd,
        layers.separatorPaint,
      );
    }
    if (layers.rows.isEmpty && layers.axisBand > 0) {
      canvas.drawLine(layers.axisStart, layers.axisEnd, layers.separatorPaint);
    }
    if (layers.axisBand > 0) {
      _paintTicks(canvas, shift);
    }
  }

  void _paintCoverage(Canvas canvas, WaveCoverageMark mark) {
    if (mark.kind == WaveCoverageKind.loading) {
      canvas
        ..save()
        ..clipRect(mark.rect)
        ..drawRect(mark.rect, layers.loadingFillPaint);
      final hatch = mark.hatch;
      if (hatch != null) {
        canvas.drawPath(hatch, layers.loadingHatchPaint);
      }
      canvas.restore();
      return;
    }
    final paint = mark.kind == WaveCoverageKind.failed
        ? layers.failedPaint
        : layers.emptyPaint;
    canvas.drawRect(mark.rect, paint);
  }

  void _paintTicks(Canvas canvas, double shift) {
    var occupiedUntil = double.negativeInfinity;
    final width = layers.width;
    final plotBottom = layers.plotBottom;
    final baseline = layers.tickBaseline;
    for (final tick in layers.ticks) {
      final x = anchorX(
        t: tick.t,
        anchor: layers.anchor,
        span: layers.span,
        width: width,
      );
      if (!x.isFinite) {
        continue;
      }
      final screenX = x - shift;
      if (screenX < 0 || screenX > width) {
        continue;
      }
      final labelX = screenX + waveAxisLabelInset;
      final show = tickLabelFits(
        label: tick.label,
        labelWidth: tick.labelWidth,
        labelX: labelX,
        plotWidth: width,
        occupiedUntil: occupiedUntil,
        minGap: waveAxisLabelGap,
      );
      if (show) {
        occupiedUntil = labelX + tick.labelWidth;
      }
      final top = tick.major ? plotBottom : plotBottom + 4;
      canvas.drawLine(
        Offset(screenX, top),
        Offset(screenX, baseline),
        layers.tickPaint,
      );
      if (!show) {
        continue;
      }
      tickLabels
          .painterFor(tick.label)
          ?.paint(canvas, Offset(labelX, layers.tickLabelY));
    }
  }

  @override
  bool shouldRepaint(WaveStackPainter oldDelegate) {
    return !identical(layers, oldDelegate.layers) || style != oldDelegate.style;
  }
}
