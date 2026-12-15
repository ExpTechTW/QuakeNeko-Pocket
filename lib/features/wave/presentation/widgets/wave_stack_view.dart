/// Live column stack. The right edge advances on the scheduler clock.
library;

import 'dart:async';

import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/features/wave/presentation/widgets/wave_stack_layers.dart';
import 'package:quakeneko_pocket/features/wave/presentation/widgets/wave_stack_painter.dart';
import 'package:quakeneko_pocket/features/wave/presentation/widgets/wave_stack_style.dart';

/// How long a width must sit still before [WaveStackView.onSize] fires.
const Duration _sizeDebounce = Duration(milliseconds: 80);

/// Device-pixel width and logical width of the plot.
///
/// [pxWidth] is what a viewport request sends as device pixels.
/// [axisPxWidth] is the logical width the time axis is laid out in.
final class WaveCanvasSize {
  /// Both values describe the same horizontal edge.
  const WaveCanvasSize({required this.pxWidth, required this.axisPxWidth});

  /// Width in device pixels, rounded.
  final int pxWidth;

  /// Width in logical pixels.
  final double axisPxWidth;

  @override
  bool operator ==(Object other) =>
      other is WaveCanvasSize &&
      other.pxWidth == pxWidth &&
      other.axisPxWidth == axisPxWidth;

  @override
  int get hashCode => Object.hash(pxWidth, axisPxWidth);
}

/// Column stack for one frame.
///
/// [live] moves the right edge from [QnfrFrame.now] by the time since this
/// frame object arrived, using the scheduler's frame stamp. Pass [live] false
/// with [fixedT1] when the feed is stale or offline: the trace then stays on
/// that window and the ticker is stopped. This widget does not decide the
/// connection; the caller does.
///
/// The ticker writes a [ValueNotifier] and does not rebuild the widget.
/// [WaveStackLayers] is replaced only when the frame, the size, or the window
/// mode changes.
///
/// [onSize] runs after the width has been unchanged for about 80 ms. A live
/// repaint does not reset that wait.
class WaveStackView extends StatefulWidget {
  /// [spanS] is the window length in seconds. [fixedT1] is the fixed right
  /// edge in UTC epoch seconds.
  const WaveStackView({
    super.key,
    required this.frame,
    required this.live,
    required this.spanS,
    this.fixedT1,
    this.onSize,
  });

  /// Latest frame. Null paints an empty plot.
  final QnfrFrame? frame;

  /// Whether the right edge follows the scheduler clock.
  final bool live;

  /// Window length in seconds.
  final double spanS;

  /// Right edge of a fixed window, UTC epoch seconds.
  ///
  /// Ignored while [live] is true. When [live] is false and this is null,
  /// the frame's own `t1` is the right edge.
  final double? fixedT1;

  /// Width changed and then sat still for about 80 ms.
  final ValueChanged<WaveCanvasSize>? onSize;

  @override
  State<WaveStackView> createState() => WaveStackViewState();
}

/// State for [WaveStackView]. The debug getters are for tests.
class WaveStackViewState extends State<WaveStackView>
    with SingleTickerProviderStateMixin {
  late final Ticker _ticker;
  final ValueNotifier<double> _elapsed = ValueNotifier<double>(0);
  final WaveTickLabelCache _tickLabels = WaveTickLabelCache();
  Duration _arrivedAt = Duration.zero;
  Timer? _sizeTimer;
  WaveCanvasSize? _pendingSize;
  WaveCanvasSize? _reportedSize;
  WaveStackLayers? _layers;
  WaveStackPainter? _painter;
  int _layerBuilds = 0;

  /// Layers painted for the current inputs. Null before the first layout.
  @visibleForTesting
  WaveStackLayers? get debugLayers => _layers;

  /// How many times [_layers] has been replaced.
  @visibleForTesting
  int get debugLayerBuilds => _layerBuilds;

  /// Elapsed seconds since the current frame arrived.
  @visibleForTesting
  ValueNotifier<double> get debugElapsed => _elapsed;

  /// Painter installed in the tree. Replaced only when the layers are.
  @visibleForTesting
  WaveStackPainter? get debugPainter => _painter;

  @override
  void initState() {
    super.initState();
    _ticker = createTicker(_onTick);
    _noteArrival();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncTicker();
  }

  @override
  void didUpdateWidget(WaveStackView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!identical(oldWidget.frame, widget.frame)) {
      _noteArrival();
    }
    _syncTicker();
  }

  @override
  void dispose() {
    _sizeTimer?.cancel();
    _sizeTimer = null;
    _ticker.dispose();
    _painter = null;
    _layers?.dispose();
    _layers = null;
    _tickLabels.clear();
    _elapsed.dispose();
    super.dispose();
  }

  /// The frame stamp is valid here: init and update run inside a frame.
  void _noteArrival() {
    _arrivedAt = SchedulerBinding.instance.currentFrameTimeStamp;
    if (_elapsed.value != 0) {
      _elapsed.value = 0;
    }
  }

  void _syncTicker() {
    if (!widget.live) {
      if (_ticker.isActive) {
        _ticker.stop();
      }
      return;
    }
    if (!_ticker.isActive) {
      _ticker.start();
    }
  }

  void _onTick(Duration elapsed) {
    if (!mounted || !widget.live) {
      return;
    }
    // `elapsed` is measured from the ticker start. Arrival was read from
    // the frame stamp, so the age uses that same stamp.
    final now = SchedulerBinding.instance.currentFrameTimeStamp;
    var seconds = (now - _arrivedAt).inMicroseconds / 1000000.0;
    if (!seconds.isFinite || seconds < 0) {
      seconds = elapsed.inMicroseconds / 1000000.0;
    }
    if (!seconds.isFinite || seconds < 0) {
      seconds = 0;
    }
    if (seconds == _elapsed.value) {
      return;
    }
    _elapsed.value = seconds;
  }

  void _offerSize(double width, double dpr) {
    if (!width.isFinite || width <= 0 || !dpr.isFinite || dpr <= 0) {
      return;
    }
    final size = WaveCanvasSize(
      pxWidth: (width * dpr).round(),
      axisPxWidth: width,
    );
    if (_sameSize(_reportedSize, size) && _sizeTimer == null) {
      return;
    }
    if (_sameSize(_pendingSize, size)) {
      return;
    }
    _pendingSize = size;
    _sizeTimer?.cancel();
    _sizeTimer = Timer(_sizeDebounce, () {
      _sizeTimer = null;
      final next = _pendingSize;
      _pendingSize = null;
      if (!mounted || next == null || _sameSize(_reportedSize, next)) {
        return;
      }
      _reportedSize = next;
      widget.onSize?.call(next);
    });
  }

  bool _sameSize(WaveCanvasSize? a, WaveCanvasSize b) {
    return a != null &&
        a.pxWidth == b.pxWidth &&
        a.axisPxWidth == b.axisPxWidth;
  }

  void _syncLayers({
    required double width,
    required double height,
    required double dpr,
    required WaveStackStyle style,
    required TextScaler textScaler,
  }) {
    final existing = _layers;
    if (existing != null &&
        existing.sameInputs(
          frame: widget.frame,
          width: width,
          height: height,
          dpr: dpr,
          style: style,
          spanS: widget.spanS,
          textScaler: textScaler,
          live: widget.live,
          fixedT1: widget.fixedT1,
        )) {
      return;
    }
    _tickLabels.adopt(style.tickLabelStyle, textScaler);
    final next = WaveStackLayers.build(
      frame: widget.frame,
      width: width,
      height: height,
      dpr: dpr,
      style: style,
      spanS: widget.spanS,
      textScaler: textScaler,
      live: widget.live,
      fixedT1: widget.fixedT1,
      tickLabels: _tickLabels,
    );
    existing?.dispose();
    _layers = next;
    _layerBuilds++;
    _painter = WaveStackPainter(
      layers: next,
      style: style,
      elapsed: _elapsed,
      tickLabels: _tickLabels,
    );
  }

  @override
  Widget build(BuildContext context) {
    final dpr = MediaQuery.devicePixelRatioOf(context);
    final style = WaveStackStyle.fromTheme(Theme.of(context));
    final scaler = MediaQuery.textScalerOf(context);
    return RepaintBoundary(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.maxWidth;
          final height = constraints.maxHeight;
          _offerSize(width, dpr);
          final bounded =
              constraints.hasBoundedWidth &&
              constraints.hasBoundedHeight &&
              width.isFinite &&
              height.isFinite &&
              width > 0 &&
              height > 0;
          if (bounded) {
            _syncLayers(
              width: width,
              height: height,
              dpr: dpr,
              style: style,
              textScaler: scaler,
            );
          }
          return CustomPaint(
            painter: _painter,
            child: bounded ? const SizedBox.expand() : const SizedBox.shrink(),
          );
        },
      ),
    );
  }
}
