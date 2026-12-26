/// What a drag on the wave stage shows while it lasts.
library;

import 'package:flutter/widgets.dart';
import 'package:quakeneko_pocket/core/engine/model/pick.dart';
import 'package:quakeneko_pocket/features/wave/domain/wave_marks.dart';

/// What a touch in progress draws over the plot. Positions are in the plot.
sealed class StageTouch {
  const StageTouch({this.byMouse = false});

  /// Whether a mouse does it. A pointer covers nothing, so nothing is
  /// magnified for it.
  final bool byMouse;
}

/// A finger rests, or moves the time: the crosshair is under it.
@immutable
final class HoldTouch extends StageTouch {
  /// Held at [at], on the row [nslc].
  const HoldTouch({required this.at, required this.nslc});

  /// Where the finger is.
  final Offset at;

  /// The row under it.
  final String nslc;
}

/// A finger reads the time for the armed phase.
@immutable
final class ArmTouch extends StageTouch {
  /// [phase] would go to [time] on [nslc].
  const ArmTouch({
    required this.at,
    required this.nslc,
    required this.phase,
    required this.time,
  });

  /// Where the finger is.
  final Offset at;

  /// The row under it.
  final String nslc;

  /// The armed phase.
  final PickPhase phase;

  /// Null on a row without a time axis, which takes no pick.
  final double? time;
}

/// A finger moves the selected marker.
@immutable
final class MoveTouch extends StageTouch {
  /// [mark] is now at [time].
  const MoveTouch({
    required this.at,
    required this.mark,
    required this.time,
    super.byMouse,
  });

  /// Where the finger is.
  final Offset at;

  /// The marker as it was.
  final WaveMark mark;

  /// Where it is drawn.
  final double time;
}

/// A finger draws the time to zoom to.
@immutable
final class BoxTouch extends StageTouch {
  /// From [from] to [to] across the plot.
  const BoxTouch({
    required this.at,
    required this.from,
    required this.to,
    super.byMouse,
  });

  /// Where the finger is.
  final Offset at;

  /// Where it was put down.
  final double from;

  /// Where it is now.
  final double to;
}
