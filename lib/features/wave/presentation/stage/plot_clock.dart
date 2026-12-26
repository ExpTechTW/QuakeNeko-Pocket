/// Which stretch of time the plot shows, moment by moment.
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:quakeneko_pocket/core/engine/frame/frame_store.dart';
import 'package:quakeneko_pocket/core/engine/model/sources.dart';
import 'package:quakeneko_pocket/core/engine/session/engine_session.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/features/wave/domain/live_edges.dart';
import 'package:quakeneko_pocket/shared/wave/plot_edges.dart';

/// A live plot without a new frame for this long is not live any more.
const Duration staleAfter = Duration(seconds: 3);

/// The time across the plot. It runs on while the window follows now, and
/// tells its listeners only when the plot moved a device pixel.
///
/// A live window ends at the newest frame's `now` plus the time since that
/// frame came. When no frame came for [staleAfter], or the link is down, it
/// stops where it is and [outage] says for how long: a trace that no longer
/// updates must not run on as if it did.
final class PlotClock extends ChangeNotifier
    implements ValueListenable<PlotEdges> {
  /// The clock of [scope]'s wave pane. [vsync] paces a fast plot; [elapsed] is
  /// monotonic time, for tests.
  PlotClock({
    required WindowScope scope,
    required TickerProvider vsync,
    Duration Function()? elapsed,
  }) : _session = scope.session,
       _frames = scope.frames,
       _workspace = scope.workspace,
       _now = (() => scope.now),
       _watches = scope.mode == WindowMode.live,
       _elapsed = elapsed ?? _stopwatch() {
    _ticker = vsync.createTicker((_) => _move());
    _window = _workspace.slice((state) => state.window)..addListener(_onWindow);
    _frames.wave.addListener(_onFrame);
    _session.status.addListener(_refreshOutage);
    if (_frames.wave.value.frame != null) _lastFrame = _elapsed();
    _refreshOutage();
  }

  static Duration Function() _stopwatch() {
    final watch = Stopwatch()..start();
    return () => watch.elapsed;
  }

  final EngineSession _session;
  final FrameStore _frames;
  final WorkspaceController _workspace;
  final double Function() _now;

  /// The desk's engine has no link, and its data does not go out of date.
  final bool _watches;
  final Duration Function() _elapsed;
  late final Ticker _ticker;
  late final ValueListenable<TimeWindow> _window;
  final ValueNotifier<int?> _outage = ValueNotifier(null);
  ({Duration since, double? now})? _broken;

  PlotEdges _value = PlotEdges.none;
  PlotEdges? _live;
  Duration? _lastFrame;
  Timer? _next;
  Timer? _check;
  double _devicePx = 0;
  bool _active = true;
  bool _isLive = false;
  bool _disposed = false;

  @override
  PlotEdges get value => _value;

  /// Whole seconds since the data stopped, while the plot stands still for
  /// want of it; null while it runs, and on a window that does not follow now.
  ValueListenable<int?> get outage => _outage;

  /// The plot's width in device pixels.
  set devicePx(double value) {
    if (value == _devicePx) return;
    _devicePx = value;
    _pace();
  }

  /// Whether the plot is on screen. It does not run behind another page.
  set active(bool value) {
    if (value == _active) return;
    _active = value;
    _move();
  }

  void _onFrame() {
    _lastFrame = _elapsed();
    _refreshOutage();
  }

  void _onWindow() {
    final live = _window.value is LiveWindow;
    if (live == _isLive) {
      _move();
    } else {
      _refreshOutage();
    }
  }

  /// Looks whether the data still comes, and looks again when that may change.
  void _refreshOutage() {
    _check?.cancel();
    final last = _lastFrame;
    _isLive = _window.value is LiveWindow;
    if (!_isLive || !_watches || last == null) {
      _broken = null;
      _outage.value = null;
    } else {
      final age = _elapsed() - last;
      final up = _session.status.value.phase == LinkPhase.connected;
      if (up && age < staleAfter) {
        _broken = null;
      } else {
        // The engine goes on sending frames while its link is down.
        _broken ??= (since: last, now: _frames.wave.value.frame?.now);
      }
      final broken = _broken;
      _outage.value = broken == null
          ? null
          : (_elapsed() - broken.since).inSeconds;
      _check = Timer(
        broken == null ? staleAfter - age : const Duration(seconds: 1),
        _refreshOutage,
      );
    }
    _move();
  }

  /// Puts the plot where it belongs now.
  void _move() {
    if (_disposed) return;
    final PlotEdges next;
    switch (_window.value) {
      case FixedWindow(:final t0, :final t1):
        _live = null;
        next = PlotEdges(t0, t1 - t0 < 1e-3 ? 1e-3 : t1 - t0);
      case LiveWindow(:final spanS):
        final stopped = _broken?.now;
        final right = stopped ?? _frames.engineNow ?? _now();
        final edges = PlotEdges(right - spanS, spanS);
        next = stopped == null ? heldEdges(edges, _live) : edges;
        _live = next;
    }
    final before = _value;
    if (next.span != before.span ||
        next.snapped(_devicePx) != before.snapped(_devicePx)) {
      _value = next;
      notifyListeners();
    }
    _pace();
  }

  /// Runs as often as the plot can move a pixel, and no more: at ten minutes
  /// across a phone that is a few times a second, and a ticker would draw a
  /// frame at every refresh of the display for it.
  void _pace() {
    if (_disposed) return;
    final span = _value.span;
    final runs =
        _active &&
        _devicePx > 0 &&
        span > 0 &&
        _window.value is LiveWindow &&
        _outage.value == null &&
        _frames.wave.value.frame != null;
    final pixelS = runs ? span / _devicePx : 0.0;
    final fast = runs && pixelS < 0.05;
    if (fast != _ticker.isActive) fast ? _ticker.start() : _ticker.stop();
    _next?.cancel();
    if (runs && !fast) {
      _next = Timer(
        Duration(microseconds: (pixelS.clamp(0, 1) * 1e6).round()),
        _move,
      );
    }
  }

  @override
  void dispose() {
    _disposed = true;
    _next?.cancel();
    _check?.cancel();
    _ticker.dispose();
    _window.removeListener(_onWindow);
    _frames.wave.removeListener(_onFrame);
    _session.status.removeListener(_refreshOutage);
    _outage.dispose();
    super.dispose();
  }
}
