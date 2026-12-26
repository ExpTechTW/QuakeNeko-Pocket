/// What stands around and over the curve of an XY row: titles with units, tick
/// labels, the metadata, reference curves, the peak and the direction of time.
library;

import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/app/theme/qn_theme.dart';
import 'package:quakeneko_pocket/core/display/chart_axis.dart';
import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/display/row_format.dart';
import 'package:quakeneko_pocket/core/display/significant.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/l10n/gen/desktop_text.dart';
import 'package:quakeneko_pocket/shared/wave/filter_text.dart';
import 'package:quakeneko_pocket/shared/wave/wave_plot.dart';
import 'package:quakeneko_pocket/shared/wave/xy.dart';

String _axis(AppLocalizations l10n, String key) =>
    desktopText(l10n, key) ?? key;

/// The values under a finger at [local] in a plot of [size]: East and North of
/// a particle motion; frequency, period and the curve's own level of a
/// spectrum, with the reference curves there.
String xyReadout(
  AppLocalizations l10n,
  QnfrXy xy,
  Offset local,
  Size size,
  double micro,
) {
  final layout = XyLayout.of(xy.plotKind, size, micro);
  final hit = xyAt(local, layout.rect, xy.scale);
  if (layout.kind == XyPlotKind.particle) {
    final x = hit == null ? dash : formatSignificant(hit.x, 3);
    final y = hit == null ? dash : formatSignificant(hit.y, 3);
    return '${_axis(l10n, xy.xLabel)} $x  ${_axis(l10n, xy.yLabel)} $y';
  }
  if (hit == null) {
    return l10n.xyReadoutSpectra(freq: dash, period: dash, db: dash);
  }
  final level = polylineAt(xy.samples, hit.x, xLog: xy.xLog) ?? hit.y;
  return [
    l10n.xyReadoutSpectra(
      freq: formatSignificant(hit.x, 3),
      period: formatSignificant(1 / hit.x, 3),
      db: formatTick(level, 1),
    ),
    for (final curve in xy.references)
      if (polylineAt(
            [
              for (final (x, y) in curve.points) ...[x, y],
            ],
            hit.x,
            xLog: xy.xLog,
          )
          case final value?)
        l10n.xyReadoutReference(name: curve.name, db: formatTick(value, 1)),
  ].join('  ');
}

/// The labels and marks of an XY row, laid over a plot of the same size.
class XyChrome extends StatelessWidget {
  /// The chrome of [row], or the reason it has no curve.
  const XyChrome({required this.row, required this.offsetSeconds, super.key});

  /// An XY row.
  final QnfrRow row;

  /// The display zone, seconds east of UTC.
  final double offsetSeconds;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) => _build(context, constraints.biggest),
  );

  Widget _build(BuildContext context, Size size) {
    final xy = row.xy;
    if (xy == null || size.isEmpty) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final text = context.qnText;
    if (row.count == 0) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Center(
          child: Text(
            xy.plotKind == XyPlotKind.particle && xy.missing.isNotEmpty
                ? l10n.xyMissing(channels: xy.missing.join(', '))
                : l10n.xyNoSamples,
            textAlign: TextAlign.center,
            style: text.smMuted,
          ),
        ),
      );
    }
    final micro = MediaQuery.textScalerOf(context)
        .scale(context.qnDensity.fontMicro);
    final layout = XyLayout.of(xy.plotKind, size, micro);
    final places = xyTitlePlaces(layout, size);
    final metrics = layout.metrics;
    final spectra = layout.kind == XyPlotKind.spectra;
    final xTitle = _axis(l10n, xy.xLabel);
    final yTitle = _axis(l10n, xy.yLabel);
    final muted = text.microMuted;
    final strong = text.micro.copyWith(fontWeight: FontWeight.w600);
    final baz = xy.event == null
        ? null
        : l10n.xyBaz(deg: _degrees(xy.event!.backAzimuthDeg));
    final peak = xy.peak;
    final marks = spectra
        ? spectraMarks(
            xy.scale,
            layout,
            references: [
              for (final curve in xy.references)
                (name: curve.name, points: curve.points),
            ],
            peak: peak,
            peakText: peak == null
                ? ''
                : l10n.xyPeak(
                    freq: formatSignificant(peak.$1, 3),
                    db: formatTick(peak.$2, 1),
                  ),
          )
        : null;
    final motion = spectra
        ? null
        : particleMarks(
            xy.scale,
            layout,
            row.samples,
            row.count,
            bazDeg: xy.event?.backAzimuthDeg,
            bazText: baz ?? '',
          );
    final meta = _meta(l10n, xy);
    final header = places.header;
    final side = places.side;
    return Stack(
      fit: StackFit.expand,
      children: [
        CustomPaint(painter: _MarksPainter(marks, motion, context.qnColors)),
        ..._ticks(context, layout, xy.scale, size, places, xTitle),
        if (places.xMaxWidth > 0)
          _XTitle(places: places, line: metrics.line, text: xTitle),
        if (!spectra)
          Positioned(
            left: places.y.dx,
            top: places.y.dy,
            width: math.max(0, size.width - places.y.dx - 4),
            height: metrics.line,
            child: _Line(yTitle, style: muted),
          ),
        if (header != null)
          Positioned(
            left: 4,
            right: 4,
            top: header,
            height: metrics.line,
            child: Row(
              spacing: 8,
              children: [
                Flexible(
                  child: _Line(
                    spectra ? yTitle : l10n.waveKindParticle,
                    style: strong,
                  ),
                ),
                Expanded(
                  flex: 2,
                  child: _Line(
                    [
                      meta.channels,
                      ?meta.window,
                      if (spectra) ?meta.welch,
                      ?meta.filter,
                      if (spectra) ?meta.response,
                      if (!spectra) ?meta.event,
                    ].join(' · '),
                    style: muted,
                  ),
                ),
                if (!spectra) _Legend(line: metrics.line),
              ],
            ),
          ),
        if (side != null)
          Positioned.fromRect(
            rect: side,
            child: _SideBlock(
              line: metrics.line,
              rows: math.max(0, (side.height / metrics.line).floor()),
              title: l10n.waveKindParticle,
              meta: meta,
            ),
          ),
        for (final mark in marks?.references ?? const <ReferenceMark>[])
          if (mark.label case final label?) _Plate(label),
        if (marks?.peak?.label case final label?) _Plate(label, strong: true),
        if (motion?.backAzimuth?.label case final label?) _Plate(label),
      ],
    );
  }

  Iterable<Widget> _ticks(
    BuildContext context,
    XyLayout layout,
    XyScale scale,
    Size size,
    XyTitlePlaces places,
    String xTitle,
  ) {
    final ticks = xyTicks(scale, layout);
    final metrics = layout.metrics;
    var x = xTickLabels(ticks, layout, scale, size.width);
    if (layout.kind == XyPlotKind.spectra && layout.compact) {
      // The end labels share the x title's line: keep them off the title.
      final half =
          math.min(places.xMaxWidth, xTitle.length * metrics.charWidth) / 2 + 4;
      final centre = places.x.dx;
      x = [
        for (final label in x)
          if (_boxOf(label, metrics) case final box
              when box.right < centre - half || box.left > centre + half)
            label,
      ];
    }
    final style = context.qnText.monoMicroMuted.copyWith(height: 1.1);
    return [
      for (final label in x)
        Positioned.fromRect(
          rect: _boxOf(label, metrics),
          child: _Line(label.text, style: style, anchor: label.anchor),
        ),
      for (final label in yTickLabels(ticks, layout, scale))
        Positioned(
          left: 0,
          top: label.at.dy - metrics.labelHeight / 2,
          width: math.max(0, label.at.dx),
          height: metrics.labelHeight,
          child: _Line(label.text, style: style, anchor: TickAnchor.end),
        ),
    ];
  }

  ({
    String channels,
    String? window,
    String? welch,
    String? filter,
    String? response,
    String? event,
  })
  _meta(AppLocalizations l10n, QnfrXy xy) {
    final names = xy.channels.isEmpty ? [row.label] : xy.channels;
    final channels = [
      for (final name in names)
        if (rowParts(name).channel case final channel when channel.isNotEmpty)
          channel,
    ].join('/');
    final station = rowParts(names.first).station;
    final (t0, t1) = (xy.t0, xy.t1);
    final welch = xy.welch;
    final filter = xy.filter;
    final event = xy.event;
    return (
      channels: channels.isEmpty ? station : '$station $channels',
      window: t0 == null || t1 == null
          ? null
          : '${localClock(t0, offsetSeconds)}–${localClock(t1, offsetSeconds)}'
                ' ${zoneLabel(offsetSeconds)}',
      welch: welch == null
          ? null
          : l10n.xyWelch(
              seconds: formatSignificant(welch.segmentS, 3),
              segments: welch.segments,
              overlap: (welch.overlap * 100).round(),
            ),
      filter: filter == null ? null : filterLabel(filter, l10n),
      response: switch (xy.response) {
        QnfrXyResponse.removed => l10n.xyResponseRemoved,
        QnfrXyResponse.missing => l10n.xyResponseMissing,
        QnfrXyResponse.outOfRange => l10n.xyResponseOutOfRange,
        QnfrXyResponse.unsupported => l10n.xyResponseUnsupported,
        null => null,
      },
      event: event == null
          ? null
          : l10n.xyEventBearing(
              deg: _degrees(event.backAzimuthDeg),
              km: event.distanceKm < 100
                  ? event.distanceKm.toStringAsFixed(1)
                  : event.distanceKm.round(),
            ),
    );
  }
}

int _degrees(double azimuth) => azimuth.round() % 360;

Rect _boxOf(TickLabel label, XyMetrics metrics) {
  final width = label.text.length * metrics.charWidth;
  final left = switch (label.anchor) {
    TickAnchor.start => label.at.dx,
    TickAnchor.middle => label.at.dx - width / 2,
    TickAnchor.end => label.at.dx - width,
  };
  return Rect.fromLTWH(left, label.at.dy, width, metrics.labelHeight);
}

/// One line that is cut where it does not fit.
class _Line extends StatelessWidget {
  const _Line(this.text, {required this.style, this.anchor = TickAnchor.start});

  final String text;
  final TextStyle style;
  final TickAnchor anchor;

  @override
  Widget build(BuildContext context) => Text(
    text,
    maxLines: 1,
    softWrap: false,
    overflow: TextOverflow.ellipsis,
    textAlign: switch (anchor) {
      TickAnchor.start => TextAlign.left,
      TickAnchor.middle => TextAlign.center,
      TickAnchor.end => TextAlign.right,
    },
    style: style,
  );
}

class _XTitle extends StatelessWidget {
  const _XTitle({required this.places, required this.line, required this.text});

  final XyTitlePlaces places;
  final double line;
  final String text;

  @override
  Widget build(BuildContext context) => Positioned(
    left: places.xBeside ? places.x.dx : places.x.dx - places.xMaxWidth / 2,
    top: places.x.dy,
    width: places.xMaxWidth,
    height: line,
    child: _Line(
      text,
      style: context.qnText.microMuted,
      anchor: places.xBeside ? TickAnchor.start : TickAnchor.middle,
    ),
  );
}

/// A label on a plate, so that it reads on the curve.
class _Plate extends StatelessWidget {
  const _Plate(this.label, {this.strong = false});

  final XyLabel label;
  final bool strong;

  @override
  Widget build(BuildContext context) => Positioned.fromRect(
    rect: label.box,
    child: DecoratedBox(
      decoration: BoxDecoration(
        color: context.qnColors.background.withValues(alpha: 0.85),
        borderRadius: QnRadius.allSmall,
      ),
      child: Center(
        child: Text(
          label.text,
          maxLines: 1,
          softWrap: false,
          overflow: TextOverflow.visible,
          style: strong
              ? context.qnText.monoMicro.copyWith(fontWeight: FontWeight.w600)
              : context.qnText.monoMicroMuted,
        ),
      ),
    ),
  );
}

/// The start of a particle motion is hollow, its end filled.
class _Legend extends StatelessWidget {
  const _Legend({required this.line});

  final double line;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.qnColors;
    Widget mark({required bool end}) => Container(
      width: 9,
      height: 9,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: end ? colors.trace : null,
        border: end ? null : Border.all(color: colors.trace, width: 2),
      ),
    );
    return SizedBox(
      height: line,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 4,
        children: [
          mark(end: false),
          Text(l10n.xyStart, style: context.qnText.microMuted),
          const SizedBox(width: 4),
          mark(end: true),
          Text(l10n.xyEnd, style: context.qnText.microMuted),
        ],
      ),
    );
  }
}

/// The title and metadata left of a particle square: the most important ones
/// that fit, in reading order.
class _SideBlock extends StatelessWidget {
  const _SideBlock({
    required this.line,
    required this.rows,
    required this.title,
    required this.meta,
  });

  final double line;
  final int rows;
  final String title;
  final ({
    String channels,
    String? window,
    String? welch,
    String? filter,
    String? response,
    String? event,
  })
  meta;

  @override
  Widget build(BuildContext context) {
    final text = context.qnText;
    final muted = text.microMuted;
    final lines = <(int, Widget)>[
      (
        0,
        _Line(title, style: text.micro.copyWith(fontWeight: FontWeight.w600)),
      ),
      (1, _Line(meta.channels, style: muted)),
      if (meta.window case final window?) (3, _Line(window, style: muted)),
      if (meta.filter case final filter?) (5, _Line(filter, style: muted)),
      if (meta.event case final event?) (4, _Line(event, style: muted)),
      (
        2,
        ClipRect(
          child: OverflowBox(
            alignment: AlignmentDirectional.centerStart,
            maxWidth: double.infinity,
            child: _Legend(line: line),
          ),
        ),
      ),
    ];
    final kept = ([
      for (final (rank, _) in lines) rank,
    ]..sort()).take(rows).toSet();
    return ClipRect(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final (rank, child) in lines)
            if (kept.contains(rank)) SizedBox(height: line, child: child),
        ],
      ),
    );
  }
}

/// Reference curves, the peak, and the marks of a particle motion.
class _MarksPainter extends CustomPainter {
  _MarksPainter(this.spectrum, this.motion, this.colors);

  final SpectraMarks? spectrum;
  final ParticleMarks? motion;
  final QnColors colors;

  @override
  void paint(Canvas canvas, Size size) {
    final trace = Paint()..color = colors.trace;
    final surface = Paint()..color = colors.background;
    for (final mark in spectrum?.references ?? const <ReferenceMark>[]) {
      _dashed(canvas, mark.path);
    }
    if (spectrum?.peak case final peak?) {
      canvas
        ..drawCircle(peak.at, 5, surface)
        ..drawCircle(peak.at, 3, trace);
    }
    if (motion?.backAzimuth case final line?) {
      _dashed(canvas, [line.from, line.to]);
    }
    if (motion?.start case final start?) {
      canvas
        ..drawCircle(start, 6.5, surface)
        ..drawCircle(
          start,
          3.5,
          Paint()
            ..color = colors.trace
            ..style = PaintingStyle.stroke
            ..strokeWidth = 2,
        );
    }
    if (motion?.end case final end?) {
      canvas
        ..drawCircle(end, 6.5, surface)
        ..drawCircle(end, 4.5, trace);
    }
  }

  /// 1.5 px, 6 on and 4 off, all along the line.
  void _dashed(Canvas canvas, List<Offset> points) {
    final paint = Paint()
      ..color = colors.mutedForeground
      ..strokeWidth = 1.5;
    paintDashes(canvas, points, paint, on: 6, off: 4);
  }

  @override
  bool shouldRepaint(_MarksPainter old) => true;
}

/// Draws the line through [points] as dashes of [on] with [off] between them,
/// the pattern carried over the corners.
void paintDashes(
  Canvas canvas,
  List<Offset> points,
  Paint paint, {
  required double on,
  required double off,
}) {
  final period = on + off;
  var phase = 0.0;
  for (var i = 1; i < points.length; i++) {
    final from = points[i - 1];
    final to = points[i];
    final length = (to - from).distance;
    if (!(length > 0) || !length.isFinite) continue;
    final way = (to - from) / length;
    var at = -phase;
    while (at < length) {
      final start = math.max(0.0, at);
      final end = math.min(length, at + on);
      if (end > start) {
        canvas.drawLine(from + way * start, from + way * end, paint);
      }
      at += period;
    }
    phase = (phase + length) % period;
  }
}
