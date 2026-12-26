/// Which automatic events are news.
library;

import 'package:quakeneko_pocket/core/engine/model/monitor.dart';

/// Remembers the automatic events of one window, to tell the ones that have
/// just been located from the ones that were there.
///
/// It never decides that an event deserves an alert: only the engine's notice
/// does. It finds the new events the engine sends no alert for, which get a
/// softer sound.
final class NewEvents {
  Set<String>? _seen;
  final Set<String> _alerted = {};

  /// The engine alerted about event [id].
  void alerted(String id) {
    _alerted.add(id);
    _seen?.add(id);
  }

  /// The monitor's list is [items] now. True when one of them is new, stands
  /// and is below [threshold], or has no magnitude yet.
  ///
  /// The first list holds what the engine kept from before, and while an
  /// archive is replayed every event is an old one: both only count as seen.
  /// [monitor] is null until the engine has reported it, and its list is not
  /// complete before that.
  bool take(
    List<AutoEventItem> items, {
    required MonitorView? monitor,
    required double threshold,
  }) {
    if (monitor == null) return false;
    final seen = _seen;
    if (seen == null || monitor.replay != null) {
      (_seen ??= {}).addAll(items.map((item) => item.id));
      return false;
    }
    var found = false;
    for (final item in items) {
      if (!seen.add(item.id)) continue;
      if (item.status == AutoEventStatus.withdrawn) continue;
      if (_alerted.contains(item.id)) continue;
      final magnitude = item.magnitude?.value;
      final alertComes =
          magnitude != null && magnitude.isFinite && magnitude >= threshold;
      if (!alertComes) found = true;
    }
    return found;
  }
}
