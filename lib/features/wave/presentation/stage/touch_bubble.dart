/// What a finger on the plot covers, shown beside it.
library;

import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/display/row_format.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/stage_controller.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/stage_touch.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';
import 'package:quakeneko_pocket/shared/wave/plot_edges.dart';

/// The time and value under the finger, and while it places or moves a pick
/// also the trace itself, magnified: a finger is wider than an onset.
class TouchBubble extends StatelessWidget {
  /// The bubble of [controller]'s touch, over the whole stage.
  const TouchBubble({
    required this.controller,
    required this.edges,
    required this.frame,
    required this.offsetSeconds,
    super.key,
  });

  /// Whose touch it shows.
  final StageController controller;

  /// The time across the plot.
  final ValueListenable<PlotEdges> edges;

  /// The rows.
  final QnfrFrame frame;

  /// The display zone, seconds east of UTC.
  final int offsetSeconds;

  static const Size _lens = Size(132, 64);
  static const double _gap = 32;

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<StageTouch?>(
    valueListenable: controller.touch,
    builder: (context, touch, _) => touch == null || touch.byMouse
        ? const SizedBox.shrink()
        : LayoutBuilder(
            builder: (context, constraints) =>
                _build(context, touch, constraints.biggest),
          ),
  );

  Widget _build(BuildContext context, StageTouch touch, Size size) {
    final text = context.qnText;
    final lines = _lines(AppLocalizations.of(context), touch, text);
    final layout = controller.layout;
    final at = switch (touch) {
      HoldTouch(:final at) ||
      ArmTouch(:final at) ||
      MoveTouch(:final at) ||
      BoxTouch(:final at) => at,
    };
    final focal = switch (touch) {
      ArmTouch(time: != null) => at.dx,
      MoveTouch(:final time) =>
        layout.labelWidth + edges.value.xOf(time, layout.plotWidth),
      _ => null,
    };
    final height =
        (focal == null ? 0.0 : _lens.height) +
        lines.length *
            MediaQuery.textScalerOf(context).scale(context.qnDensity.fontSm) *
            1.4 +
        8;
    // Over the finger; beside it where the edge of the rows is too near.
    final above = at.dy - _gap - height >= 0;
    final centre = focal ?? at.dx;
    final half = math.min(size.width / 2, _lens.width / 2 + 6);
    final double x;
    if (above) {
      x = centre.clamp(half, math.max(half, size.width - half));
    } else {
      final right = at.dx + _gap + 2 * half <= size.width;
      x = right ? at.dx + _gap + half : math.max(half, at.dx - _gap - half);
    }
    final top = above ? at.dy - _gap - height : 4.0;
    final rowPx = layout.rowPx;
    final scrolled = controller.scroll.hasClients
        ? controller.scroll.offset
        : 0.0;
    // The middle of the row, where its trace is.
    final rowY = rowPx > 0
        ? (((at.dy + scrolled) / rowPx).floor() + 0.5) * rowPx - scrolled
        : at.dy;
    final lensY = top + 1 + _lens.height / 2;
    final colors = context.qnColors;
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Positioned(
          left: x - half,
          width: 2 * half,
          top: top,
          child: Center(
            child: Container(
              constraints: BoxConstraints(minWidth: focal == null ? 0 : 132),
              decoration: BoxDecoration(
                color: colors.raised,
                border: Border.all(color: colors.input),
                borderRadius: QnRadius.all,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (focal != null)
                    ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        top: Radius.circular(3),
                      ),
                      child: RawMagnifier(
                        size: _lens,
                        magnificationScale: 2,
                        focalPointOffset: Offset(focal - x, rowY - lensY),
                      ),
                    ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 3,
                    ),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: lines,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  List<Widget> _lines(AppLocalizations l10n, StageTouch touch, QnText text) {
    String clock(double t) => clockMs(t, offsetSeconds);
    switch (touch) {
      case HoldTouch(:final nslc):
        final cursor = controller.scope.workspace.state.cursor;
        final time = cursor?.t ?? double.nan;
        return [
          if (time.isFinite) Text(clock(time), style: text.monoSm),
          if (_value(nslc, time) case final value?)
            Text(value, style: text.monoSmMuted),
        ];
      case ArmTouch(:final phase, :final time):
        return [
          Text(
            time == null
                ? controller.picks.locked
                      ? l10n.eventsBusy
                      : l10n.waveNoTime
                : clock(time),
            style: time == null ? text.smMuted : text.monoSm,
          ),
          if (time != null)
            Text(l10n.armRelease(phase: phase.wire), style: text.microMuted),
        ];
      case MoveTouch(:final mark, :final time):
        return [
          Text(clock(time), style: text.monoSm),
          Text('${signed(time - mark.time, 2)} s', style: text.monoSmMuted),
        ];
      case BoxTouch(:final from, :final to):
        final width = controller.layout.plotWidth;
        final a = edges.value.timeAt(math.min(from, to), width);
        final b = edges.value.timeAt(math.max(from, to), width);
        return [
          Text('${clock(a)} – ${clock(b)}', style: text.monoSm),
          Text(formatSpan(b - a, l10n), style: text.monoSmMuted),
        ];
    }
  }

  String? _value(String nslc, double time) {
    if (controller.readout.value case final words?) return words;
    for (final row in frame.rows) {
      if (row.label != nslc) continue;
      final value = sampleValue(frame, row, time);
      return value == null ? null : formatValue(value);
    }
    return null;
  }
}
