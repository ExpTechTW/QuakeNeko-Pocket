/// The review hand-off: how an event gets from anywhere to the review desk.
///
/// A reference names the event. The desk loads the event's data scope through
/// its history query and then opens the event's own picks and origin on it.
/// Nothing here talks to an engine: the caller starts the fetch, sends the
/// command, and passes the history notices on.
library;

import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:quakeneko_pocket/core/workspace/nslc_key.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';

/// The review window starts this long before the origin time, seconds.
const double reviewLeadS = 30;

/// And ends this long after it.
const double reviewTailS = 150;

/// The review window around an origin [time]. One pair for every path that
/// opens a review or reads an event's time.
({double t0, double t1}) reviewWindow(double time) =>
    (t0: time - reviewLeadS, t1: time + reviewTailS);

final RegExp _stationCode = RegExp(
  r'^[A-Za-z0-9_-]{1,16}\.[A-Za-z0-9_-]{1,16}$',
);

/// The `NET.STA` of each picked channel, in first-seen order, once each.
List<String> pickStations(Iterable<String> nslcs) => {
  for (final nslc in nslcs)
    if (nslc.contains('.'))
      if (stationOfKey(nslc.trim()) case final code
          when _stationCode.hasMatch(code))
        code,
}.toList();

/// Where an event came from, which is how the desk opens it.
enum ReviewKind {
  /// The monitor located it.
  auto,

  /// The catalogue lists it.
  catalog,

  /// It is a saved file.
  saved,
}

/// An event to review.
@immutable
final class ReviewRef {
  /// [id] is the automatic event's id, the catalogue's id or the file, by
  /// [kind]. [time] is null when no time is known.
  const ReviewRef({
    required this.kind,
    required this.id,
    this.time,
    this.stations = const [],
  });

  /// Where it came from.
  final ReviewKind kind;

  /// What names it there.
  final String id;

  /// Origin time, epoch seconds.
  final double? time;

  /// `NET.STA` of its picks; empty when unknown.
  final List<String> stations;

  /// Reads a reference that came from outside. Null when it is none; a station
  /// that is no station code is dropped.
  static ReviewRef? fromJson(Object? raw) {
    if (raw is! Map) return null;
    final id = raw['id'];
    final time = raw['time'];
    final stations = raw['stations'];
    for (final kind in ReviewKind.values) {
      if (kind.name != raw['kind']) continue;
      if (id is! String || id.trim().isEmpty) return null;
      return ReviewRef(
        kind: kind,
        id: id.trim(),
        time: time is num && time.isFinite ? time.toDouble() : null,
        stations: stations is List
            ? {
                for (final code in stations)
                  if (code is String && _stationCode.hasMatch(code)) code,
              }.toList()
            : const [],
      );
    }
    return null;
  }

  /// The shape `review` notices carry.
  Map<String, Object?> toJson() => {
    'kind': kind.name,
    'id': id,
    'time': time,
    'stations': stations,
  };

  /// What loads its own picks and origin. Null for a catalogue earthquake: its
  /// waveforms are all there is to load.
  OpenAction? get openAction => switch (kind) {
    ReviewKind.auto => OpenAction.autoEvent(id),
    ReviewKind.saved => OpenAction.savedEvent(id),
    ReviewKind.catalog => null,
  };

  @override
  bool operator ==(Object other) =>
      other is ReviewRef &&
      other.kind == kind &&
      other.id == id &&
      other.time == time &&
      listEquals(other.stations, stations);

  @override
  int get hashCode => Object.hash(kind, id, time, Object.hashAll(stations));

  @override
  String toString() => 'ReviewRef(${toJson()})';
}

/// The reference of the event on show, or null when it names none.
///
/// A saved file comes first: it holds the edits made since, while an automatic
/// event's own file holds what the monitor found. The time is the origin's, else
/// the catalogue's, else the earliest pick's.
ReviewRef? reviewRefOf({
  String? path,
  String? autoId,
  double? originTime,
  ({String id, double time})? reference,
  Iterable<({String nslc, double time})> picks = const [],
}) {
  final (kind, id) = switch ((path, autoId, reference)) {
    (final String file, _, _) when file.isNotEmpty => (ReviewKind.saved, file),
    (_, final String auto, _) when auto.isNotEmpty => (ReviewKind.auto, auto),
    (_, _, final catalog?) => (ReviewKind.catalog, catalog.id),
    _ => (null, ''),
  };
  if (kind == null) return null;
  final pickTimes = [
    for (final pick in picks)
      if (pick.time.isFinite) pick.time,
  ];
  final double? time;
  if (originTime != null && originTime.isFinite) {
    time = originTime;
  } else if (reference != null && reference.time.isFinite) {
    time = reference.time;
  } else {
    time = pickTimes.isEmpty ? null : pickTimes.reduce(math.min);
  }
  return ReviewRef(
    kind: kind,
    id: id,
    time: time,
    stations: pickStations([for (final pick in picks) pick.nslc]),
  );
}

/// History keys (`<source id>|NET.STA`) for [stations], on [archiveId], the
/// first FDSN archive in the user's sources.
///
/// A one-off list: the saved selection stays the user's. Empty without an
/// archive or without stations, and the fetch then takes that selection.
List<String> scopeKeys(String? archiveId, List<String> stations) =>
    archiveId == null
    ? const []
    : [for (final code in stations) '$archiveId|$code'];

/// A hand-off's scope as the history query shows it, until the user changes the
/// query.
@immutable
final class ScopeQuery {
  const ScopeQuery._({
    required this.ref,
    required this.t0,
    required this.t1,
    required this.keys,
  });

  /// The scope of [ref], or null without an origin time.
  static ScopeQuery? of(ReviewRef ref, {String? archiveId}) {
    final time = ref.time;
    if (time == null || !time.isFinite) return null;
    final (:t0, :t1) = reviewWindow(time);
    final keys = scopeKeys(archiveId, ref.stations);
    return ScopeQuery._(
      ref: ref,
      t0: t0,
      t1: t1,
      keys: keys.isEmpty ? null : keys,
    );
  }

  /// The hand-off it shows.
  final ReviewRef ref;

  /// The window as fetched.
  final double t0;

  /// See [t0].
  final double t1;

  /// The event's stations as history keys; null takes the user's selection.
  final List<String>? keys;

  /// The query's start, whole seconds.
  double get start => t0.floorToDouble();

  /// The query's span, seconds. Need not be one of the listed ones.
  double get span => (t1 - t0).roundToDouble();
}

/// Where a history fetch is.
enum HistoryPhase {
  /// Nothing asked.
  idle,

  /// On its way.
  loading,

  /// Landed.
  ready,

  /// Failed, or refused.
  error,
}

/// The scope fetch a hand-off starts: its window, and what starts it.
typedef ScopeFetch = ({double t0, double t1, Future<void> Function() run});

/// Opens a handed-over event once its data has landed.
///
/// The order matters: a fetch that lands replaces the desk's workspace, so an
/// event opened before it would be cleared. The owner passes every history
/// notice of the desk's engine to [onHistory].
class ReviewLoader {
  /// [open] sends the command that loads the event.
  ReviewLoader({required this._open});

  final void Function(OpenAction action) _open;
  _WaitingOpen? _waiting;

  /// Starts [fetch] and opens [ref] once it has settled.
  ///
  /// A failed fetch still opens the event, without waveforms, and so does one
  /// that is refused: the returned future then fails, for the caller to report.
  /// Without a fetch the event opens at once. Another load drops an open that is
  /// still waiting.
  Future<void> load(ReviewRef ref, [ScopeFetch? fetch]) async {
    _waiting = null;
    final action = ref.openAction;
    if (fetch == null) {
      if (action != null) _open(action);
      return;
    }
    if (action == null) return fetch.run();
    final waiting = _WaitingOpen(action, fetch.t0, fetch.t1);
    _waiting = waiting;
    try {
      await fetch.run();
    } catch (_) {
      if (identical(_waiting, waiting)) _finish(opens: true);
      rethrow;
    }
  }

  /// A history notice.
  ///
  /// The engine runs fetches in order and drops a superseded one without an
  /// answer. Another window loading before this one is an earlier fetch and is
  /// ignored; one loading after it drops the open, because it replaces the
  /// workspace.
  void onHistory(HistoryPhase phase, {double? t0, double? t1}) {
    final waiting = _waiting;
    if (waiting == null) return;
    final ours = t0 == waiting.t0 && t1 == waiting.t1;
    switch (phase) {
      case HistoryPhase.idle:
        return;
      case HistoryPhase.loading:
        if (ours) {
          waiting.loading = true;
        } else if (waiting.loading) {
          _finish(opens: false);
        }
      case HistoryPhase.error when ours:
        _finish(opens: true);
      case HistoryPhase.ready when ours && waiting.loading:
        _finish(opens: true);
      case HistoryPhase.ready || HistoryPhase.error:
        return;
    }
  }

  void _finish({required bool opens}) {
    final waiting = _waiting;
    _waiting = null;
    if (opens && waiting != null) _open(waiting.action);
  }
}

class _WaitingOpen {
  _WaitingOpen(this.action, this.t0, this.t1);

  final OpenAction action;
  final double t0;
  final double t1;
  bool loading = false;
}

/// What the desk loaded last, for its data chip.
@immutable
sealed class DeskScope {
  const DeskScope();
}

/// A handed-over event's scope.
final class EventScope extends DeskScope {
  /// The event [id] of [kind], over `[t0, t1]` on [stations] stations.
  const EventScope({
    required this.kind,
    required this.id,
    required this.t0,
    required this.t1,
    required this.stations,
  });

  /// Where the event came from.
  final ReviewKind kind;

  /// What names it there.
  final String id;

  /// Left edge, epoch seconds.
  final double t0;

  /// Right edge, epoch seconds.
  final double t1;

  /// How many stations the fetch asked for.
  final int stations;
}

/// A history query of the user's.
final class QueryScope extends DeskScope {
  /// Over `[t0, t1]` on [stations] stations.
  const QueryScope({
    required this.t0,
    required this.t1,
    required this.stations,
  });

  /// Left edge, epoch seconds.
  final double t0;

  /// Right edge, epoch seconds.
  final double t1;

  /// How many stations the fetch asked for.
  final int stations;
}

/// Files.
final class FileScope extends DeskScope {
  /// The files the user imported.
  const FileScope();
}

/// The data tab's two sources.
enum DeskSource {
  /// The history query.
  history,

  /// File import.
  file,
}

/// An earthquake of the catalogue, as the desk keeps it for reference.
typedef ReferenceOrigin = ({
  double time,
  double lat,
  double lon,
  double? depthKm,
  double? magnitude,
  String? magType,
});

/// A catalogue hand-off's earthquake: what the station list sorts by and the
/// magnitude shown while the desk has none of its own. Never a located origin,
/// and it creates no event. [origin] is null until the catalogue lists [id].
typedef DeskReference = ({String id, double? time, ReferenceOrigin? origin});

/// The review desk's own state: what its data chip, its data tab and the
/// hand-off share.
///
/// It outlives the data tab, which is only there while it shows. A hand-off that
/// comes while the tab is folded waits here, and nothing loads twice when the
/// tab comes back.
class ReviewDesk extends ChangeNotifier {
  /// Opens on [source]. [event] is the first hand-off.
  ReviewDesk({
    DeskSource source = DeskSource.history,
    this.range,
    ReviewRef? event,
  }) : _source = event == null ? source : DeskSource.history {
    if (event != null) {
      _seq = 1;
      _request = (seq: 1, ref: event);
      _reference = _referenceOf(event);
    }
  }

  /// The range the desk was opened on: the query's first window.
  final ({double t0, double t1})? range;

  DeskSource _source;
  bool _rangeDone = false;
  int _seq = 0;
  ({int seq, ReviewRef ref})? _request;
  ({int seq, double t0, double t1})? _pickTime;
  DeskScope? _scope;
  ScopeQuery? _query;
  DeskReference? _reference;

  /// What the data tab shows.
  DeskSource get source => _source;

  /// [range] was fetched, or its station picker opened.
  bool get rangeDone => _rangeDone;

  /// The hand-off not loaded yet. Its number grows, so that the same event asked
  /// for again loads again.
  ({int seq, ReviewRef ref})? get request => _request;

  /// A catalogue row's time for the query, not applied yet.
  ({int seq, double t0, double t1})? get pickTime => _pickTime;

  /// What the desk loaded last.
  DeskScope? get scope => _scope;

  /// The latest hand-off's scope, which the query shows until the user changes
  /// it.
  ScopeQuery? get query => _query;

  /// The latest hand-off's catalogue earthquake.
  DeskReference? get reference => _reference;

  /// A hand-off. It replaces the last one's query and earthquake.
  void handOver(ReviewRef ref) {
    _seq += 1;
    _request = (seq: _seq, ref: ref);
    _source = DeskSource.history;
    _query = null;
    _reference = _referenceOf(ref);
    notifyListeners();
  }

  /// Request [seq] was loaded.
  void done(int seq) {
    if (_request?.seq != seq) return;
    _request = null;
    notifyListeners();
  }

  /// A catalogue row's window for the query.
  void setPickTime(double t0, double t1) {
    _pickTime = (seq: (_pickTime?.seq ?? 0) + 1, t0: t0, t1: t1);
    notifyListeners();
  }

  /// The time [seq] was applied.
  void pickTimeDone(int seq) {
    if (_pickTime?.seq != seq) return;
    _pickTime = null;
    notifyListeners();
  }

  /// Shows the history query or the file import.
  void setSource(DeskSource source) {
    if (_source == source) return;
    _source = source;
    notifyListeners();
  }

  /// What the desk loads now. A query over a window without the earthquake's
  /// time drops the earthquake: it is no longer what the desk shows.
  void setScope(DeskScope? scope) {
    if (identical(_scope, scope)) return;
    _scope = scope;
    if (scope is QueryScope) {
      final time = _reference?.origin?.time ?? _reference?.time;
      if (time == null || time < scope.t0 || time > scope.t1) {
        _reference = null;
      }
    }
    notifyListeners();
  }

  /// The scope the query shows; null ends it.
  void setQuery(ScopeQuery? query) {
    if (identical(_query, query)) return;
    _query = query;
    notifyListeners();
  }

  /// The catalogue has listed the earthquake [id]. Taken once, and only when it
  /// is the one waited for.
  void resolveReference(String id, ReferenceOrigin origin) {
    final reference = _reference;
    if (reference == null ||
        reference.id != id ||
        reference.origin != null ||
        !origin.lat.isFinite ||
        !origin.lon.isFinite) {
      return;
    }
    _reference = (id: id, time: reference.time, origin: origin);
    notifyListeners();
  }

  /// [range] was fetched, or its picker asked for stations.
  void rangeFetched() {
    if (_rangeDone) return;
    _rangeDone = true;
    notifyListeners();
  }

  /// The earthquake a hand-off of [ref] keeps, with what is known of the same
  /// one already.
  DeskReference? _referenceOf(ReviewRef ref) {
    if (ref.kind != ReviewKind.catalog) return null;
    final current = _reference;
    if (current != null && current.id == ref.id) return current;
    return (id: ref.id, time: ref.time, origin: null);
  }
}
