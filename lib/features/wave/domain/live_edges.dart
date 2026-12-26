/// The right edge of a live plot.
library;

import 'package:quakeneko_pocket/shared/wave/plot_edges.dart';

/// How far the right edge may fall behind the last one and still wait there,
/// seconds.
const double _jitterS = 0.5;

/// [next], or [last] when the right edge would step back by less than half a
/// second at the same span.
///
/// Frames reach the page at uneven intervals, so a new one can say a `now` a
/// little before the one the page counted on to. The traces wait there instead
/// of stepping backwards.
PlotEdges heldEdges(PlotEdges next, PlotEdges? last) =>
    last != null &&
        last.span == next.span &&
        next.right < last.right &&
        last.right - next.right < _jitterS
    ? last
    : next;
