/// Where the map goes by itself: to an event that was opened or located, and
/// back when it is closed.
library;

import 'package:quakeneko_pocket/core/display/channels.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/monitor.dart';
import 'package:quakeneko_pocket/features/map/domain/map_marks.dart';

/// A circle to show.
typedef EventFocus = ({LatLon at, double radiusKm});

/// The least that a fit shows around an event, km, so that it never ends on
/// one point.
const double focusMinKm = 25;

/// The open event: its origin with the error circle, else the catalogue's
/// place, else null.
EventFocus? eventFocus(EventView? event) {
  final origin = originPlace(event);
  if (origin != null) {
    final erh = originErhKm(event) ?? 0;
    return (at: origin, radiusKm: erh > focusMinKm ? erh : focusMinKm);
  }
  final reference = referencePlace(event);
  return reference == null ? null : (at: reference, radiusKm: focusMinKm);
}

/// The newest automatic event that was not withdrawn, else any that has a
/// place, else null. [items] are newest first.
EventFocus? latestAutoFocus(Iterable<AutoEventItem> items) {
  final placed = [
    for (final item in items)
      if (placeOf(item.origin.lat, item.origin.lon) != null) item,
  ];
  final latest =
      placed
          .where((item) => item.status != AutoEventStatus.withdrawn)
          .firstOrNull ??
      placed.firstOrNull;
  return latest == null
      ? null
      : (
          at: (lat: latest.origin.lat, lon: latest.origin.lon),
          radiusKm: focusMinKm,
        );
}

/// The points to fit for [focus].
List<LatLon> focusPoints(EventFocus focus) =>
    circleRing(focus.at, focus.radiusKm, steps: 16);

/// What the automatic fit has seen of an event.
typedef FitMemo = ({String? eventKey, String? catalogId, bool located});

/// Nothing seen yet.
const FitMemo fitStart = (eventKey: null, catalogId: null, located: false);

/// Whether the map goes to an event by itself. `fit`: another event was opened,
/// a catalogue event loaded, or the open one got its first origin. A new
/// location of the same event is no reason. `exited`: an event that was on the
/// map was closed, and the map goes back to the newest automatic one.
({FitMemo memo, bool fit, bool exited}) fitTrigger(
  FitMemo memo,
  EventView? event,
) {
  final catalogId = event?.reference?.catalogId;
  final located = originPlace(event) != null;
  final onMap = eventFocus(event) != null;
  final eventKey = onMap
      ? event!.autoId ?? event.path ?? catalogId ?? event.currentId
      : null;
  final switched = eventKey != null && eventKey != memo.eventKey;
  final loaded = catalogId != null && catalogId != memo.catalogId;
  final appeared = located && !memo.located;
  return (
    memo: (eventKey: eventKey, catalogId: catalogId, located: located),
    fit: onMap && (switched || loaded || appeared),
    exited: !onMap && (memo.located || memo.catalogId != null),
  );
}
