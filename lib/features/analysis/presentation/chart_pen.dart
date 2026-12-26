/// A canvas with the few marks and one-line texts the analysis charts and their
/// share image are made of.
library;

import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:quakeneko_pocket/app/theme/qn_colors.dart';
import 'package:quakeneko_pocket/app/theme/qn_text.dart';

/// Which edge of a text's line stands at the given y.
enum VAlign {
  /// Its top.
  top,

  /// Its middle.
  middle,

  /// Its bottom.
  bottom,
}

/// The type a drawing uses: the page's at its density, or the share image's
/// fixed sizes.
@immutable
final class ChartType {
  /// [sm] is the titles' size, [micro] the labels'. [family] is the platform's
  /// interface font.
  const ChartType({required this.sm, required this.micro, this.family});

  /// The type of the page whose styles are [text], scaled as the system asks.
  ChartType.of(QnText text, TextScaler scaler)
    : sm = scaler.scale(text.density.fontSm),
      micro = scaler.scale(text.density.fontMicro),
      family = text.family;

  /// The titles' size.
  final double sm;

  /// The labels' size.
  final double micro;

  /// The interface font.
  final String? family;

  /// Interface text. A line is exactly as high as its size, so a text stands
  /// where its y says in every script.
  TextStyle sans(double size, [FontWeight weight = FontWeight.w400]) =>
      TextStyle(
        fontFamily: family,
        fontSize: size,
        height: 1,
        leadingDistribution: TextLeadingDistribution.even,
        letterSpacing: 0,
        fontWeight: weight,
      );

  /// Figures and codes.
  TextStyle mono(double size, [FontWeight weight = FontWeight.w400]) =>
      TextStyle(
        fontFamily: monoFontFamily,
        fontFamilyFallback: monoFontFallback,
        fontFeatures: const [FontFeature.tabularFigures()],
        fontSize: size,
        height: 1,
        leadingDistribution: TextLeadingDistribution.even,
        letterSpacing: 0,
        fontWeight: weight,
      );

  @override
  bool operator ==(Object other) =>
      other is ChartType &&
      other.sm == sm &&
      other.micro == micro &&
      other.family == family;

  @override
  int get hashCode => Object.hash(sm, micro, family);
}

/// Draws on [canvas] in the theme of [colors].
class ChartPen {
  /// With the sizes of [type].
  ChartPen(this.canvas, this.colors, this.type);

  /// What is drawn on.
  final Canvas canvas;

  /// The theme's colours.
  final QnColors colors;

  /// The sizes of the texts.
  final ChartType type;

  /// The width of [text] in [style].
  double measure(String text, TextStyle style) {
    final painter = _layout(text, style, double.infinity);
    final width = painter.width;
    painter.dispose();
    return width;
  }

  /// [text] with [at] at its [align] and [v] edges, cut with an ellipsis at
  /// [maxWidth]. Gives back the width drawn. On a [plate] of the panel's colour
  /// that many pixels high, it reads over data and grid lines alike.
  double text(
    String text,
    Offset at,
    TextStyle style, {
    required Color color,
    TextAlign align = TextAlign.left,
    VAlign v = VAlign.top,
    double maxWidth = double.infinity,
    double? plate,
  }) {
    if (text.isEmpty || maxWidth <= 0) return 0;
    final painter = _layout(text, style.copyWith(color: color), maxWidth);
    final width = painter.width;
    final height = painter.height;
    final left = switch (align) {
      TextAlign.right || TextAlign.end => at.dx - width,
      TextAlign.center => at.dx - width / 2,
      _ => at.dx,
    };
    final top = switch (v) {
      VAlign.top => at.dy,
      VAlign.middle => at.dy - height / 2,
      VAlign.bottom => at.dy - height,
    };
    if (plate != null) {
      fill(
        Rect.fromLTWH(left - 3, top + height / 2 - plate / 2, width + 6, plate),
        colors.panel.withValues(alpha: 0.85),
      );
    }
    paintText(painter, Offset(left, top));
    painter.dispose();
    return width;
  }

  /// Puts one laid out line on the canvas. A test reads what it was given.
  @protected
  void paintText(TextPainter painter, Offset offset) =>
      painter.paint(canvas, offset);

  TextPainter _layout(String text, TextStyle style, double maxWidth) =>
      TextPainter(
        text: TextSpan(text: text, style: style),
        textDirection: TextDirection.ltr,
        maxLines: 1,
        ellipsis: '…',
      )..layout(maxWidth: maxWidth);

  /// A filled rectangle.
  void fill(Rect rect, Color color) =>
      canvas.drawRect(rect, Paint()..color = color);

  /// The outline of [rect], on whole pixels.
  void frame(Rect rect, Color color, [double width = 1]) => canvas.drawRect(
    Rect.fromLTRB(
      crisp(rect.left),
      crisp(rect.top),
      crisp(rect.right),
      crisp(rect.bottom),
    ),
    _stroke(color, width),
  );

  /// A level line at [y].
  void horizontal(double x0, double x1, double y, Color color) => canvas
      .drawLine(Offset(x0, crisp(y)), Offset(x1, crisp(y)), _stroke(color, 1));

  /// An upright line at [x].
  void vertical(double x, double y0, double y1, Color color) => canvas.drawLine(
    Offset(crisp(x), y0),
    Offset(crisp(x), y1),
    _stroke(color, 1),
  );

  /// A reference line: 1.5 px, 6 on and 4 off, in the label colour. [from] and
  /// [to] are on one level or one upright.
  void reference(Offset from, Offset to) {
    final a = from.dy == to.dy
        ? Offset(from.dx, crisp(from.dy))
        : Offset(crisp(from.dx), from.dy);
    final length = (to - from).distance;
    if (length <= 0) return;
    final step = (to - from) / length;
    final path = Path();
    for (var at = 0.0; at < length; at += 10) {
      final start = a + step * at;
      final end = a + step * math.min(at + 6, length);
      path
        ..moveTo(start.dx, start.dy)
        ..lineTo(end.dx, end.dy);
    }
    canvas.drawPath(path, _stroke(colors.mutedForeground, 1.5));
  }

  /// The outline of [path].
  void stroke(Path path, Color color, double width) => canvas.drawPath(
    path,
    _stroke(color, width)..strokeJoin = StrokeJoin.round,
  );

  /// The middle of the pixel that [value] is on, where a 1 px line is sharp.
  static double crisp(double value) => value.roundToDouble() + 0.5;

  static Paint _stroke(Color color, double width) => Paint()
    ..color = color
    ..style = PaintingStyle.stroke
    ..strokeWidth = width;
}
