/// The latest wave and helicorder frames of one engine window.
///
/// Outside the widget tree's state on purpose: a frame arrives five times a
/// second and only the panes that draw it may repaint.
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr_decoder.dart';
import 'package:quakeneko_pocket/core/engine/frame/spectro_grids.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';

/// The viewport the engine keeps for itself to load an event's scope. Its
/// frames are not drawn.
const String analyzeViewport = 'analyze';

/// Which pane a frame is for.
enum FrameKind {
  /// The wave stack: `main`, or any viewport that is not a helicorder.
  wave,

  /// The helicorder.
  helicorder,
}

/// A frame and when it arrived.
@immutable
final class FrameSlot {
  /// [arrivedAt] is the store's monotonic clock, not wall time.
  const FrameSlot({required this.frame, required this.arrivedAt});

  /// Nothing yet.
  static const FrameSlot empty = FrameSlot(
    frame: null,
    arrivedAt: Duration.zero,
  );

  /// The frame, whole; null before the first.
  final QnfrFrame? frame;

  /// Monotonic time it was stored.
  final Duration arrivedAt;
}

/// Keeps the two latest frames, whole, and tells the panes.
///
/// Every frame must go through [add], drawn or not: a partial frame is only
/// meaningful after the one before it. While the page is hidden frames are
/// stored without telling anybody, and showing it tells each pane that changed
/// once.
final class FrameStore {
  /// [visible] is false while nothing is on screen; without it the store
  /// always tells. [clock] is monotonic time, for tests.
  FrameStore({this._visible, Duration Function()? clock})
    : _clock = clock ?? _monotonic() {
    _visible?.addListener(_onVisibility);
  }

  final ValueListenable<bool>? _visible;
  final Duration Function() _clock;
  final SpectroGrids _grids = SpectroGrids();
  final _Feed _wave = _Feed();
  final _Feed _helicorder = _Feed();
  StreamSubscription<Uint8List>? _subscription;
  String? _lastError;

  /// The wave stack's frame. Its value is current even while hidden.
  ValueListenable<FrameSlot> get wave => _wave;

  /// The helicorder's frame. Its value is current even while hidden.
  ValueListenable<FrameSlot> get helicorder => _helicorder;

  /// The whole spectrogram grids, for a renderer that starts between payloads.
  SpectroGrids get grids => _grids;

  /// Decodes and stores every frame of [frames], until [dispose] or the next
  /// call.
  ///
  /// A frame that does not decode is logged and dropped. The same failure is
  /// logged once: a version mismatch would repeat it five times a second.
  void listen(Stream<Uint8List> frames) {
    unawaited(_subscription?.cancel());
    _subscription = frames.listen((bytes) {
      try {
        add(decodeQnfr(bytes));
        _lastError = null;
      } catch (error, stackTrace) {
        final text = '$error';
        if (text == _lastError) return;
        _lastError = text;
        Log.handle(error, stackTrace, 'viewport frame does not decode');
      }
    });
  }

  /// Stores one decoded frame.
  void add(QnfrFrame frame) {
    if (frame.viewport == analyzeViewport) return;
    if (frame.helicorder == null) {
      _store(_wave, _grids.apply(frame));
    } else {
      _store(_helicorder, fillKeptLines(_helicorder.value.frame, frame));
    }
  }

  /// A renderer took [frame]: the next one need not carry its payloads.
  void markDrawn(FrameKind kind, QnfrFrame frame) {
    final feed = switch (kind) {
      FrameKind.wave => _wave,
      FrameKind.helicorder => _helicorder,
    };
    if (identical(feed.value.frame, frame)) feed.drawn = true;
  }

  /// The engine's clock by the newest frame, null before any. The session's
  /// own clock is better; this one is for before its first `stats` notice.
  double? get engineNow {
    for (final slot in [_wave.value, _helicorder.value]) {
      final frame = slot.frame;
      if (frame == null) continue;
      final elapsed = _clock() - slot.arrivedAt;
      return frame.now +
          elapsed.inMicroseconds / Duration.microsecondsPerSecond;
    }
    return null;
  }

  /// Stops listening and drops every listener.
  void dispose() {
    unawaited(_subscription?.cancel());
    _visible?.removeListener(_onVisibility);
    _wave.dispose();
    _helicorder.dispose();
  }

  void _store(_Feed feed, QnfrFrame frame) {
    final before = feed.value.frame;
    final merged = !feed.drawn && before != null
        ? mergeUndrawnFrame(before, frame)
        : frame;
    feed
      ..value = FrameSlot(frame: merged, arrivedAt: _clock())
      ..drawn = false;
    if (_visible?.value ?? true) {
      feed.tell();
    } else {
      feed.unseen = true;
    }
  }

  void _onVisibility() {
    if (!(_visible?.value ?? true)) return;
    for (final feed in [_wave, _helicorder]) {
      if (!feed.unseen) continue;
      feed
        ..unseen = false
        ..tell();
    }
  }
}

Duration Function() _monotonic() {
  final watch = Stopwatch()..start();
  return () => watch.elapsed;
}

/// A value that is told only when asked to, so it can change while hidden.
final class _Feed extends ChangeNotifier implements ValueListenable<FrameSlot> {
  @override
  FrameSlot value = FrameSlot.empty;

  /// Whether a renderer took [value].
  bool drawn = true;

  /// Whether [value] changed while hidden.
  bool unseen = false;

  void tell() => notifyListeners();
}

/// How often the page tells the engine it drew a frame (`frame_drawn`).
///
/// The engine only counts these, so a viewport's first drawn frame is reported
/// at once and later ones at most once per [interval].
final class FrameDrawnReports {
  /// [report] sends the command. [clock] is monotonic time, for tests.
  FrameDrawnReports(
    this.report, {
    this.interval = const Duration(seconds: 1),
    Duration Function()? clock,
  }) : _clock = clock ?? _monotonic();

  /// Sends one report.
  final void Function(QnfrFrame frame) report;

  /// Shortest time between two reports of one viewport.
  final Duration interval;

  final Duration Function() _clock;
  final Map<String, Duration> _last = {};

  /// Call it for every frame drawn.
  void drawn(QnfrFrame frame) {
    final now = _clock();
    final last = _last[frame.viewport];
    if (last != null && now - last < interval) return;
    _last[frame.viewport] = now;
    report(frame);
  }
}
