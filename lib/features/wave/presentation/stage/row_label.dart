/// The label column of the wave stage.
library;

import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/display/channel_status.dart';
import 'package:quakeneko_pocket/core/display/row_format.dart';
import 'package:quakeneko_pocket/core/display/spectro_palette.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';
import 'package:quakeneko_pocket/features/wave/domain/wave_rows.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/l10n/gen/desktop_text.dart';
import 'package:quakeneko_pocket/shared/ui/pointer_input.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';
import 'package:quakeneko_pocket/shared/wave/spectro_db_control.dart';

/// What a label says. Equal data draws the same label, so a new frame rebuilds
/// only the labels it changed.
typedef RowLabelData = ({
  /// The row.
  String nslc,

  /// Whether the row is selected.
  bool selected,

  /// Whether the running job failed to read it.
  bool failed,

  /// Whether the job works on it without saying where.
  bool spinner,

  /// The most important thing about the channel.
  ChannelHealth status,

  /// The quality flag of the channel or its station.
  String? qcReason,

  /// `±3.5k counts`, or a spectrogram's range.
  String? scale,

  /// `100 Hz`.
  String rate,

  /// A spectrogram window of this channel's own.
  double? ownWindowS,

  /// Why there is nothing to see, when the plot has no room to say it.
  CoverageCaption? caption,

  /// The colours of a spectrogram row.
  SpectroPalette? palette,
});

/// How much of a label's foot a mouse takes to change the height of the rows.
const double rowEdgePx = 5;

/// What a finger on a label does. Positions are global.
abstract interface class RowLabelActions {
  /// Tapped.
  void tapLabel(String nslc);

  /// Pressed long, and let go without moving.
  void openLabelMenu(String nslc, Offset at);

  /// Pressed long and moved: the row goes with the finger.
  void dragLabel(String nslc, Offset at);

  /// The row is let go, to stay where it is now when [commit].
  void dropLabel({required bool commit});
}

/// The name, state and scale of one row.
class RowLabel extends StatefulWidget {
  /// The label of a row [height] tall.
  const RowLabel({
    required this.data,
    required this.height,
    required this.actions,
    super.key,
  });

  /// What it says.
  final RowLabelData data;

  /// How tall the row is.
  final double height;

  /// What it does.
  final RowLabelActions actions;

  @override
  State<RowLabel> createState() => _RowLabelState();
}

class _RowLabelState extends State<RowLabel> {
  /// How far a finger moves after the long press before the row goes with it.
  static const double _dragSlop = 8;

  bool _dragging = false;

  /// Whether a mouse is over the label, and over its lower edge.
  bool _hovered = false;
  bool _onEdge = false;

  void _hover(PointerEvent event, {bool over = true}) {
    if (event.kind != PointerDeviceKind.mouse) return;
    final onEdge = over && event.localPosition.dy >= widget.height - rowEdgePx;
    if (over == _hovered && onEdge == _onEdge) return;
    setState(() {
      _hovered = over;
      _onEdge = onEdge;
    });
  }

  void _move(LongPressMoveUpdateDetails details) {
    if (!_dragging && details.localOffsetFromOrigin.dy.abs() < _dragSlop) {
      return;
    }
    _dragging = true;
    widget.actions.dragLabel(widget.data.nslc, details.globalPosition);
  }

  void _end(LongPressEndDetails details) {
    if (_dragging) {
      _drop(commit: true);
    } else {
      widget.actions.openLabelMenu(widget.data.nslc, details.globalPosition);
    }
  }

  void _drop({required bool commit}) {
    if (!_dragging) return;
    _dragging = false;
    widget.actions.dropLabel(commit: commit);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final data = widget.data;
    final colors = context.qnColors;
    final reason = _reason(l10n);
    final caption = switch (data.caption) {
      null => null,
      final caption => captionText(l10n, caption),
    };
    void openMenu() {
      final box = context.findRenderObject()! as RenderBox;
      widget.actions.openLabelMenu(
        data.nslc,
        box.localToGlobal(box.size.center(Offset.zero)),
      );
    }

    return Semantics(
      container: true,
      button: true,
      selected: data.selected,
      label: rowLabel(data.nslc),
      value: [?reason, ?caption, ?data.scale, data.rate].join(', '),
      hint: l10n.waveLabelTip,
      onTap: () => widget.actions.tapLabel(data.nslc),
      onLongPress: openMenu,
      excludeSemantics: true,
      child: MouseRegion(
        // The stage says how the pointer looks, here as over the plot.
        cursor: MouseCursor.defer,
        onHover: _hover,
        onExit: (event) => _hover(event, over: false),
        child: Listener(
          onPointerCancel: (_) => _drop(commit: false),
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            supportedDevices: touchKinds,
            onTap: () => widget.actions.tapLabel(data.nslc),
            onLongPressStart: (_) => HapticFeedback.mediumImpact(),
            onLongPressMoveUpdate: _move,
            onLongPressEnd: _end,
            child: Stack(
              fit: StackFit.passthrough,
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: data.selected
                        ? colors.raised
                        : _hovered
                        ? colors.raised.withValues(alpha: 0.4)
                        : null,
                    border: Border(
                      left: BorderSide(
                        width: 2,
                        color: data.selected
                            ? colors.accent
                            : colors.background.withValues(alpha: 0),
                      ),
                      bottom: BorderSide(
                        color: colors.border.withValues(alpha: 0.6),
                      ),
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(5, 0, 3, 1),
                    child: Row(
                      children: [
                        Container(
                          width: 2,
                          height: 24,
                          decoration: BoxDecoration(
                            color: data.status.level.colorOf(colors),
                            borderRadius: QnRadius.allSmall,
                          ),
                        ),
                        const SizedBox(width: 5),
                        Expanded(child: _lines(context, l10n, reason, caption)),
                        if (data.palette case final palette?)
                          Padding(
                            padding: const EdgeInsets.fromLTRB(3, 6, 0, 6),
                            child: SpectroGradientBar(
                              palette: palette,
                              axis: Axis.vertical,
                              thickness: 5,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                if (_onEdge)
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    height: rowEdgePx,
                    child: ColoredBox(
                      color: colors.accent.withValues(alpha: 0.55),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String? _reason(AppLocalizations l10n) =>
      widget.data.status == ChannelHealth.ready
      ? null
      : desktopText(l10n, 'wave.reason_${widget.data.status.wire}');

  /// Three lines when there is room for them. The unit of a scale is never cut
  /// off: a row too short for its line shows the state as its icon alone, and
  /// the scale after it.
  Widget _lines(
    BuildContext context,
    AppLocalizations l10n,
    String? reason,
    String? caption,
  ) {
    final data = widget.data;
    final text = context.qnText;
    final scaler = MediaQuery.textScalerOf(context);
    final density = context.qnDensity;
    final micro = (scaler.scale(density.fontMicro) * 1.3).ceilToDouble();
    final ownLine =
        widget.height >= scaler.scale(density.font) * 1.35 + 2 * micro + 8;
    final inline = data.scale != null && !ownLine;
    final small = text.monoMicroMuted.copyWith(height: 1.3);
    return ClipRect(
      child: OverflowBox(
        alignment: Alignment.centerLeft,
        minHeight: 0,
        maxHeight: double.infinity,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _name(context),
            SizedBox(
              height: micro,
              child: ClipRect(
                child: OverflowBox(
                  alignment: Alignment.topLeft,
                  minHeight: 0,
                  maxHeight: double.infinity,
                  // What does not fit goes to a second line, out of sight: a
                  // few letters of a figure say nothing.
                  child: Wrap(
                    spacing: 4,
                    runSpacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      if (inline)
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            spacing: 4,
                            children: [
                              if (reason != null)
                                StatusIcon(data.status.level, size: micro - 3),
                              Text(data.scale!, style: small),
                            ],
                          ),
                        )
                      else if (reason != null)
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          spacing: 2,
                          children: [
                            StatusIcon(data.status.level, size: micro - 3),
                            Flexible(
                              child: Text(
                                reason,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: text.microMuted.copyWith(height: 1.3),
                              ),
                            ),
                          ],
                        ),
                      if (caption != null)
                        Text(
                          caption,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: text.microMuted.copyWith(
                            height: 1.3,
                            color: data.caption == CoverageCaption.failed
                                ? context.qnColors.danger
                                : null,
                          ),
                        ),
                      Text(data.rate, maxLines: 1, style: small),
                      if (data.ownWindowS case final window?)
                        Text(
                          formatSpectroWindowS(window),
                          maxLines: 1,
                          style: small.copyWith(color: context.qnColors.accent),
                        ),
                    ],
                  ),
                ),
              ),
            ),
            if (data.scale case final scale? when ownLine)
              Text(
                scale,
                maxLines: 1,
                softWrap: false,
                overflow: TextOverflow.clip,
                style: small,
              ),
          ],
        ),
      ),
    );
  }

  Widget _name(BuildContext context) {
    final data = widget.data;
    final colors = context.qnColors;
    final text = context.qnText;
    final (:station, :channel) = rowParts(data.nslc);
    final fault = isQcFault(data.qcReason);
    // Never cut: the last letter is the component. Where the column is too
    // narrow for a long code with its flag, the line gets smaller.
    return FittedBox(
      fit: BoxFit.scaleDown,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            station,
            style: text.mono.copyWith(
              color: data.failed || fault ? colors.danger : colors.foreground,
            ),
          ),
          if (channel.isNotEmpty) ...[
            const SizedBox(width: 3),
            Text(
              channel,
              style: text.mono.copyWith(color: colors.mutedForeground),
            ),
          ],
          if (data.qcReason != null) ...[
            const SizedBox(width: 3),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              decoration: BoxDecoration(
                color: (fault ? colors.danger : colors.warn).withValues(
                  alpha: 0.2,
                ),
                borderRadius: QnRadius.allSmall,
              ),
              child: Text(
                'QC',
                style: text.monoMicro.copyWith(
                  height: 1.2,
                  fontWeight: FontWeight.w600,
                  color: fault ? colors.danger : colors.warn,
                ),
              ),
            ),
          ],
          if (data.spinner) ...[
            const SizedBox(width: 3),
            const QnSpinner(size: 10),
          ],
        ],
      ),
    );
  }
}

/// The words of [caption], on the plot and on the label.
String captionText(AppLocalizations l10n, CoverageCaption caption) =>
    switch (caption) {
      CoverageCaption.loading => l10n.wavesArchiveLoading,
      CoverageCaption.empty => l10n.wavesArchiveEmpty,
      CoverageCaption.failed => l10n.wavesFailed,
    };
