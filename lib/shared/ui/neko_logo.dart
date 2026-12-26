/// The app's mark: a cat's head with a seismic pulse across it.
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/app/theme/qn_theme.dart';

/// The mark, [size] logical pixels wide and high. It says nothing aloud: the
/// app's name stands beside it, or in the label of what holds it.
class NekoLogo extends StatelessWidget {
  /// The mark at [size].
  const NekoLogo({required this.size, super.key});

  /// Its width and height.
  final double size;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: CustomPaint(
      size: Size.square(size),
      painter: _LogoPainter(
        line: context.qnColors.foreground,
        accent: context.qnColors.accent,
      ),
    ),
  );
}

/// Draws the desktop's mark, whose drawing is 32 units wide.
class _LogoPainter extends CustomPainter {
  _LogoPainter({required this.line, required this.accent});

  final Color line;
  final Color accent;

  static final Path _head = Path()
    ..moveTo(5.5, 14.2)
    ..lineTo(5.5, 6.2)
    ..cubicTo(5.5, 5.3, 6.5, 4.8, 7.2, 5.4)
    ..lineTo(12.1, 9.4)
    ..cubicTo(13.3, 9, 14.6, 8.8, 16, 8.8)
    ..cubicTo(17.4, 8.8, 18.7, 9, 19.9, 9.4)
    ..lineTo(24.8, 5.4)
    ..cubicTo(25.5, 4.8, 26.5, 5.3, 26.5, 6.2)
    ..lineTo(26.5, 14.2)
    ..cubicTo(27.5, 15.8, 28, 17.5, 28, 19.3)
    ..cubicTo(28, 24.4, 22.8, 27.8, 16, 27.8)
    ..cubicTo(9.2, 27.8, 4, 24.4, 4, 19.3)
    ..cubicTo(4, 17.5, 4.5, 15.8, 5.5, 14.2)
    ..close();

  static final Path _ears = Path()
    ..addPolygon(const [
      Offset(7.8, 11.4),
      Offset(7.8, 8.5),
      Offset(10.4, 10.6),
    ], false)
    ..addPolygon(const [
      Offset(24.2, 11.4),
      Offset(24.2, 8.5),
      Offset(21.6, 10.6),
    ], false);

  static final Path _nose = Path()
    ..addPolygon(const [
      Offset(14.9, 18.2),
      Offset(17.1, 18.2),
      Offset(16, 19.5),
    ], true);

  static final Path _pulse = Path()
    ..addPolygon(const [
      Offset(5.6, 22.2),
      Offset(10.8, 22.2),
      Offset(12.5, 20.1),
      Offset(14.4, 24.6),
      Offset(16.3, 19.4),
      Offset(18.1, 24.1),
      Offset(19.6, 21.4),
      Offset(21, 22.2),
      Offset(26.4, 22.2),
    ], false);

  @override
  void paint(Canvas canvas, Size size) {
    Paint stroke(Color color, double width) => Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..color = color;
    canvas
      ..save()
      ..scale(size.width / 32)
      ..drawPath(_head, Paint()..color = line.withValues(alpha: 0.12))
      ..drawPath(_head, stroke(line, 1.75))
      ..drawPath(_ears, stroke(accent, 1.4))
      ..drawCircle(const Offset(11.8, 15.8), 1.45, Paint()..color = line)
      ..drawCircle(const Offset(20.2, 15.8), 1.45, Paint()..color = line)
      ..drawPath(_nose, Paint()..color = accent)
      ..drawPath(_pulse, stroke(accent, 1.65))
      ..restore();
  }

  @override
  bool shouldRepaint(_LogoPainter oldDelegate) =>
      oldDelegate.line != line || oldDelegate.accent != accent;
}
