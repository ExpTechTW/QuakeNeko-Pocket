/// What the job bar shows from one moment to the next.
library;

import 'package:quakeneko_pocket/core/display/job.dart';
import 'package:quakeneko_pocket/core/engine/model/message.dart';
import 'package:quakeneko_pocket/core/engine/model/progress.dart';

/// What the bar shows, and when it has to be asked again although nothing new
/// came. Neither a job nor a message: the bar is closed.
typedef JobBarView = ({
  ProgressView? progress,
  MessageView? message,
  Duration? until,
});

/// The memory of the bar: a job that ends at once still can be read, a stage is
/// seen complete before the next one, and the outcome stays a moment.
final class JobBarMemory {
  /// How long the outcome stays.
  static const Duration hold = Duration(seconds: 3);

  /// How long a job shows at least. A real pick can end in a few hundred
  /// milliseconds.
  static const Duration least = Duration(milliseconds: 700);

  /// How long a stage stays at its full count.
  static const Duration full = Duration(milliseconds: 400);

  Duration? _startedAt;
  ProgressView? _last;
  ProgressView? _drawn;
  Duration? _fullSince;
  MessageView? _held;
  Duration? _heldUntil;

  /// The view at [now], a reading of a clock that only runs forward. [live] is
  /// the job of the engine and [message] what the event says.
  JobBarView at(
    Duration now, {
    required ProgressView? live,
    required MessageView? message,
  }) {
    if (live != null) {
      _startedAt ??= now;
      _last = live;
    }
    final started = _startedAt;
    final handover = stageHandover(
      next: started == null
          ? null
          : shownProgress(
              live: live,
              last: _last,
              visible: now - started,
              hasMessage: message != null,
              least: least,
            ),
      drawn: _drawn,
      fullSince: _fullSince,
      now: now,
      least: full,
    );
    final progress = handover.progress;
    final before = _drawn;
    _drawn = progress;
    if (progress != null) {
      if (progress.total <= 0 || progress.done < progress.total) {
        _fullSince = null;
      } else if (progress != before) {
        _fullSince = now;
      }
      _held = null;
      return (
        progress: progress,
        message: null,
        until:
            handover.until ??
            (live == null && started != null ? started + least : null),
      );
    }
    _fullSince = null;
    _startedAt = null;
    if (before != null) {
      _held = message;
      _heldUntil = now + hold;
    }
    if (_held != null && now >= _heldUntil!) _held = null;
    return (
      progress: null,
      message: _held,
      until: _held == null ? null : _heldUntil,
    );
  }
}
