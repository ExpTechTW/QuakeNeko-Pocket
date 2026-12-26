/// One notice stream for any number of listeners, late ones included.
library;

import 'dart:async';

import 'package:quakeneko_pocket/core/engine/engine_notice.dart';

/// The notices the engine keeps for a page that subscribes late, in the order
/// it replays them (`retained_notices` in the desktop shell's `notice.rs`).
const List<String> retainedNotices = [
  'config',
  'responses',
  'status',
  'sources',
  'stations',
  'catalog',
  'saved_events',
  'monitor',
  'auto_events',
  'monitor_picks',
  'monitor_circles',
  'mseed_loaded',
  'history',
  'station_qc',
  'problem',
  'event',
];

/// Said once: a listener that comes later must not raise the alert or load the
/// event again.
const Set<String> _saidOnce = {'monitor_alert', 'review'};

/// Fans one notice stream out.
///
/// The session, the settings mirror and a feature all listen, and each has to
/// see the same thing whenever it starts: first the latest notice of every
/// retained kind, in the engine's order, then the last notice when it is
/// another one, then everything as it comes.
final class NoticeHub {
  /// Listens to [source] at once.
  NoticeHub(Stream<EngineNotice> source) {
    _subscription = source.listen(
      add,
      onError: _live.addError,
      onDone: () => unawaited(_live.close()),
    );
  }

  late final StreamSubscription<EngineNotice> _subscription;
  // Synchronous, so a listener that starts between two notices can neither miss
  // one nor get it twice: the replay already holds everything handed out.
  final StreamController<EngineNotice> _live = StreamController.broadcast(
    sync: true,
  );
  final Map<String, EngineNotice> _retained = {};
  EngineNotice? _last;

  /// The replay, then every notice. Listen as often as needed.
  late final Stream<EngineNotice> notices = Stream.multi((listener) {
    replay().forEach(listener.add);
    final live = _live.stream.listen(
      listener.addSync,
      onError: listener.addErrorSync,
      onDone: listener.closeSync,
    );
    listener.onCancel = live.cancel;
  }, isBroadcast: true);

  /// What a listener that starts now is given first.
  List<EngineNotice> replay() {
    final notices = [for (final kind in retainedNotices) ?_retained[kind]];
    final last = _last;
    if (last != null && !notices.contains(last)) notices.add(last);
    return notices;
  }

  /// Hands out one notice.
  void add(EngineNotice notice) {
    if (retainedNotices.contains(notice.type)) _retained[notice.type] = notice;
    if (!_saidOnce.contains(notice.type)) _last = notice;
    if (!_live.isClosed) _live.add(notice);
  }

  /// Stops listening and ends every listener's stream.
  Future<void> dispose() async {
    await _subscription.cancel();
    await _live.close();
  }
}
