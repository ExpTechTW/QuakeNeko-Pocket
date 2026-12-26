/// The time range of the records a review desk holds.
library;

import 'package:quakeneko_pocket/core/engine/model/history.dart';

/// From the first to the last sample: of the fetched history once it is there,
/// else of the imported files. Null while nothing is loaded.
({double t0, double t1})? loadedRange(
  HistoryView? history,
  MseedLoadedView? files,
) => switch (history) {
  HistoryView(state: HistoryState.ready, :final t0?, :final t1?) => (
    t0: t0,
    t1: t1,
  ),
  _ => files == null || !files.hasSpan ? null : (t0: files.t0, t1: files.t1),
};
