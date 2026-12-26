/// What the live window's event column shows.
library;

import 'package:flutter/foundation.dart';
import 'package:quakeneko_pocket/features/events/domain/event_summary.dart';

export 'package:quakeneko_pocket/features/events/domain/event_summary.dart'
    show EventGroup;

/// The chosen group and whether the open event's details are unfolded.
///
/// The page owns one: the column is taken down when it is folded, and only the
/// user changes these two. They are not stored.
final class EventsColumnController extends ChangeNotifier {
  EventGroup _group = EventGroup.auto;
  bool _details = false;

  /// The list on show.
  EventGroup get group => _group;

  set group(EventGroup value) {
    if (_group == value) return;
    _group = value;
    notifyListeners();
  }

  /// Whether the open event's cards are unfolded. It stays as it is from one
  /// event to the next.
  bool get details => _details;

  set details(bool value) {
    if (_details == value) return;
    _details = value;
    notifyListeners();
  }
}
