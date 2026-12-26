/// Text that a plot paints itself.
///
/// Labels that move with the trace cannot be widgets: each step of a live plot
/// would rebuild them. They are laid out once and painted where they belong.
library;

import 'package:material_ui/material_ui.dart';

/// Laid-out labels, kept by their text and style.
///
/// Belongs to the state of the widget that paints them; dispose it there.
final class PlotLabels {
  /// Keeps up to [limit] labels.
  PlotLabels({this.limit = 256});

  /// How many labels are kept before all are dropped.
  final int limit;

  final Map<(String, TextStyle), TextPainter> _painters = {};
  TextScaler _scaler = TextScaler.noScaling;

  /// The text size of the user, applied to every label from now on.
  set textScaler(TextScaler value) {
    if (value == _scaler) return;
    _clear();
    _scaler = value;
  }

  /// [text] in [style], laid out on one line.
  TextPainter of(String text, TextStyle style) {
    final key = (text, style);
    final known = _painters[key];
    if (known != null) return known;
    if (_painters.length >= limit) _clear();
    return _painters[key] = TextPainter(
      text: TextSpan(text: text, style: style),
      textDirection: TextDirection.ltr,
      textScaler: _scaler,
      maxLines: 1,
    )..layout();
  }

  /// Paints [text] with [align] of its box at [at]: `Alignment.topCenter`
  /// hangs it under the point.
  void paint(
    Canvas canvas,
    String text,
    TextStyle style,
    Offset at, {
    Alignment align = Alignment.topLeft,
  }) {
    if (text.isEmpty) return;
    final painter = of(text, style);
    painter.paint(canvas, at - align.alongSize(painter.size));
  }

  void _clear() {
    for (final painter in _painters.values) {
      painter.dispose();
    }
    _painters.clear();
  }

  /// Frees every label.
  void dispose() => _clear();
}
