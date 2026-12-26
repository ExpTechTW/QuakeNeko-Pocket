/// What the review desk opens on.
library;

import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/workspace/review.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';

/// The hand-off reference of the event on show, or null when it names none.
ReviewRef? reviewRefOfView(EventView view) => reviewRefOf(
  path: view.path,
  autoId: view.autoId,
  originTime: view.origin?.time,
  reference: switch (view.reference) {
    final reference? => (id: reference.catalogId, time: reference.time),
    null => null,
  },
  picks: [for (final pick in view.picks) (nslc: pick.nslc, time: pick.time)],
);

/// The range the desk opens on for an event that names no reference: the review
/// window around its [originTime], else the fixed [window] shown, else the last
/// span of 5 min to 1 h before [now].
({double t0, double t1}) manualRange(
  double? originTime,
  TimeWindow window,
  double now,
) {
  if (originTime != null && originTime.isFinite) {
    return reviewWindow(originTime);
  }
  switch (window) {
    case FixedWindow(:final t0, :final t1):
      return (t0: t0, t1: t1);
    case LiveWindow(:final spanS):
      final t1 = now.floorToDouble();
      return (t0: t1 - spanS.clamp(300, 3600), t1: t1);
  }
}
