/// Which groups of a toolbar fit on its one line.
///
/// A toolbar does not wrap and does not scroll: a control that scrolled away
/// is a control nobody finds. The groups that do not fit move into the `⋯`
/// menu instead, least essential first, and come back when there is room.
library;

import 'package:flutter/foundation.dart';

/// The groups of the wave toolbar, most essential first.
///
/// The declaration order is the priority. The reading order on the line is the
/// toolbar's own.
enum WaveToolbarGroup {
  /// `● Live` / back to live, or the full waveform in the review desk.
  live,

  /// P and S, the review desk's manual picking.
  picks,

  /// The filter: its label is the only place that says how the waves are
  /// filtered.
  filter,

  /// W S G O; the rows themselves show their view.
  view,

  /// dB and window, only while spectrogram rows show.
  spectro,

  /// Which picks show: the current event's or all.
  pickDisplay,

  /// The order of the rows.
  sort,

  /// The row height.
  rowHeight,

  /// The channel presets, also in the left panel.
  channels,

  /// P S and the predicted arrivals: a reading aid.
  legend,
}

/// What [fitGroups] decided.
@immutable
class ToolbarFit<K> {
  /// A fit.
  const ToolbarFit({
    required this.shown,
    required this.moved,
    required this.status,
    required this.primaryIcon,
  });

  /// On the line, in priority order.
  final List<K> shown;

  /// In `⋯`, in priority order.
  final List<K> moved;

  /// Whether the status label fits in the room left.
  final bool status;

  /// Whether the primary action shows its icon alone. False without one.
  final bool primaryIcon;
}

/// Sub-pixel widths add up with rounding errors; this much over still fits.
const double _epsilon = 0.01;

/// The groups on the line and the ones in `⋯`.
///
/// [available] is the width of the line and [fixed] what always stays on it
/// (the first group and `⋯`). [widths] has every group offered now; one left
/// out is not offered. From the first group that does not fit, it and every
/// less essential one move: a small group that jumped ahead of a larger one
/// would make the line change its order while a panel is being resized.
///
/// [primary] is the one action that never moves. It is placed before any
/// group: with its label while that fits, else as its icon.
///
/// [status] is no control. It takes room only when the controls leave some.
///
/// [more] is the width of a `⋯` that takes room only once something waits in
/// it, for a bar whose last group would otherwise stand off its edge.
ToolbarFit<K> fitGroups<K>({
  required double available,
  required double fixed,
  required List<K> priority,
  required Map<K, double> widths,
  ({double whole, double icon})? primary,
  double? status,
  double more = 0,
}) {
  if (more > 0) {
    final all = fitGroups(
      available: available,
      fixed: fixed,
      priority: priority,
      widths: widths,
      primary: primary,
      status: status,
    );
    if (all.moved.isEmpty && !all.primaryIcon) return all;
  }
  var room = available - fixed - more;
  var primaryIcon = false;
  if (primary != null) {
    primaryIcon = primary.whole > room + _epsilon;
    room -= primaryIcon ? primary.icon : primary.whole;
  }
  final shown = <K>[];
  final moved = <K>[];
  for (final id in priority) {
    final width = widths[id];
    if (width == null) continue;
    if (moved.isEmpty && width <= room + _epsilon) {
      shown.add(id);
      room -= width;
    } else {
      moved.add(id);
    }
  }
  return ToolbarFit(
    shown: shown,
    moved: moved,
    status: status != null && status <= room + _epsilon,
    primaryIcon: primaryIcon,
  );
}
