/// The alerts waiting on the monitor wall.
///
/// Each one waits until the user dismisses or reviews it. The banner shows the
/// newest and how many more wait. Nothing here decides that an event deserves
/// an alert: only the engine's notice does.
library;

import 'package:quakeneko_pocket/core/engine/model/monitor.dart';
import 'package:quakeneko_pocket/core/workspace/review.dart';

/// Alerts kept waiting; past this many the oldest goes.
const int alertQueueMax = 50;

/// [queue], newest first, with [item] in front. An alert for the same event is
/// replaced.
List<AutoEventItem> pushAlert(List<AutoEventItem> queue, AutoEventItem item) =>
    List.unmodifiable(
      [
        item,
        ...queue.where((other) => other.id != item.id),
      ].take(alertQueueMax),
    );

/// [queue] without the alert of event [id], or [queue] itself when it has none.
List<AutoEventItem> dismissAlert(List<AutoEventItem> queue, String id) =>
    queue.any((item) => item.id == id)
    ? List.unmodifiable(queue.where((item) => item.id != id))
    : queue;

/// What the banner draws: an event, and how many [more] alerts wait.
typedef AlertBannerView = ({AutoEventItem item, int more});

/// The newest alert of [queue], or null.
///
/// Its values are the engine's [latest] for that event while it is listed, so
/// that an update after the alert shows (a magnitude, a place, a withdrawal).
AlertBannerView? alertBannerOf(
  List<AutoEventItem> queue,
  List<AutoEventItem> latest,
) {
  if (queue.isEmpty) return null;
  final first = queue.first;
  return (
    item: latest.firstWhere(
      (other) => other.id == first.id,
      orElse: () => first,
    ),
    more: queue.length - 1,
  );
}

/// What the review desk is handed for the automatic event [item]: its id, its
/// origin time, and the stations of the monitor's [picks] for it, the earliest
/// first.
///
/// The monitor keeps its picks for a while only. Without them the desk loads
/// the stations of its own selection.
ReviewRef alertReviewRef(AutoEventItem item, List<MonitorPickItem> picks) {
  final own = [
    for (final (index, pick) in picks.indexed)
      if (pick.autoId == item.id) (index: index, pick: pick),
  ];
  // List.sort is not stable.
  own.sort((a, b) {
    final byTime = a.pick.time.compareTo(b.pick.time);
    return byTime != 0 ? byTime : a.index - b.index;
  });
  final time = item.origin.time;
  return ReviewRef(
    kind: ReviewKind.auto,
    id: item.id,
    time: time.isFinite ? time : null,
    stations: pickStations([for (final entry in own) entry.pick.nslc]),
  );
}
