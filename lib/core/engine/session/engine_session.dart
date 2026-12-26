/// What one engine window has said, and its clock.
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:quakeneko_pocket/core/engine/engine_notice.dart';
import 'package:quakeneko_pocket/core/engine/model/catalog.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/history.dart';
import 'package:quakeneko_pocket/core/engine/model/monitor.dart';
import 'package:quakeneko_pocket/core/engine/model/notice.dart';
import 'package:quakeneko_pocket/core/engine/model/progress.dart';
import 'package:quakeneko_pocket/core/engine/model/sources.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';
import 'package:quakeneko_pocket/core/engine/model/workspace_event.dart';
import 'package:quakeneko_pocket/core/engine/session/session_state.dart';
import 'package:quakeneko_pocket/core/engine/session/slice.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';

/// Sends one command of the desktop's contract and gives back decoded JSON.
typedef EngineInvoke = Future<Object?> Function(
  String command,
  Map<String, Object?> args,
);

/// Folds an engine window's notices into a [SessionState].
///
/// Listen to the part a widget draws, such as [event] or [stations]: each one
/// is told only when that part changed. Listening to the session itself covers
/// every part except the fast ones ([stats], [jobProgress], [monitorScan] and
/// [intensityProgress]), which change several times a second while everything
/// else stands still.
///
/// The settings and the response library belong to `ConfigMirror`.
final class EngineSession extends ChangeNotifier {
  /// Listens to [notices] at once, so it must be a stream this session may
  /// listen to beside others. [clock] is monotonic time, for tests.
  EngineSession({
    required Stream<EngineNotice> notices,
    required EngineInvoke invoke,
    Duration Function()? clock,
  }) : _clock = clock ?? _monotonic() {
    _subscription = notices.listen(
      _receive,
      onError: (Object error, StackTrace stackTrace) =>
          Log.handle(error, stackTrace, 'engine notices failed'),
    );
    unawaited(_readVersion(invoke));
  }

  /// The settings' own notices: `ConfigMirror` reads those, and parsing the
  /// whole view twice would be waste.
  static const Set<String> _notMine = {'config', 'responses'};

  final Duration Function() _clock;
  late final StreamSubscription<EngineNotice> _subscription;
  final StreamController<Notice> _notices = StreamController.broadcast();
  final _Handover<AutoEventItem> _alerts = _Handover();
  final _Handover<ReviewRef> _reviews = _Handover();
  final Set<String> _alerted = {};
  final List<Slice<SessionState, Object?>> _slices = [];
  final List<Slice<SessionState, Object?>> _fast = [];
  SessionState _state = const SessionState();
  bool _autoEventsKnown = false;
  bool _disposed = false;

  /// Everything, as last heard.
  SessionState get state => _state;

  /// The overall link.
  late final ValueListenable<LinkStatus> status = _slice((s) => s.status);

  /// Packet rate, delay, clock and NTP. Fast.
  late final ValueListenable<EngineStats> stats = _slice(
    (s) => s.stats,
    fast: true,
  );

  /// Channels with live data, by `Nslc.liveKey`; null until the first `stats`.
  late final ValueListenable<Set<String>?> liveChannels = _slice(
    (s) => s.liveChannels,
  );

  /// The stations the engine knows.
  late final ValueListenable<List<Station>> stations = _slice(
    (s) => s.stations,
  );

  /// Every source's own link.
  late final ValueListenable<List<SourceStatusView>> sources = _slice(
    (s) => s.sources,
  );

  /// The problems reported so far.
  late final ValueListenable<ProblemLog> problems = _slice((s) => s.problems);

  /// What the quality check flagged.
  late final ValueListenable<QcFlags> qc = _slice((s) => s.qc);

  /// The earthquake catalogue.
  late final ValueListenable<CatalogView?> catalog = _slice((s) => s.catalog);

  /// The event folder.
  late final ValueListenable<SavedEventsView?> savedEvents = _slice(
    (s) => s.savedEvents,
  );

  /// The auto monitor's state.
  late final ValueListenable<MonitorView?> monitor = _slice((s) => s.monitor);

  /// The automatic events, newest first.
  late final ValueListenable<List<AutoEventItem>> autoEvents = _slice(
    (s) => s.autoEvents,
  );

  /// Whether the engine has sent [autoEvents], which are empty until then.
  /// [monitor] does not tell: a listener that comes late gets it first.
  bool get autoEventsKnown => _autoEventsKnown;

  /// The monitor's read heads, null when idle. Fast.
  late final ValueListenable<MonitorScanView?> monitorScan = _slice(
    (s) => s.monitorScan,
    fast: true,
  );

  /// The picks the monitor holds.
  late final ValueListenable<List<MonitorPickItem>> monitorPicks = _slice(
    (s) => s.monitorPicks,
  );

  /// The newest active automatic event's circles.
  late final ValueListenable<MonitorCirclesView?> monitorCircles = _slice(
    (s) => s.monitorCircles,
  );

  /// The event view. Its `progress` can lag: read [jobProgress].
  late final ValueListenable<EventView?> event = _slice((s) => s.event);

  /// The workspace's events, in number order; empty before the first view.
  late final ValueListenable<List<WorkspaceEvent>> workspaceEvents = _slice(
    (s) => s.event?.events ?? const [],
  );

  /// The running job's progress, null when none runs. Fast.
  late final ValueListenable<ProgressView?> jobProgress = _slice(
    (s) => s.jobProgress,
    fast: true,
  );

  /// The open waveform files.
  late final ValueListenable<MseedLoadedView?> mseed = _slice((s) => s.mseed);

  /// The last history fetch.
  late final ValueListenable<HistoryView?> history = _slice((s) => s.history);

  /// Stations read for the newest intensity map. Fast.
  late final ValueListenable<IntensityProgress?> intensityProgress = _slice(
    (s) => s.intensityProgress,
    fast: true,
  );

  /// The engine's version, empty until it answers.
  late final ValueListenable<String> version = _slice((s) => s.version);

  /// Every notice as it arrives, after [state] took it. For what happens once,
  /// such as moving the waves to files that were just loaded; a listener that
  /// comes later gets nothing earlier. Settings notices are not in it.
  Stream<Notice> get notices => _notices.stream;

  /// Automatic events to alert about, each id once however often the notice
  /// comes. One that comes before anybody listens waits for the first listener.
  Stream<AutoEventItem> get alerts => _alerts.stream;

  /// Events handed to this review desk, each hand-off once. One that comes
  /// before anybody listens waits for the first listener.
  Stream<ReviewRef> get reviews => _reviews.stream;

  /// The engine's clock now, UTC epoch seconds: its last word plus the time
  /// since. Null before the first `stats`; `FrameStore.engineNow` stands in
  /// until then.
  double? get engineNow {
    final stats = _state.stats;
    final now = stats.now;
    if (now == null) return null;
    final elapsed = _clock() - stats.arrivedAt;
    return now + elapsed.inMicroseconds / Duration.microsecondsPerSecond;
  }

  @override
  void dispose() {
    _disposed = true;
    unawaited(_subscription.cancel());
    unawaited(_notices.close());
    unawaited(_alerts.close());
    unawaited(_reviews.close());
    for (final slice in [..._slices, ..._fast]) {
      slice.dispose();
    }
    super.dispose();
  }

  Slice<SessionState, T> _slice<T>(
    T Function(SessionState state) select, {
    bool fast = false,
  }) {
    final slice = Slice<SessionState, T>(() => _state, select);
    (fast ? _fast : _slices).add(slice);
    return slice;
  }

  void _receive(EngineNotice raw) {
    if (_notMine.contains(raw.type)) return;
    final notice = Notice.parse(raw);
    if (notice is AutoEventsNotice) _autoEventsKnown = true;
    _replace(reduceNotice(_state, notice, now: _clock()));
    _notices.add(notice);
    switch (notice) {
      case MonitorAlertNotice(:final event) when _alerted.add(event.id):
        _alerts.add(event);
      case ReviewNotice(:final event?):
        _reviews.add(event);
      case _:
    }
  }

  void _replace(SessionState next) {
    final before = _state;
    if (identical(before, next)) return;
    // Every part is readable before anybody is told, so a listener that reads
    // two of them never sees one old and one new.
    _state = next;
    for (final slice in [..._fast]) {
      if (slice.changed(before, next)) slice.tell();
    }
    for (final slice in [..._slices]) {
      if (slice.changed(before, next)) slice.tell();
    }
    if (_changedBesidesFast(before, next)) notifyListeners();
  }

  /// Whether a part other than the fast ones changed, whether or not anybody
  /// has asked for that part's listenable yet.
  static bool _changedBesidesFast(SessionState before, SessionState next) =>
      !identical(before.status, next.status) ||
      !identical(before.liveChannels, next.liveChannels) ||
      !identical(before.stations, next.stations) ||
      !identical(before.sources, next.sources) ||
      !identical(before.problems, next.problems) ||
      !identical(before.qc, next.qc) ||
      !identical(before.catalog, next.catalog) ||
      !identical(before.savedEvents, next.savedEvents) ||
      !identical(before.monitor, next.monitor) ||
      !identical(before.autoEvents, next.autoEvents) ||
      !identical(before.monitorPicks, next.monitorPicks) ||
      !identical(before.monitorCircles, next.monitorCircles) ||
      !identical(before.event, next.event) ||
      !identical(before.mseed, next.mseed) ||
      !identical(before.history, next.history) ||
      !identical(before.version, next.version);

  Future<void> _readVersion(EngineInvoke invoke) async {
    try {
      final version = await invoke('engine_info', const {});
      if (_disposed || version is! String) return;
      _replace(_state.copyWith(version: version));
    } catch (error, stackTrace) {
      // The status bar only leaves the version out.
      Log.handle(error, stackTrace, 'engine_info failed');
    }
  }
}

Duration Function() _monotonic() {
  final watch = Stopwatch()..start();
  return () => watch.elapsed;
}

/// A broadcast stream that keeps what nobody has heard for its first listener.
///
/// The desk's hand-off can reach the session before the route that loads it is
/// built, and it is never sent again.
final class _Handover<T> {
  late final StreamController<T> _controller = StreamController.broadcast(
    onListen: () {
      _waiting
        ..forEach(_controller.add)
        ..clear();
    },
  );
  final List<T> _waiting = [];

  Stream<T> get stream => _controller.stream;

  void add(T value) =>
      _controller.hasListener ? _controller.add(value) : _waiting.add(value);

  Future<void> close() => _controller.close();
}
