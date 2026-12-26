/// Points the desk's map at a location the engine has just found.
library;

import 'package:flutter/foundation.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';

/// Watches the event of [desk] until the returned callback runs.
///
/// Only the map's camera moves: which tab is open is the user's choice. A
/// location counts as new when the event, its time or its place is another
/// one, so a new magnitude leaves the camera where the user put it. While a job
/// holds the event its location may still change, and nothing moves.
VoidCallback followLocation(WindowScope desk) {
  String? shown;
  void onEvent() {
    final event = desk.session.event.value;
    final origin = event?.origin;
    if (event == null || origin == null) {
      shown = null;
      return;
    }
    final key = _keyOf(event, origin);
    if (key == null || event.pending != null || key == shown) return;
    shown = key;
    desk.workspace.focusMap((lat: origin.lat!, lon: origin.lon!));
  }

  desk.session.event.addListener(onEvent);
  onEvent();
  return () => desk.session.event.removeListener(onEvent);
}

String? _keyOf(EventView event, OriginView origin) {
  final OriginView(:lat, :lon, :time) = origin;
  if (lat == null || lon == null || !lat.isFinite || !lon.isFinite) return null;
  return [
    event.currentId,
    if (time != null && time.isFinite) time.toStringAsFixed(3) else '',
    lat.toStringAsFixed(4),
    lon.toStringAsFixed(4),
  ].join(':');
}
