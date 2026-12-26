/// Figures of the status bar that are worked out here.
library;

import 'dart:math' as math;

import 'package:quakeneko_pocket/core/engine/model/nslc.dart';
import 'package:quakeneko_pocket/core/engine/model/pick.dart';

/// The crustal P velocity the S−P distance assumes, km/s.
const double statusVp = 6;

/// The Vp/Vs the S−P distance assumes.
const double statusVpVs = 1.73;

/// The S−P time of the station of the row [nslc], and the distance it means:
/// `(tS − tP) · Vp / (Vp/Vs − 1)`.
///
/// Null unless the station has both picks, on any component, and S comes after
/// P.
({double seconds, double km})? sMinusP(List<PickItem> picks, String? nslc) {
  if (nslc == null) return null;
  final station = stationOf(nslc);
  double? timeOf(PickPhase phase) {
    for (final pick in picks) {
      if (pick.phase == phase.wire &&
          pick.time.isFinite &&
          stationOf(pick.nslc) == station) {
        return pick.time;
      }
    }
    return null;
  }

  final p = timeOf(PickPhase.p);
  final s = timeOf(PickPhase.s);
  if (p == null || s == null || s <= p) return null;
  final seconds = s - p;
  return (seconds: seconds, km: seconds * statusVp / (statusVpVs - 1));
}

/// Problems nobody has read: all of them so far, less the ones there were when
/// the log was last opened from this window.
int unreadProblems(int total, int seen) => math.max(0, total - seen);
