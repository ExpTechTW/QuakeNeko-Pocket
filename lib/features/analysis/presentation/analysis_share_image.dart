/// The picture of an analysis for sharing: the page's own view on a fixed
/// canvas of 2400 × 1760.
///
/// Every text, number, colour and chart is the view's, and the charts are drawn
/// by [drawChartPanel], so the picture and the page cannot differ. Only the
/// layout is this file's.
library;

import 'dart:math' as math;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/widgets.dart';
import 'package:quakeneko_pocket/app/theme/qn_colors.dart';
import 'package:quakeneko_pocket/core/display/intensity_scale.dart';
import 'package:quakeneko_pocket/core/engine/model/intensity.dart'
    show ReportTheme;
import 'package:quakeneko_pocket/features/analysis/domain/analysis_view.dart';
import 'package:quakeneko_pocket/features/analysis/presentation/analysis_charts.dart';
import 'package:quakeneko_pocket/features/analysis/presentation/chart_pen.dart';

/// The picture's size, px.
const Size analysisShareSize = Size(2400, 1760);

/// The desktop's compact chart sizes: the picture is the same at every density
/// and text size of the phone that made it.
const ChartType _type = ChartType(sm: 11, micro: 10);

/// How much larger than that the charts are.
const double _chartScale = 1.2;

const double _pad = 32;
final double _fullW = analysisShareSize.width - _pad * 2;
const double _gap = 12;
const double _headerY = 24;
const double _headerH = 74;
const double _bannerY = 110;
const double _bannerH = 44;
const double _cardsY = 166;
const double _cardsH = 104;
const double _bodyY = 284;

/// Room for the responses of three components.
const double _footerH = 156;
final double _footerY = analysisShareSize.height - 24 - _footerH;
final double _bodyH = _footerY - 14 - _bodyY;
const double _leftW = 1172;
const double _columnGap = 20;
const double _rightX = _pad + _leftW + _columnGap;
final double _rightW = _fullW - _leftW - _columnGap;
const double _fourierH = 280;
const double _responseH = 300;
const double _engineeringH = 330;

/// The picture of [view] in [theme], a PNG. [family] is the platform's
/// interface font.
Future<Uint8List> renderAnalysisShare(
  AnalysisView view, {
  required ReportTheme theme,
  String? family,
}) async {
  final recorder = ui.PictureRecorder();
  drawAnalysisShare(
    ChartPen(
      Canvas(recorder, Offset.zero & analysisShareSize),
      theme == ReportTheme.light ? QnColors.light : QnColors.dark,
      ChartType(sm: _type.sm, micro: _type.micro, family: family),
    ),
    view,
  );
  final picture = recorder.endRecording();
  final ui.Image image;
  try {
    image = await picture.toImage(
      analysisShareSize.width.round(),
      analysisShareSize.height.round(),
    );
  } finally {
    picture.dispose();
  }
  try {
    final data = await image.toByteData(format: ui.ImageByteFormat.png);
    return data!.buffer.asUint8List();
  } finally {
    image.dispose();
  }
}

/// Draws the picture of [view] with [pen].
void drawAnalysisShare(ChartPen pen, AnalysisView view) {
  pen.fill(Offset.zero & analysisShareSize, pen.colors.background);
  _Picture(pen, view)
    ..header()
    ..banner()
    ..cards()
    ..left()
    ..right()
    ..responses();
}

final class _Picture {
  _Picture(this.pen, this.view);

  final ChartPen pen;
  final AnalysisView view;

  QnColors get colors => pen.colors;

  TextStyle _sans(double size, int weight) =>
      pen.type.sans(size, _weight(weight));

  TextStyle _mono(double size, int weight) =>
      pen.type.mono(size, _weight(weight));

  static FontWeight _weight(int weight) => FontWeight.values[weight ~/ 100 - 1];

  /// One line, its middle at [y]. Gives back its width.
  double _text(
    String value,
    double x,
    double y,
    TextStyle style,
    Color color, {
    TextAlign align = TextAlign.left,
    double maxWidth = double.infinity,
  }) => pen.text(
    value,
    Offset(x, y),
    style,
    color: color,
    align: align,
    v: VAlign.middle,
    maxWidth: maxWidth,
  );

  void _box(
    Rect rect, {
    required Color fill,
    Color? line,
    double radius = 8,
    double lineWidth = 1.5,
  }) {
    final shape = RRect.fromRectAndRadius(
      rect,
      Radius.circular(math.min(radius, rect.shortestSide / 2)),
    );
    pen.canvas.drawRRect(shape, Paint()..color = fill);
    if (line == null) return;
    pen.canvas.drawRRect(
      shape,
      Paint()
        ..color = line
        ..style = PaintingStyle.stroke
        ..strokeWidth = lineWidth,
    );
  }

  void _card(Rect rect, [double radius = 8]) =>
      _box(rect, fill: colors.panel, line: colors.border, radius: radius);

  double _pillWidth(String label) => pen.measure(label, _sans(14, 600)) + 20;

  /// A small rounded label. Gives back where it ends.
  double _pill(
    double x,
    double y,
    String label, {
    Color? ink,
    Color? fill,
    Color? line,
  }) {
    final width = _pillWidth(label);
    _box(
      Rect.fromLTWH(x, y, width, 26),
      fill: fill ?? colors.raised,
      line: line ?? colors.border,
      radius: 4,
      lineWidth: 1,
    );
    _text(
      label,
      x + width / 2,
      y + 13,
      _sans(14, 600),
      ink ?? colors.foreground,
      align: TextAlign.center,
    );
    return x + width;
  }

  double _tonePill(double x, double y, String label, Tone tone) => _pill(
    x,
    y,
    label,
    fill: colors.tone(tone).withValues(alpha: 0.12),
    line: colors.tone(tone).withValues(alpha: 0.5),
  );

  /// A level in its colour, neutral for a scale without a value, with a ring
  /// where the colour is hard to see on [surface].
  void _badge(
    Rect rect,
    ScaleStyle? style,
    String label,
    double size,
    Color surface,
  ) {
    final ringed =
        style != null && scaleNeedsRing(style.bg, surface.toARGB32());
    _box(
      rect,
      fill: style == null ? colors.raised : Color(style.bg),
      line: ringed ? colors.chartRing : null,
      radius: math.min(8, rect.height / 4),
      lineWidth: scaleRing.width * _chartScale,
    );
    _text(
      label,
      rect.center.dx,
      rect.center.dy,
      _mono(size, 700),
      style == null ? colors.foreground : Color(style.fg),
      align: TextAlign.center,
    );
  }

  void _chart(ChartPanel panel, Rect rect) {
    pen.canvas
      ..save()
      ..translate(rect.left, rect.top)
      ..scale(_chartScale)
      ..clipRect(Offset.zero & rect.size / _chartScale);
    drawChartPanel(pen, rect.size / _chartScale, panel);
    pen.canvas.restore();
  }

  void header() {
    final header = view.header;
    _card(Rect.fromLTWH(_pad, _headerY, _fullW, _headerH), 10);
    _box(
      const Rect.fromLTWH(_pad + 18, _headerY + 18, 152, 38),
      fill: colors.accent,
      radius: 6,
    );
    _text(
      'QuakeNeko',
      _pad + 18 + 76,
      _headerY + 37,
      _sans(20, 700),
      colors.accentForeground,
      align: TextAlign.center,
    );

    const identX = _pad + 188;
    var x =
        identX +
        16 +
        _text(
          header.ident,
          identX,
          _headerY + 30,
          _mono(28, 700),
          colors.foreground,
        );
    x = _pill(x, _headerY + 17, header.mode, ink: colors.mutedForeground);
    _tonePill(
      x + 10,
      _headerY + 17,
      header.components.label,
      header.components.tone,
    );
    final samplingW = _text(
      header.sampling,
      _pad + _fullW - 20,
      _headerY + _headerH / 2,
      _mono(18, 500),
      colors.mutedForeground,
      align: TextAlign.right,
    );
    _text(
      [
        header.stationName,
        header.coords,
      ].nonNulls.where((part) => part.isNotEmpty).join('  ·  '),
      identX,
      _headerY + 57,
      _sans(17, 500),
      colors.mutedForeground,
      maxWidth: _pad + _fullW - 40 - samplingW - identX,
    );
  }

  /// How the numbers were calibrated, the span, and what the engine warns of.
  void banner() {
    final header = view.header;
    final tone = colors.tone(header.status.tone);
    const y = _bannerY + _bannerH / 2;
    final rect = Rect.fromLTWH(_pad, _bannerY, _fullW, _bannerH);
    _card(rect);
    _box(
      rect,
      fill: tone.withValues(alpha: 0.1),
      line: tone.withValues(alpha: 0.4),
    );
    pen.canvas.drawCircle(const Offset(_pad + 24, y), 7, Paint()..color = tone);

    var x = _pad + 42;
    x +=
        18 +
        _text(header.status.label, x, y, _sans(17, 600), colors.foreground);
    x += 24 + _text(header.span, x, y, _mono(15, 500), colors.mutedForeground);
    _text(
      header.warnings.join(' · '),
      x,
      y,
      _sans(15, 500),
      colors.warn,
      maxWidth: _pad + _fullW - 16 - x,
    );
  }

  void cards() {
    const gap = 14.0;
    const box = 70.0;
    final count = view.cards.length;
    final width = (_fullW - gap * (count - 1)) / count;
    for (final (i, card) in view.cards.indexed) {
      final left = _pad + i * (width + gap);
      _card(Rect.fromLTWH(left, _cardsY, width, _cardsH));
      _badge(
        Rect.fromLTWH(left + 16, _cardsY + (_cardsH - box) / 2, box, box),
        card.style,
        card.badge,
        switch (card.badge.length) {
          >= 4 => 19,
          3 => 22,
          _ => 28,
        },
        colors.panel,
      );
      final x = left + 16 + box + 14;
      void line(String text, double y, TextStyle style, Color color) => _text(
        text,
        x,
        _cardsY + y,
        style,
        color,
        maxWidth: left + width - x - 12,
      );
      line(card.title, 25, _sans(14, 600), colors.mutedForeground);
      line(card.primary, 55, _mono(25, 700), colors.foreground);
      line(card.sub, 83, _mono(13, 500), colors.mutedForeground);
    }
  }

  /// The series, as high as on the page in proportion.
  void left() {
    _card(Rect.fromLTWH(_pad, _bodyY, _leftW, _bodyH));
    const inner = 12.0;
    const gap = 10.0;
    final panels = [...view.waveforms, ...view.amplitudes];
    double weight(ChartPanel panel) =>
        panel is TriaxialPanel ? ChartHeight.triaxial : ChartHeight.amplitude;
    final total = panels.fold<double>(0, (sum, panel) => sum + weight(panel));
    final room = _bodyH - inner * 2 - gap * (panels.length - 1);
    var y = _bodyY + inner;
    for (final panel in panels) {
      final height = room * weight(panel) / total;
      _chart(panel, Rect.fromLTWH(_pad + inner, y, _leftW - inner * 2, height));
      y += height + gap;
    }
  }

  /// Fourier, the chosen response spectrum, the open engineering tab, and the
  /// tables.
  void right() {
    const inner = 12.0;
    const x = _rightX + inner;
    final width = _rightW - inner * 2;
    var y = _bodyY;

    _card(Rect.fromLTWH(_rightX, y, _rightW, _fourierH));
    _chart(
      view.fourier,
      Rect.fromLTWH(x, y + inner, width, _fourierH - inner * 2),
    );
    y += _fourierH + _gap;

    final response = view.response;
    _card(Rect.fromLTWH(_rightX, y, _rightW, _responseH));
    _text(
      response.heading,
      _rightX + 16,
      y + 23,
      _sans(15, 600),
      colors.mutedForeground,
    );
    for (final option in response.options) {
      if (option.id != response.mode) continue;
      _pill(
        _rightX + _rightW - 14 - _pillWidth(option.label),
        y + 10,
        option.label,
      );
    }
    _chart(
      response.panel,
      Rect.fromLTWH(x, y + 40, width, _responseH - 40 - inner),
    );
    y += _responseH + _gap;

    final engineering = view.engineering;
    final bands = engineering.lpgmBands;
    _card(Rect.fromLTWH(_rightX, y, _rightW, _engineeringH));
    for (final tab in engineering.tabs) {
      if (tab.id == engineering.tab) _pill(_rightX + 14, y + 10, tab.label);
    }
    const strip = 44.0;
    _chart(
      engineering.panel,
      Rect.fromLTWH(
        x,
        y + 42,
        width,
        _engineeringH - 42 - inner - (bands == null ? 0 : strip + 8),
      ),
    );
    if (bands != null) {
      _bands(
        bands,
        Rect.fromLTWH(x, y + _engineeringH - inner - strip, width, strip),
      );
    }
    y += _engineeringH + _gap;

    _tables(Rect.fromLTRB(_rightX, y, _rightX + _rightW, _bodyY + _bodyH));
  }

  void _bands(List<LpgmBandView> bands, Rect rect) {
    const gap = 8.0;
    final width = (rect.width - gap * (bands.length - 1)) / bands.length;
    for (final (i, band) in bands.indexed) {
      final x = rect.left + i * (width + gap);
      final y = rect.center.dy;
      _box(
        Rect.fromLTWH(x, rect.top, width, rect.height),
        fill: colors.background,
        line: colors.border,
        radius: 4,
      );
      _badge(
        Rect.fromLTWH(x + 8, y - 13, 26, 26),
        band.style,
        '${band.cls}',
        14,
        colors.background,
      );
      _text(band.label, x + 42, y, _mono(13, 600), colors.mutedForeground);
      _text(
        band.value,
        x + width - 8,
        y,
        _mono(14, 600),
        colors.foreground,
        align: TextAlign.right,
        maxWidth: width - 80,
      );
    }
  }

  void _tables(Rect rect) {
    _card(rect);
    final Rect(left: x, top: y, width: w, height: h) = rect;
    final half = (w * 0.52).roundToDouble();

    _text(view.peaks.title, x + 16, y + 20, _sans(15, 700), colors.foreground);
    final ends = [x + 300, x + 390, x + 480, x + half - 20];
    for (final (i, column) in view.peaks.columns.indexed) {
      _text(
        column,
        i == 0 ? x + 16 : ends[i - 1],
        y + 42,
        _sans(12, 600),
        colors.mutedForeground,
        align: i == 0 ? TextAlign.left : TextAlign.right,
        maxWidth: i == 0 ? 190 : 84,
      );
    }
    for (final (r, row) in view.peaks.rows.indexed) {
      final at = y + 64 + r * 22;
      pen.horizontal(x + 16, x + half - 20, at - 11, colors.chartGrid);
      _text(
        row.label,
        x + 16,
        at,
        _sans(13, 500),
        colors.mutedForeground,
        maxWidth: 200,
      );
      for (final (i, value) in row.values.indexed) {
        final vector = i == 3;
        _text(
          value,
          ends[i],
          at,
          _mono(13, vector ? 700 : 500),
          vector ? colors.foreground : colors.mutedForeground,
          align: TextAlign.right,
          maxWidth: 84,
        );
      }
    }

    final durationsY = y + h - 88;
    pen.vertical(x + half, y + 12, durationsY - 12, colors.border);

    final metricsX = x + half + 16;
    final column = (x + w - 14 - metricsX) / 2;
    _text(
      view.metrics.title,
      metricsX,
      y + 20,
      _sans(15, 700),
      colors.foreground,
    );
    for (final (i, item) in view.metrics.items.indexed) {
      final left = metricsX + i % 2 * column;
      final top = y + 44 + i ~/ 2 * 44;
      _text(
        item.key,
        left,
        top,
        _sans(12, 500),
        colors.mutedForeground,
        maxWidth: column - 10,
      );
      _text(
        item.value,
        left,
        top + 18,
        _mono(13, 600),
        colors.foreground,
        maxWidth: column - 10,
      );
    }

    _text(
      view.durations.title,
      x + 16,
      durationsY,
      _sans(15, 700),
      colors.foreground,
    );
    const gap = 6.0;
    final items = view.durations.items;
    final cellY = durationsY + 14;
    final cellH = rect.bottom - cellY - 10;
    final cellW =
        (w - 28 - gap * math.max(0, items.length - 1)) /
        math.max(1, items.length);
    for (final (i, item) in items.indexed) {
      final left = x + 14 + i * (cellW + gap);
      _box(
        Rect.fromLTWH(left, cellY, cellW, cellH),
        fill: colors.background,
        line: colors.border,
        radius: 4,
      );
      _badge(
        Rect.fromLTWH(left + 6, cellY + 6, 30, 20),
        item.style,
        item.level,
        12,
        colors.background,
      );
      for (final (line, text) in [item.cwa, item.jma].indexed) {
        _text(
          text,
          left + 6,
          cellY + 36 + line * 16,
          _mono(12, 500),
          colors.mutedForeground,
          maxWidth: cellW - 10,
        );
      }
    }
  }

  /// How each component was calibrated, and who made the picture.
  void responses() {
    final responses = view.responses;
    _card(Rect.fromLTWH(_pad, _footerY, _fullW, _footerH));
    const x = _pad + 16;
    final right = _pad + _fullW - 16;
    final titleY = _footerY + 22;

    final watermarkW = _text(
      view.header.watermark,
      right,
      titleY,
      _sans(14, 600),
      colors.foreground,
      align: TextAlign.right,
    );
    final titleW = _text(
      responses.title,
      x,
      titleY,
      _sans(15, 700),
      colors.foreground,
    );
    if (responses.deconv case final deconv?) {
      _text(
        deconv,
        x + titleW + 20,
        titleY,
        _mono(13, 500),
        colors.mutedForeground,
        maxWidth: right - watermarkW - 24 - (x + titleW + 20),
      );
    }

    final starts = [
      for (final dx in const [0, 70, 300, 600, 1300, 1840]) x + dx,
    ];
    double room(int i) =>
        (i + 1 < starts.length ? starts[i + 1] : right) - 12 - starts[i];
    for (final (i, column) in responses.columns.indexed) {
      final last = i >= starts.length;
      _text(
        column,
        last ? right : starts[i],
        _footerY + 48,
        _sans(12, 600),
        colors.mutedForeground,
        align: last ? TextAlign.right : TextAlign.left,
        maxWidth: last ? double.infinity : room(i),
      );
    }
    for (final (r, row) in responses.rows.indexed) {
      final y = _footerY + 74 + r * 26;
      void cell(int i, String value, Color color, [int weight = 500]) => _text(
        value,
        starts[i],
        y,
        _mono(13, weight),
        color,
        maxWidth: room(i),
      );
      cell(0, row.axis, colors.foreground, 700);
      cell(1, row.nslc, colors.foreground);
      final end = _tonePill(starts[2], y - 13, row.status, row.tone);
      if (row.temporary case final temporary?) {
        _pill(
          end + 6,
          y - 13,
          temporary,
          fill: colors.accent.withValues(alpha: 0.1),
          line: colors.accent.withValues(alpha: 0.5),
        );
      }
      cell(3, row.file, colors.mutedForeground);
      cell(4, row.epoch, colors.mutedForeground);
      cell(5, row.units, colors.foreground);
      _text(
        row.sensitivity,
        right,
        y,
        _mono(13, 500),
        colors.foreground,
        align: TextAlign.right,
      );
    }
  }
}
