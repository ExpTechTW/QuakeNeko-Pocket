/// A pen that remembers the texts it was given, and a canvas that remembers
/// the colours.
library;

import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';
import 'package:quakeneko_pocket/app/theme/qn_theme.dart';
import 'package:quakeneko_pocket/features/analysis/presentation/chart_pen.dart';

/// The sizes of the share image's charts, and near the page's.
const ChartType testType = ChartType(sm: 11, micro: 10);

/// One line that was drawn. [cut]: it did not fit and ends in an ellipsis.
typedef DrawnText = ({String text, bool cut, TextStyle style, Rect rect});

final class RecordingPen extends ChartPen {
  RecordingPen(QnColors colors, [ChartType type = testType])
    : super(RecordingCanvas(), colors, type);

  final List<DrawnText> drawn = [];

  /// Every colour a shape was drawn in, as 32 bits: a paint rounds what it is
  /// given.
  List<int> get used => (canvas as RecordingCanvas).used;

  List<String> get texts => [for (final line in drawn) line.text];

  @override
  void paintText(TextPainter painter, Offset offset) => drawn.add((
    text: painter.plainText,
    cut: painter.didExceedMaxLines,
    style: painter.text!.style!,
    rect: offset & painter.size,
  ));
}

final class RecordingCanvas implements Canvas {
  final List<int> used = [];

  @override
  dynamic noSuchMethod(Invocation invocation) {
    for (final argument in invocation.positionalArguments) {
      if (argument is ui.Paint) used.add(argument.color.toARGB32());
    }
    return null;
  }
}
