/// How long things may move, and when they may not.
library;

import 'package:flutter/widgets.dart';

/// Durations of the few things that animate.
abstract final class QnMotion {
  const QnMotion._();

  /// A colour or a panel changing after a touch.
  static const Duration quick = Duration(milliseconds: 120);

  /// A progress bar growing to its next real fraction.
  static const Duration progress = Duration(milliseconds: 150);

  /// One breath of a progress bar whose total is not known yet.
  static const Duration pulse = Duration(milliseconds: 1600);

  /// Whether the system asks for less motion.
  static bool reduced(BuildContext context) =>
      MediaQuery.maybeDisableAnimationsOf(context) ?? false;

  /// [duration], or nothing when the system asks for less motion.
  static Duration of(BuildContext context, Duration duration) =>
      reduced(context) ? Duration.zero : duration;
}
