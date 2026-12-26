/// What stands on the traces: picks, arrivals, axes, captions, read heads.
library;

import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/app/theme/qn_theme.dart';
import 'package:quakeneko_pocket/core/display/channel_status.dart';
import 'package:quakeneko_pocket/core/display/chart_axis.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/core/engine/model/nslc.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/wave/domain/row_axis.dart';
import 'package:quakeneko_pocket/features/wave/domain/spectro_axis.dart';
import 'package:quakeneko_pocket/features/wave/domain/wave_marks.dart';
import 'package:quakeneko_pocket/features/wave/domain/wave_rows.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/read_progress.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/stage_touch.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/status.dart';
import 'package:quakeneko_pocket/shared/wave/plot_edges.dart';
import 'package:quakeneko_pocket/shared/wave/plot_geometry.dart';
import 'package:quakeneko_pocket/shared/wave/plot_labels.dart';

/// What the page knows about the rows of one frame, prepared when it changes.
@immutable
final class StageScene {
  /// The rows of [frame], each [rowPx] tall.
  const StageScene({
    required this.frame,
    required this.rowPx,
    required this.marks,
    required this.autoMarks,
    required this.selectedPick,
    required this.stale,
    required this.live,
  });

  /// What the plot draws.
  final QnfrFrame frame;

  /// How tall one row is.
  final double rowPx;

  /// The workspace's picks, by station.
  final Map<String, List<WaveMark>> marks;

  /// The auto monitor's, by station.
  final Map<String, List<WaveMark>> autoMarks;

  /// The pick with the ring.
  final String? selectedPick;

  /// Whether the origin is older than its picks: its arrivals are then too.
  final bool stale;

  /// Whether this is the monitor wall, where a row can stop.
  final bool live;
}

/// The words and styles of the overlay.
@immutable
final class StageLook {
  /// Taken from [context].
  factory StageLook.of(BuildContext context) {
    final text = context.qnText;
    final l10n = AppLocalizations.of(context);
    final micro = MediaQuery.textScalerOf(context)
        .scale(context.qnDensity.fontMicro);
    return StageLook._(
      colors: context.qnColors,
      dpr: MediaQuery.devicePixelRatioOf(context),
      dark: Theme.of(context).brightness == Brightness.dark,
      charPx: micro * monoCharEm,
      labelPx: (micro * 1.3).ceilToDouble(),
      micro: text.micro.copyWith(height: 1.3),
      mono: text.monoMicro.copyWith(height: 1.3),
      small: text.sm,
      monoSmall: text.monoSm,
      captions: {
        CoverageCaption.loading: l10n.wavesArchiveLoading,
        CoverageCaption.empty: l10n.wavesArchiveEmpty,
        CoverageCaption.failed: l10n.wavesFailed,
      },
      frequency: l10n.waveAxisFrequency,
      reference: l10n.waveSpectroDbRef,
      delayed: (seconds) => l10n.liveHealthLag(s: '$seconds'),
    );
  }

  const StageLook._({
    required this.colors,
    required this.dpr,
    required this.dark,
    required this.charPx,
    required this.labelPx,
    required this.micro,
    required this.mono,
    required this.small,
    required this.monoSmall,
    required this.captions,
    required this.frequency,
    required this.reference,
    required this.delayed,
  });

  /// The theme's.
  final QnColors colors;

  /// Device pixels per logical one.
  final double dpr;

  /// Whether the theme is dark.
  final bool dark;

  /// How wide one digit of a tick label is.
  final double charPx;

  /// How tall one is.
  final double labelPx;

  /// Words on an axis.
  final TextStyle micro;

  /// Figures on an axis.
  final TextStyle mono;

  /// A caption.
  final TextStyle small;

  /// The figure of a warning.
  final TextStyle monoSmall;

  /// The words of a stretch without data.
  final Map<CoverageCaption, String> captions;

  /// The name of the frequency axis.
  final String frequency;

  /// What the spectrogram's decibels are relative to.
  final String reference;

  /// What a row says whose data stopped.
  final String Function(int seconds) delayed;

  /// The colour of [mark].
  Color markColor(WaveMark mark) => mark.owner == MarkOwner.unassociated
      ? colors.mutedForeground
      : phaseColor(mark.phase);

  /// The colour of a picked [phase].
  Color phaseColor(String phase) =>
      phase == 'S' ? colors.phaseS : colors.phaseP;

  /// The colour of a predicted [phase].
  Color arrivalColor(String phase) =>
      phase == 'S' ? colors.phaseSPred : colors.phasePPred;

  @override
  bool operator ==(Object other) =>
      other is StageLook &&
      other.colors == colors &&
      other.dpr == dpr &&
      other.dark == dark &&
      other.charPx == charPx &&
      other.labelPx == labelPx &&
      other.mono == mono &&
      other.small == small &&
      other.frequency == frequency;

  @override
  int get hashCode => Object.hash(colors, dpr, dark, charPx, frequency);
}

/// The stretches of [row] without data that have words, with where they are in
/// view on a plot [width] wide, and whether the words fit there.
List<({CoverageCaption caption, double left, double right, bool fits})>
captionsOf(
  QnfrRow row,
  PlotEdges edges,
  double width,
  double Function(CoverageCaption caption) textWidth,
) {
  if (row.mode == QnfrMode.xy || !edges.isValid) return const [];
  return [
    for (final span in row.coverage)
      if (CoverageCaption.of(span.state) case final caption?)
        // On a spectrogram the hatch alone says that it is loading.
        if (row.mode != QnfrMode.spectrogram ||
            caption != CoverageCaption.loading)
          if ((
                math.max(0.0, edges.xOf(span.t0, width)),
                math.min(width, edges.xOf(span.t1, width)),
              )
              case (final left, final right) when right > left)
            (
              caption: caption,
              left: left,
              right: right,
              fits: right - left >= textWidth(caption) + 16,
            ),
  ];
}

/// Paints a [StageScene] over the plot.
///
/// It is painted and not built: on a live plot everything here moves with
/// every pixel, and only the paint is done again then.
class StageOverlayPainter extends CustomPainter {
  /// Paints [scene] at the time [edges] says, scrolled by [scroll].
  StageOverlayPainter({
    required this.scene,
    required this.look,
    required this.labels,
    required this.edges,
    required this.scroll,
    required this.scan,
    required this.cursor,
    required this.touch,
    required this.hovered,
  }) : super(
         repaint: Listenable.merge([
           edges,
           scroll,
           scan,
           cursor,
           touch,
           hovered,
         ]),
       );

  /// The rows.
  final StageScene scene;

  /// Colours, words and sizes.
  final StageLook look;

  /// The laid-out text.
  final PlotLabels labels;

  /// The time across the plot.
  final ValueListenable<PlotEdges> edges;

  /// How far the rows are scrolled.
  final ScrollController scroll;

  /// What the engine is reading.
  final ValueListenable<ReadScan?> scan;

  /// The crosshair.
  final ValueListenable<Cursor?> cursor;

  /// The drag in progress.
  final ValueListenable<StageTouch?> touch;

  /// The pick under a mouse pointer.
  final ValueListenable<String?> hovered;

  QnColors get _colors => look.colors;

  @override
  bool shouldRepaint(StageOverlayPainter old) =>
      !identical(old.scene, scene) || old.look != look;

  double _snap(double x) => (x * look.dpr).roundToDouble() / look.dpr;

  @override
  void paint(Canvas canvas, Size size) {
    final rows = scene.frame.rows;
    final rowPx = scene.rowPx;
    final at = edges.value.snapped(size.width * look.dpr);
    if (rows.isEmpty || !(rowPx > 0) || !at.isValid || size.isEmpty) return;
    final scrolled = scroll.hasClients ? scroll.positions.first.pixels : 0.0;
    final first = math.max(0, (scrolled / rowPx).floor());
    final last = math.min(
      rows.length - 1,
      ((scrolled + size.height) / rowPx).ceil() - 1,
    );
    canvas
      ..save()
      ..clipRect(Offset.zero & size);
    for (var index = first; index <= last; index++) {
      final box = Rect.fromLTWH(0, index * rowPx - scrolled, size.width, rowPx);
      _paintRow(canvas, rows[index], box, at);
    }
    if (touch.value case BoxTouch(:final from, :final to)) {
      final box = Rect.fromLTRB(
        math.min(from, to),
        0,
        math.max(from, to),
        size.height,
      );
      final side = Paint()..color = _colors.accent.withValues(alpha: 0.7);
      canvas
        ..drawRect(box, Paint()..color = _colors.accent.withValues(alpha: 0.15))
        ..drawRect(Rect.fromLTWH(box.left, 0, 1, size.height), side)
        ..drawRect(Rect.fromLTWH(box.right - 1, 0, 1, size.height), side);
    }
    canvas.restore();
  }

  void _paintRow(Canvas canvas, QnfrRow row, Rect box, PlotEdges at) {
    if (scan.value case final scan?) _paintRead(canvas, row, box, at, scan);
    if (row.mode == QnfrMode.xy) return;
    final stopped = scene.live ? stoppedForS(row.latencyS) : null;
    _paintAmplitude(canvas, row, box, withZero: stopped == null);
    for (final item in captionsOf(
      row,
      at,
      box.width,
      (caption) => labels.of(look.captions[caption]!, look.small).width,
    )) {
      if (!item.fits) continue;
      labels.paint(
        canvas,
        look.captions[item.caption]!,
        look.small.copyWith(
          color: item.caption == CoverageCaption.failed
              ? _colors.danger
              : _colors.mutedForeground,
        ),
        Offset((item.left + item.right) / 2, box.center.dy),
        align: Alignment.center,
      );
    }
    _paintMarks(canvas, row, box, at);
    if (row.grid case final grid? when row.mode == QnfrMode.spectrogram) {
      _paintFrequencies(canvas, grid, box, withReference: stopped == null);
    }
    _paintCrosshair(canvas, box, at);
    if (stopped != null) _paintStopped(canvas, box, stopped);
  }

  /// What the engine has not read yet is dimmed; its position is a line.
  void _paintRead(
    Canvas canvas,
    QnfrRow row,
    Rect box,
    PlotEdges at,
    ReadScan scan,
  ) {
    final read = scan.row(
      row.label,
      timeAxis: row.mode != QnfrMode.xy,
      edges: at,
    );
    if (!scan.monitor) {
      final veil = Paint()..color = _colors.background.withValues(alpha: 0.3);
      for (final part in read.dims) {
        canvas.drawRect(
          Rect.fromLTRB(
            part.from * box.width,
            box.top,
            part.to * box.width,
            box.bottom,
          ),
          veil,
        );
      }
    }
    if (read.head case final head?) {
      canvas.drawRect(
        Rect.fromLTWH(_snap(head * box.width), box.top, 1, box.height),
        Paint()..color = _colors.accent,
      );
    }
  }

  /// A plate of the panel's colour with [text] on it, so that it reads over a
  /// trace and over any colour map.
  void _plate(
    Canvas canvas,
    String text,
    TextStyle style,
    Offset at, {
    required Alignment align,
    double alpha = 0.7,
    double pad = 2,
  }) {
    final size = labels.of(text, style).size;
    final box = (at - align.alongSize(size)) & size;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(box.left - pad, box.top, box.right + pad, box.bottom),
        const Radius.circular(2),
      ),
      Paint()..color = _colors.panel.withValues(alpha: alpha),
    );
    labels.paint(canvas, text, style, box.topLeft);
  }

  void _paintAmplitude(
    Canvas canvas,
    QnfrRow row,
    Rect box, {
    required bool withZero,
  }) {
    final style = look.mono.copyWith(color: _colors.mutedForeground);
    for (final tick in amplitudeTicks(
      row,
      rowPx: box.height,
      insetPx: traceInset(box.height, look.dpr),
      labelPx: look.labelPx,
      withZero: withZero,
    )) {
      _plate(
        canvas,
        tick.text,
        style,
        Offset(box.right - 4, box.top + tick.center),
        align: Alignment.centerRight,
      );
    }
  }

  void _paintMarks(Canvas canvas, QnfrRow row, Rect box, PlotEdges at) {
    final station = stationOf(row.label);
    final moving = touch.value;
    final (:picks, :arrivals) = marksInView(row, [
      ...?scene.autoMarks[station],
      for (final mark in scene.marks[station] ?? const <WaveMark>[])
        if (moving is MoveTouch && moving.mark.id == mark.id)
          mark.at(moving.time)
        else
          mark,
    ], at);
    for (final arrival in arrivals) {
      _paintArrival(canvas, arrival, box, at);
    }
    // The current event's stand over the others', the selected one over all.
    int rank(WaveMark mark) => mark.id == scene.selectedPick
        ? 2
        : mark.owner == MarkOwner.current
        ? 1
        : 0;
    for (var level = 0; level <= 2; level++) {
      for (final mark in picks) {
        if (rank(mark) != level) continue;
        _paintPick(
          canvas,
          mark,
          box,
          at,
          own: mark.nslc == row.label,
          strong:
              mark.id == hovered.value ||
              moving is MoveTouch && moving.mark.id == mark.id,
        );
      }
    }
  }

  void _paintDashes(
    Canvas canvas,
    double x,
    double width,
    Rect box,
    Paint ink,
  ) {
    for (var y = box.top; y < box.bottom; y += 6) {
      canvas.drawRect(
        Rect.fromLTRB(x, y, x + width, math.min(y + 3, box.bottom)),
        ink,
      );
    }
  }

  void _paintArrival(
    Canvas canvas,
    QnfrArrival arrival,
    Rect box,
    PlotEdges at,
  ) {
    final color = look
        .arrivalColor(arrival.phase)
        .withValues(
          alpha: scene.stale
              ? 0.3
              : look.dark
              ? 0.6
              : 0.7,
        );
    final x = _snap(at.xOf(arrival.time, box.width));
    _paintDashes(canvas, x, 1, box, Paint()..color = color);
    labels.paint(
      canvas,
      '~${arrival.phase}',
      look.mono.copyWith(color: color, height: 1, fontWeight: FontWeight.w500),
      Offset(x + 4, box.bottom - 3),
      align: Alignment.bottomLeft,
    );
  }

  /// The label is filled on the channel the pick was made on, and only framed
  /// on the station's other rows. [strong] is one that is moved or pointed at.
  void _paintPick(
    Canvas canvas,
    WaveMark mark,
    Rect box,
    PlotEdges at, {
    required bool own,
    required bool strong,
  }) {
    final faded = mark.owner == MarkOwner.other ? 0.45 : 1.0;
    final ink = look.markColor(mark).withValues(alpha: faded);
    final selected = mark.id == scene.selectedPick;
    final width = strong ? 3.0 : 1.0;
    final x = _snap(at.xOf(mark.time, box.width)) - (strong ? 1 : 0);
    if (mark.owner == MarkOwner.unassociated) {
      _paintDashes(canvas, x, width, box, Paint()..color = ink);
    } else {
      canvas.drawRect(
        Rect.fromLTWH(x, box.top, width, box.height),
        Paint()..color = ink,
      );
    }
    final filled = own || strong;
    final style = look.mono.copyWith(
      color: filled ? _colors.background.withValues(alpha: faded) : ink,
      height: 1.1,
      fontWeight: FontWeight.w600,
    );
    final size = labels.of(mark.label, style).size;
    final plate = Rect.fromLTWH(
      x + 4,
      box.top + 2,
      size.width + 8,
      size.height,
    );
    final shape = RRect.fromRectAndRadius(plate, const Radius.circular(2));
    final frame = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    canvas
      ..drawRRect(
        shape,
        Paint()
          ..color = filled
              ? ink
              : _colors.background.withValues(alpha: 0.75 * faded),
      )
      ..drawRRect(shape.deflate(0.5), frame..color = ink);
    if (selected) {
      canvas.drawRRect(shape.inflate(1.5), frame..color = _colors.foreground);
    }
    labels.paint(
      canvas,
      mark.label,
      style,
      plate.center,
      align: Alignment.center,
    );
  }

  void _paintFrequencies(
    Canvas canvas,
    QnfrGrid grid,
    Rect box, {
    required bool withReference,
  }) {
    final axis = spectroAxis(
      grid,
      rowPx: box.height,
      title: look.frequency,
      charPx: look.charPx,
      labelPx: look.labelPx,
    );
    if (axis.hasTitle) {
      // Turned as a whole, so that Chinese turns with the Latin.
      canvas
        ..save()
        ..translate(2 + look.labelPx / 2, box.center.dy)
        ..rotate(-math.pi / 2);
      _plate(
        canvas,
        look.frequency,
        look.micro,
        Offset.zero,
        align: Alignment.center,
        pad: 4,
      );
      canvas.restore();
    }
    for (final place in axis.places) {
      _plate(
        canvas,
        place.text,
        look.mono,
        Offset(axis.labelLeft + 2, box.top + place.center),
        align: Alignment.centerLeft,
      );
    }
    if (withReference && grid.freqTicks.isNotEmpty && box.height >= 48) {
      _plate(
        canvas,
        look.reference,
        look.mono,
        Offset(box.right - 4, box.top + 2),
        align: Alignment.topRight,
      );
    }
  }

  void _paintCrosshair(Canvas canvas, Rect box, PlotEdges at) {
    final time = switch (touch.value) {
      MoveTouch(:final time) => time,
      _ => cursor.value?.t ?? double.nan,
    };
    if (!time.isFinite || time < at.left || time > at.right) return;
    canvas.drawRect(
      Rect.fromLTWH(_snap(at.xOf(time, box.width)), box.top, 1, box.height),
      Paint()..color = _colors.foreground.withValues(alpha: 0.5),
    );
  }

  /// A live row whose data stopped says so at its right end.
  void _paintStopped(Canvas canvas, Rect box, int seconds) {
    final text = look.delayed(seconds);
    final style = look.monoSmall.copyWith(color: _colors.warn);
    final icon = StatusLevel.warn.icon;
    final glyph = String.fromCharCode(icon.codePoint);
    final shape = TextStyle(
      fontFamily: icon.fontFamily,
      package: icon.fontPackage,
      fontSize: style.fontSize,
      height: 1,
      color: _colors.warn,
    );
    final words = labels.of(text, style).size;
    final mark = labels.of(glyph, shape).size;
    final plate = Rect.fromCenter(
      center: Offset(
        box.right - 8 - (words.width + mark.width + 4) / 2,
        box.center.dy,
      ),
      width: words.width + mark.width + 12,
      height: math.max(words.height, mark.height),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(plate, const Radius.circular(3)),
      Paint()..color = _colors.panel.withValues(alpha: 0.85),
    );
    labels
      ..paint(
        canvas,
        glyph,
        shape,
        plate.centerLeft + const Offset(4, 0),
        align: Alignment.centerLeft,
      )
      ..paint(
        canvas,
        text,
        style,
        plate.centerRight - const Offset(4, 0),
        align: Alignment.centerRight,
      );
  }
}
