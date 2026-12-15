/// Waveform screen state: connection, the latest frame, and the viewport.
///
/// A stale or offline trace is not presented as live. [displayLive] is false
/// unless the link is up and a frame arrived inside [staleAfter]. While that
/// is false and the user is still in live mode, [displayFixedT1] is the last
/// frame's `now`, so the plot does not extrapolate.
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/core/realtime/engine_time_source.dart';
import 'package:quakeneko_pocket/features/wave/domain/connection_state.dart';
import 'package:quakeneko_pocket/features/wave/domain/default_channels.dart';
import 'package:quakeneko_pocket/features/wave/domain/engine_stats.dart';
import 'package:quakeneko_pocket/features/wave/domain/nslc.dart';
import 'package:quakeneko_pocket/features/wave/domain/time_window.dart';
import 'package:quakeneko_pocket/features/wave/domain/viewport_request.dart';
import 'package:quakeneko_pocket/features/wave/domain/wave_feed.dart';
import 'package:quakeneko_pocket/features/wave/domain/wave_filter.dart';
import 'package:quakeneko_pocket/features/wave/presentation/widgets/wave_stack_view.dart';

const Duration _viewportGap = Duration(milliseconds: 100);

/// Taiwan, no daylight-saving rule. The engine draws the axis with this.
const int _utcOffsetSecs = 28800;

/// Owns one [WaveFeed] and the values [WaveStackView] reads.
///
/// The provider calls [start] once from `create` and [dispose] from
/// `onDispose`.
class WaveController extends ChangeNotifier {
  /// [stopwatch] supplies the monotonic clock that ages a frame. The default
  /// is [Stopwatch]. Tests pass a clock whose elapsed time they can set.
  WaveController(
    this._repo,
    this._time, {
    Duration staleAfter = const Duration(seconds: 3),
    Stopwatch Function()? stopwatch,
  }) : _stopwatch = stopwatch ?? Stopwatch.new {
    _staleAfter = staleAfter;
    _frameSub = _repo.frames.listen(_onFrame);
    _connectionSub = _repo.connection.listen(_onConnection);
    _statsSub = _repo.stats.listen(_onStats);
    _staleTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      _onStaleTick();
    });
  }

  final WaveFeed _repo;
  final EngineTimeSource _time;
  late final Duration _staleAfter;
  final Stopwatch Function() _stopwatch;

  final Set<Nslc> _visible = {...defaultChannels};

  ConnectionState _connection = const ConnectionState(
    phase: ConnectionPhase.connecting,
    detail: '',
  );
  QnfrFrame? _frame;
  EngineStats? _stats;
  bool _live = true;
  double _spanS = defaultLiveSpanS;
  double? _fixedT1;
  WaveFilter _filter = defaultWaveFilter;
  WaveCanvasSize? _canvasSize;
  Stopwatch? _frameClock;
  bool _isStale = true;
  bool _disposed = false;
  bool _viewportTrailing = false;
  Timer? _viewportHold;

  late final StreamSubscription<QnfrFrame> _frameSub;
  late final StreamSubscription<ConnectionState> _connectionSub;
  late final StreamSubscription<EngineStats> _statsSub;
  late final Timer _staleTimer;

  /// Latest status. The phase starts at [ConnectionPhase.connecting].
  ConnectionState get connection => _connection;

  /// Latest decoded frame, or null before the first one.
  QnfrFrame? get frame => _frame;

  /// Latest stats notice, or null before the first one.
  EngineStats? get stats => _stats;

  /// The eight default rows, in paint order.
  List<Nslc> get channels => defaultChannels;

  /// Channels currently drawn and subscribed.
  Set<Nslc> get visible => Set<Nslc>.unmodifiable(_visible);

  /// Whether the user is following now. A stale feed stays live here; the
  /// plot reads [displayLive] instead.
  bool get live => _live;

  /// Window length in seconds.
  double get spanS => _spanS;

  /// Right edge of a fixed window, UTC epoch seconds. Null while [live].
  double? get fixedT1 => _fixedT1;

  /// Display filter sent with the viewport.
  WaveFilter get filter => _filter;

  /// Last width reported by the plot. Null until it has one.
  WaveCanvasSize? get canvasSize => _canvasSize;

  /// No frame yet, the link is not [ConnectionPhase.connected], or the last
  /// frame is older than [staleAfter].
  bool get isStale => _isStale;

  /// Time since the current [frame] arrived, on the monotonic clock. Null
  /// before the first frame.
  Duration? get frameAge => _frameClock?.elapsed;

  /// What [WaveStackView.live] should be. False when [isStale].
  bool get displayLive => _live && !_isStale;

  /// What [WaveStackView.fixedT1] should be.
  ///
  /// Live and fresh: null, so the plot extrapolates. Live and stale: the
  /// frame's own `now`, not that edge plus the time since it arrived. Fixed:
  /// [fixedT1].
  double? get displayFixedT1 =>
      _live ? (_isStale ? _frame?.now : null) : _fixedT1;

  /// Opens the default source. A failure is logged and stored as
  /// [ConnectionPhase.error]; [ConnectionState.detail] is the exception text.
  Future<void> start() async {
    try {
      await _repo.connectDefault();
    } on Object catch (error, stackTrace) {
      Log.handle(error, stackTrace, 'waveform connect failed');
      if (_disposed) return;
      _connection = ConnectionState(
        phase: ConnectionPhase.error,
        detail: error.toString(),
      );
      _rememberStale();
      _notify();
    }
  }

  /// Subscribes [nslc] or drops it. The last visible channel stays.
  Future<void> toggleChannel(Nslc nslc) async {
    if (_disposed) return;
    if (_visible.contains(nslc)) {
      if (_visible.length == 1) return;
      _visible.remove(nslc);
      _scheduleViewport();
      _notify();
      await _repo.unsubscribe([nslc]);
      return;
    }
    _visible.add(nslc);
    _scheduleViewport();
    _notify();
    await _repo.subscribe([nslc]);
  }

  /// Multiplies [spanS] by [factor] and clamps it. A fixed window keeps its
  /// centre. Live stays live.
  void zoom(double factor) {
    if (_disposed) return;
    final nextSpan = clampSpan(_spanS * factor);
    var nextT1 = _fixedT1;
    if (!_live && _fixedT1 != null) {
      final center = _fixedT1! - _spanS / 2;
      nextT1 = center + nextSpan / 2;
    }
    if (nextSpan == _spanS && nextT1 == _fixedT1) return;
    _spanS = nextSpan;
    _fixedT1 = nextT1;
    _scheduleViewport();
    _notify();
  }

  /// Moves the right edge by [seconds] toward the past when [seconds] is
  /// positive, and switches to a fixed window. A result at or past the live
  /// edge (frame `now` plus the time since that frame arrived) returns to
  /// live. Ignored in live mode when no frame has arrived.
  void panBy(double seconds) {
    if (_disposed) return;
    final liveRight = _liveRight();
    if (_live) {
      if (liveRight == null) return;
      final next = liveRight - seconds;
      if (next >= liveRight) {
        goLive();
        return;
      }
      _live = false;
      _fixedT1 = next;
    } else {
      final edge = _fixedT1;
      if (edge == null) return;
      final next = edge - seconds;
      if (liveRight != null && next >= liveRight) {
        goLive();
        return;
      }
      _fixedT1 = next;
    }
    _scheduleViewport();
    _notify();
  }

  /// Follows now again.
  void goLive() {
    if (_disposed) return;
    if (_live && _fixedT1 == null) return;
    _live = true;
    _fixedT1 = null;
    _scheduleViewport();
    _notify();
  }

  /// Replaces the display filter.
  void setFilter(WaveFilter filter) {
    if (_disposed || filter == _filter) return;
    _filter = filter;
    _scheduleViewport();
    _notify();
  }

  /// Stores the plot width and schedules a viewport when it changed.
  void onCanvasSize(WaveCanvasSize size) {
    if (_disposed || size == _canvasSize) return;
    _canvasSize = size;
    _scheduleViewport();
    _notify();
  }

  @override
  void dispose() {
    _disposed = true;
    _staleTimer.cancel();
    _viewportHold?.cancel();
    unawaited(_release());
    super.dispose();
  }

  Future<void> _release() async {
    await _frameSub.cancel();
    await _connectionSub.cancel();
    await _statsSub.cancel();
    await _repo.dispose();
  }

  void _onFrame(QnfrFrame frame) {
    if (_disposed) return;
    _frame = frame;
    _frameClock = _stopwatch()..start();
    _rememberStale();
    _notify();
  }

  void _onConnection(ConnectionState state) {
    if (_disposed) return;
    _connection = state;
    _rememberStale();
    _notify();
  }

  void _onStats(EngineStats stats) {
    if (_disposed) return;
    _stats = stats;
    _time.update(
      offset: _offsetFromSeconds(stats.ntpOffsetS),
      synced: stats.ntpSynced,
    );
    _notify();
  }

  void _onStaleTick() {
    if (_disposed) return;
    final next = _staleNow();
    if (next == _isStale) return;
    _isStale = next;
    _notify();
  }

  void _rememberStale() {
    _isStale = _staleNow();
  }

  bool _staleNow() {
    if (_connection.phase != ConnectionPhase.connected) return true;
    final age = _frameClock?.elapsed;
    if (age == null) return true;
    return age > _staleAfter;
  }

  double? _liveRight() {
    final frame = _frame;
    final clock = _frameClock;
    if (frame == null || clock == null) return null;
    return frame.now + clock.elapsed.inMicroseconds / 1000000;
  }

  void _scheduleViewport() {
    if (_disposed || _canvasSize == null) return;
    if (_viewportHold != null) {
      _viewportTrailing = true;
      return;
    }
    _dispatchViewport();
    _viewportHold = Timer(_viewportGap, () {
      _viewportHold = null;
      if (_disposed || !_viewportTrailing) return;
      _viewportTrailing = false;
      _scheduleViewport();
    });
  }

  void _dispatchViewport() {
    final size = _canvasSize;
    if (size == null || _disposed) return;
    final TimeWindow window;
    if (_live) {
      window = LiveWindow(_spanS);
    } else if (_fixedT1 != null) {
      window = FixedWindow(_fixedT1! - _spanS, _fixedT1!);
    } else {
      return;
    }
    final request = ViewportRequest(
      id: defaultViewportId,
      rows: [
        for (final nslc in channels)
          if (_visible.contains(nslc)) nslc,
      ],
      window: window,
      pxWidth: size.pxWidth,
      axisPxWidth: size.axisPxWidth,
      utcOffsetSecs: _utcOffsetSecs,
      filter: _filter,
    );
    unawaited(_sendViewport(request));
  }

  Future<void> _sendViewport(ViewportRequest request) async {
    try {
      await _repo.setViewport(request);
    } on Object catch (error, stackTrace) {
      Log.handle(error, stackTrace, 'viewport update failed');
    }
  }

  void _notify() {
    if (_disposed) return;
    notifyListeners();
  }
}

Duration _offsetFromSeconds(double seconds) {
  if (!seconds.isFinite) return Duration.zero;
  return Duration(microseconds: (seconds * 1000000).round());
}
