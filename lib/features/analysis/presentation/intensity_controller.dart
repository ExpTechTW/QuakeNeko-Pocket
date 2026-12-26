/// Reads the intensities of the window that the waves show.
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:quakeneko_pocket/core/engine/engine_commands.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/model/intensity.dart';
import 'package:quakeneko_pocket/core/engine/session/session_state.dart';
import 'package:quakeneko_pocket/features/analysis/domain/intensity.dart';
import 'package:quakeneko_pocket/features/analysis/presentation/analysis_controller.dart';

/// Asks the engine for the intensity map while it is shown, as often as
/// [scheduleRequest] allows. A reading stays until the next one is there.
class IntensityController extends ChangeNotifier {
  /// [window] gives the window to read now, and [progress] is the session's.
  /// [clock] is monotonic time, for tests.
  IntensityController({
    required this.engine,
    required this.progress,
    required this.window,
    Duration Function()? clock,
  }) : _clock = clock ?? _monotonic() {
    progress.addListener(_onProgress);
  }

  /// The window's engine.
  final EngineWindow engine;

  /// The engine's own count of the stations it has read.
  final ValueListenable<IntensityProgress?> progress;

  /// The window to read.
  final MeasuredWindow? Function() window;

  final Duration Function() _clock;

  /// How often the window is looked at.
  static const Duration _check = Duration(milliseconds: 250);

  Timer? _timer;
  IntensitySchedule _schedule = scheduleStart;
  int _latest = 0;
  IntensityMapView? _view;
  bool _pending = false;
  ({int done, int total})? _done;
  String? _error;

  /// The last reading.
  IntensityMapView? get view => _view;

  /// Whether a reading runs.
  bool get pending => _pending;

  /// How far it has got; null until the engine says so.
  ({int done, int total})? get done => _done;

  /// The engine's text of why the last reading failed.
  String? get error => _error;

  /// Starts or stops reading. A reading that still runs is left to itself, and
  /// its answer is dropped.
  void setShown({required bool shown}) {
    if (shown == (_timer != null)) return;
    if (shown) {
      _schedule = scheduleStart;
      _timer = Timer.periodic(_check, (_) => _look());
      _look();
      return;
    }
    _timer?.cancel();
    _timer = null;
    _latest += 1;
    if (!_pending) return;
    _pending = false;
    _done = null;
    notifyListeners();
  }

  void _look() {
    final wanted = window();
    final step = scheduleRequest(_schedule, wanted, _clock());
    _schedule = step.schedule;
    if (step.ask && wanted != null) unawaited(_read(wanted));
  }

  Future<void> _read(MeasuredWindow wanted) async {
    final request = ++_latest;
    _pending = true;
    _done = null;
    notifyListeners();
    IntensityMapView? view;
    String? error;
    try {
      view = IntensityMapView.fromJson(
        await engine.intensityMap(wanted.t0, wanted.t1),
      );
    } on Object catch (failure) {
      error = engineErrorText(failure);
    }
    if (request != _latest) return;
    _schedule = (
      asked: _schedule.asked,
      askedAt: _schedule.askedAt,
      pending: false,
      seen: _schedule.seen,
    );
    _pending = false;
    _done = null;
    if (view != null) {
      _view = view;
      _error = null;
    } else if (error != intensitySuperseded) {
      _error = error;
    }
    notifyListeners();
  }

  // The session drops the count of an older request.
  void _onProgress() {
    final now = progress.value;
    if (!_pending || now == null) return;
    _done = (done: now.done, total: now.total);
    notifyListeners();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _latest += 1;
    progress.removeListener(_onProgress);
    super.dispose();
  }

  static Duration Function() _monotonic() {
    final watch = Stopwatch()..start();
    return () => watch.elapsed;
  }
}
