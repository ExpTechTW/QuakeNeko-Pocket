import 'dart:ui' as ui;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/engine/model/moment_tensor.dart';
import 'package:quakeneko_pocket/features/inspector/domain/beachball.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Half the width of the picture, the ball's radius being 1: room for its rim.
const double _view = 1.08;

/// The ball of a focal mechanism, seen from above on the lower hemisphere, with
/// its P and T axes. Shaded where the first motion is up.
class Beachball extends StatelessWidget {
  /// The ball of [solution].
  const Beachball(this.solution, {this.size = 72, super.key});

  /// A CMT, or a W-phase solution.
  final CmtView solution;

  /// Its width and height.
  final double size;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.qnColors;
    final CmtView(:mt, :plane1, :plane2) = solution;
    final axes = principalAxes(mt);
    final style = context.qnText.monoMicro.copyWith(
      height: 1,
      fontWeight: FontWeight.w600,
      // It stands on the shaded parts too.
      shadows: [
        for (var i = 0; i < 2; i++)
          Shadow(color: colors.background, blurRadius: 2),
      ],
    );
    double place(double at) => (at + _view) / (2 * _view) * size;
    // The letter beside its dot, towards the centre so that it stays inside.
    Widget letter(String name, DiskPoint at) => Positioned(
      left: place(at.x),
      top: place(at.y),
      child: FractionalTranslation(
        translation: Offset(at.x > 0.35 ? -1.3 : 0.3, at.y > 0.35 ? -1.1 : 0.1),
        child: Text(name, textScaler: TextScaler.noScaling, style: style),
      ),
    );
    return Semantics(
      image: true,
      label: l10n.eventpanelBeachballLabel(
        strike: plane1.strike.round(),
        dip: plane1.dip.round(),
        rake: plane1.rake.round(),
      ),
      excludeSemantics: true,
      child: SizedBox.square(
        dimension: size,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned.fill(
              child: RepaintBoundary(
                child: CustomPaint(painter: BeachballPainter(solution, colors)),
              ),
            ),
            if (axes case (:final p, :final t)) ...[
              letter('P', p.onDisk),
              letter('T', t.onDisk),
            ],
          ],
        ),
      ),
    );
  }
}

/// Draws the ball. Its geometry is worked out when it paints, and it paints
/// only when the solution is another one.
class BeachballPainter extends CustomPainter {
  /// Draws [solution] in [colors].
  const BeachballPainter(this.solution, this.colors);

  /// The mechanism.
  final CmtView solution;

  /// The theme's colours.
  final QnColors colors;

  @override
  void paint(Canvas canvas, Size size) {
    final scale = size.shortestSide / (2 * _view);
    canvas
      ..save()
      ..translate(size.width / 2, size.height / 2)
      ..scale(scale);
    final disk = Rect.fromCircle(center: Offset.zero, radius: 1);
    final stroke = Paint()..style = PaintingStyle.stroke;
    canvas
      ..drawOval(disk, Paint()..color = colors.background)
      ..save()
      ..clipPath(Path()..addOval(disk));
    final shaded = Path();
    for (final run in compression(solution.mt)) {
      shaded.addRect(Rect.fromLTWH(run.x, run.y, run.width, run.height));
    }
    canvas.drawPath(
      shaded,
      Paint()..color = colors.accent.withValues(alpha: 0.85),
    );
    stroke
      ..color = colors.foreground.withValues(alpha: 0.8)
      ..strokeWidth = 0.045;
    for (final plane in [solution.plane1, solution.plane2]) {
      canvas.drawPoints(ui.PointMode.polygon, [
        for (final (:x, :y) in nodalPlane(plane)) Offset(x, y),
      ], stroke);
    }
    canvas
      ..restore()
      ..drawOval(
        disk,
        stroke
          ..color = colors.foreground.withValues(alpha: 0.75)
          ..strokeWidth = 0.055,
      );
    if (principalAxes(solution.mt) case (:final p, :final t)) {
      for (final axis in [p, t]) {
        final (:x, :y) = axis.onDisk;
        canvas
          ..drawCircle(Offset(x, y), 0.075, Paint()..color = colors.foreground)
          ..drawCircle(
            Offset(x, y),
            0.075,
            stroke
              ..color = colors.background
              ..strokeWidth = 0.035,
          );
      }
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(BeachballPainter old) =>
      colors != old.colors ||
      !listEquals(solution.mt, old.solution.mt) ||
      solution.plane1 != old.solution.plane1 ||
      solution.plane2 != old.solution.plane2;
}
