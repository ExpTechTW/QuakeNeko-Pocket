/// The rows of an event list, and of the picks that belong to no event.
library;

import 'package:flutter/foundation.dart';
import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/display/monitor_format.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/message.dart';
import 'package:quakeneko_pocket/core/engine/model/pick.dart';
import 'package:quakeneko_pocket/core/engine/model/workspace_event.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

/// A row's chips, in the order they are drawn.
enum EventChip {
  /// No origin yet.
  unlocated,

  /// Its picks changed after the location.
  stale,

  /// Edits that were not saved.
  dirty,

  /// From the catalogue.
  catalog,

  /// From the auto monitor.
  auto,
}

/// The chips of [item]. An event without an origin cannot also be stale.
List<EventChip> eventChips(WorkspaceEvent item) => [
  if (!item.located)
    EventChip.unlocated
  else if (item.originStale)
    EventChip.stale,
  if (item.dirty) EventChip.dirty,
  if (item.reference != null) EventChip.catalog,
  if (item.autoId != null) EventChip.auto,
];

/// One workspace event as a list draws it.
@immutable
final class EventListRow {
  /// The row of [event], which is the [current] one or not.
  EventListRow(this.event, {required this.current})
    : chips = List.unmodifiable(eventChips(event));

  /// What the engine sent.
  final WorkspaceEvent event;

  /// Whether the desk works on it.
  final bool current;

  /// See [eventChips].
  final List<EventChip> chips;

  /// Its id.
  String get id => event.id;

  /// `#3`.
  String get label => '#${event.number}';

  /// Origin time, else first pick time; null for an empty event.
  double? get time => event.time;

  /// The epicentre, null without one.
  ({double lat, double lon})? get epicentre => switch ((event.lat, event.lon)) {
    (final lat?, final lon?) when lat.isFinite && lon.isFinite => (
      lat: lat,
      lon: lon,
    ),
    _ => null,
  };

  double? get _value => switch (event.magnitude?.value) {
    final value? when value.isFinite => value,
    _ => null,
  };

  /// `ML 4.6`, `Mw ≥6.6` for a lower bound, or a dash.
  String get magnitude => magnitudeLabel(
    _value,
    event.magnitude?.type,
    lowerBound: magnitudeLowerBound,
  );

  /// Whether the method saturates here, so that the true value may be larger.
  bool get magnitudeLowerBound =>
      _value != null && (event.magnitude?.lowerBound ?? false);

  /// Why the magnitude may be inaccurate, in the engine's words. Empty when it
  /// has nothing to say, and for a magnitude that is not shown.
  List<MessageView> get magnitudeWarnings =>
      _value == null ? const [] : event.magnitude?.warnings ?? const [];

  /// `Mw ≥6.58`, and for a lower bound a line saying that the method saturates.
  /// Null without a magnitude.
  String? magnitudeTitle(AppLocalizations l10n) {
    final value = _value;
    if (value == null) return null;
    final bound = magnitudeLowerBound ? lowerBoundMark : '';
    final title = '${event.magnitude!.type} $bound${fixed(value, 2)}';
    return magnitudeLowerBound ? '$title\n${l10n.eventMagLowerBound}' : title;
  }

  /// `14 km`; a held one `33 km（固定）` and the like; or a dash.
  String depth(AppLocalizations l10n) => depthText(
    l10n,
    event.depthKm,
    depthFixed: event.depthFixed,
    source: event.depthSource,
    digits: 0,
  );

  /// The HYPO71 letter, or a dash.
  String get quality => switch (event.quality) {
    final quality? when quality.isNotEmpty => quality,
    _ => dash,
  };

  @override
  bool operator ==(Object other) =>
      other is EventListRow && other.event == event && other.current == current;

  @override
  int get hashCode => Object.hash(event, current);
}

/// Every event of the workspace, in the engine's number order.
List<EventListRow> eventListRows(EventView view) => [
  for (final item in [
    ...view.events,
  ]..sort((a, b) => a.number.compareTo(b.number)))
    EventListRow(item, current: item.id == view.currentId),
];

/// Only the events with an origin that passed the quality checks: what a
/// summary of several detections may show.
List<EventListRow> locatedEventRows(EventView view) => [
  for (final row in eventListRows(view))
    if (row.event.located && !row.event.unreliable) row,
];

/// Seconds before and after the event that [eventFocusWindow] shows.
const double _focusLeadS = 25;
const double _focusTailS = 125;

/// 150 s of waves around an event's [time], moved to stay inside [bounds], the
/// range of the loaded data. Null without a time.
({double t0, double t1})? eventFocusWindow(
  double? time, [
  ({double t0, double t1})? bounds,
]) {
  if (time == null || !time.isFinite) return null;
  const span = _focusLeadS + _focusTailS;
  var t0 = time - _focusLeadS;
  var t1 = time + _focusTailS;
  if (bounds != null &&
      bounds.t0.isFinite &&
      bounds.t1.isFinite &&
      bounds.t1 > bounds.t0) {
    if (bounds.t1 - bounds.t0 <= span) return bounds;
    if (t0 < bounds.t0) {
      t0 = bounds.t0;
      t1 = t0 + span < bounds.t1 ? t0 + span : bounds.t1;
    }
    if (t1 > bounds.t1) {
      t1 = bounds.t1;
      t0 = t1 - span > bounds.t0 ? t1 - span : bounds.t0;
    }
  }
  return t1 > t0 ? (t0: t0, t1: t1) : null;
}

/// The picks of [view] that belong to no event, earliest first; one without a
/// time goes last. `stationCode` and `componentLetter` split their channel.
List<PickItem> unassociatedPicks(EventView view) {
  double at(PickItem pick) => pick.time.isFinite ? pick.time : double.infinity;
  final picks = [
    for (final pick in view.otherPicks)
      if (pick.eventId == null) pick,
  ];
  // List.sort is not stable, and picks of one time keep the engine's order.
  final order = [for (var i = 0; i < picks.length; i += 1) i]
    ..sort((a, b) {
      final byTime = at(picks[a]).compareTo(at(picks[b]));
      return byTime != 0 ? byTime : a - b;
    });
  return [for (final index in order) picks[index]];
}

/// The numbers `#n` of the events whose edits removing [ids] would lose; every
/// event when null.
List<int> dirtyNumbers(EventView? view, [Set<String>? ids]) {
  if (view == null) return const [];
  return [
    for (final item in view.events)
      if ((ids == null || ids.contains(item.id)) &&
          (item.dirty || (item.id == view.currentId && view.dirty)))
        item.number,
  ]..sort();
}
