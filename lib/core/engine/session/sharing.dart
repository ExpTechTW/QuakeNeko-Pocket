/// Keeps the identity of what did not change between two notices.
///
/// The engine sends whole views: during a job the event view comes ten times a
/// second with one counter changed. These give back the previous object for
/// every part that is equal, so `identical` answers "did it change" and a
/// widget that reads one part is left alone.
library;

import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/progress.dart';

/// [prev] when the two are equal, else [next]. Wire classes compare deeply.
T shareValue<T>(T prev, T next) =>
    identical(prev, next) || prev == next ? prev : next;

/// [next] with every item that equals the one at its place in [prev] replaced
/// by it; [prev] itself when nothing changed.
List<T> shareList<T>(List<T> prev, List<T> next) {
  if (identical(prev, next)) return prev;
  List<T>? out;
  if (prev.length != next.length) out = [];
  for (var i = 0; i < next.length; i++) {
    final item = i < prev.length ? shareValue(prev[i], next[i]) : next[i];
    if (out == null && !identical(item, prev[i])) {
      out = [...prev.getRange(0, i)];
    }
    out?.add(item);
  }
  return out == null ? prev : List.unmodifiable(out);
}

/// [prev] when the two hold the same entries, else [next].
Map<K, V> shareMap<K, V>(Map<K, V> prev, Map<K, V> next) {
  if (prev.length != next.length) return next;
  for (final entry in next.entries) {
    if (!prev.containsKey(entry.key) || prev[entry.key] != entry.value) {
      return next;
    }
  }
  return prev;
}

/// [prev] when the two have the same members, else [next].
Set<T> shareSet<T>(Set<T>? prev, Set<T> next) =>
    prev != null && prev.length == next.length && prev.containsAll(next)
    ? prev
    : next;

/// A job's progress with the rows that did not move shared.
ProgressView? shareProgress(ProgressView? prev, ProgressView? next) {
  if (prev == null || next == null) return next;
  final shared = next.copyWith(rows: shareList(prev.rows, next.rows));
  return shareValue(prev, shared);
}

/// The next event view shared with the previous one, or the previous one
/// itself when only `progress` differs: the running job's progress is read
/// beside the view, so the counter does not redraw what reads the event.
EventView shareEvent(EventView? prev, EventView next) {
  if (prev == null) return next;
  final shared = next.copyWith(
    scope: shareValue(prev.scope, next.scope),
    reference: shareValue(prev.reference, next.reference),
    picks: shareList(prev.picks, next.picks),
    otherPicks: shareList(prev.otherPicks, next.otherPicks),
    events: shareList(prev.events, next.events),
    origin: _shareOrigin(prev.origin, next.origin),
    magnitudes: shareList(prev.magnitudes, next.magnitudes),
    magnitudeDiagnostics: shareList(
      prev.magnitudeDiagnostics,
      next.magnitudeDiagnostics,
    ),
    cmt: shareValue(prev.cmt, next.cmt),
    wphase: shareValue(prev.wphase, next.wphase),
    prerequisites: shareValue(prev.prerequisites, next.prerequisites),
    globalStations: shareValue(prev.globalStations, next.globalStations),
    measuring: shareProgress(prev.measuring, next.measuring),
    message: shareValue(prev.message, next.message),
    tables: shareValue(prev.tables, next.tables),
  );
  return prev == shared.copyWith(progress: prev.progress) ? prev : shared;
}

OriginView? _shareOrigin(OriginView? prev, OriginView? next) {
  if (prev == null || next == null) return next;
  return shareValue(
    prev,
    next.copyWith(arrivals: shareList(prev.arrivals, next.arrivals)),
  );
}
