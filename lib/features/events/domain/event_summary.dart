/// The live window's event column as data: its groups, their counts and
/// failures, and the summary of the event it has open.
library;

import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/display/event_panel.dart';
import 'package:quakeneko_pocket/core/display/monitor_format.dart';
import 'package:quakeneko_pocket/core/engine/model/catalog.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/message.dart';
import 'package:quakeneko_pocket/core/engine/model/monitor.dart';
import 'package:quakeneko_pocket/core/engine/model/workspace_event.dart';

/// The lists of the event column.
enum EventGroup {
  /// The monitor's events.
  auto,

  /// The catalogue's.
  catalog,

  /// The event folder's.
  saved,
}

/// How many rows [group] lists; a list that has not arrived counts none.
int groupCount(
  EventGroup group, {
  required List<AutoEventItem> autoEvents,
  required CatalogView? catalog,
  required SavedEventsView? saved,
}) => switch (group) {
  EventGroup.auto => autoEvents.length,
  EventGroup.catalog => catalog?.items.length ?? 0,
  EventGroup.saved => saved?.items.length ?? 0,
};

/// Why a group failed: the engine's [message], else its raw [text]. Both null
/// for a failure the engine gave no words for.
typedef GroupError = ({MessageView? message, String? text});

/// The groups that failed: the catalogue whose fetch did, and the monitor's in
/// its error state. The saved list has no failure of its own.
///
/// A text the monitor left behind after it recovered is not a failure.
Map<EventGroup, GroupError> groupErrors({
  required CatalogView? catalog,
  required MonitorView? monitor,
}) {
  final text = monitor?.error?.trim() ?? '';
  return {
    if (monitor?.state == MonitorState.error)
      EventGroup.auto: (message: null, text: text.isEmpty ? null : text),
    if (catalog?.message case final message?)
      EventGroup.catalog: (message: message, text: null),
  };
}

/// Whether the live window has an event open: one from a group, or one with an
/// origin or picks.
bool hasOpenedEvent(EventView? view) =>
    view != null &&
    (view.origin != null ||
        view.picks.isNotEmpty ||
        view.autoId != null ||
        view.reference != null ||
        view.path != null);

/// Whether leaving the event means anything: it came from a group.
bool hasNamedEvent(EventView view) =>
    view.autoId != null || view.reference != null || view.path != null;

/// What the summary card shows of the open event.
final class EventSummary {
  const EventSummary._({
    required this.source,
    required this.row,
    required this.magnitude,
    required this.magnitudeLowerBound,
    required this.magnitudeWarnings,
    required this.time,
    required this.place,
    required this.depthKm,
    required this.depthFixed,
    required this.depthSource,
    required this.quality,
    required this.picks,
    required this.stations,
  });

  /// The summary of [view].
  ///
  /// An automatic event reads the monitor's own row among [items], so that the
  /// card says what its row says. Any other event, and an automatic one whose
  /// row is no longer listed, reads the view: its origin, else its catalogue
  /// reference.
  factory EventSummary.of(EventView view, List<AutoEventItem> items) {
    final source = _sourceOf(view);
    if (source == EventGroup.auto) {
      for (final item in items) {
        if (item.id == view.autoId) return EventSummary._row(item);
      }
    }
    return EventSummary._view(view, source);
  }

  factory EventSummary._row(AutoEventItem item) {
    final origin = item.origin;
    return EventSummary._(
      source: EventGroup.auto,
      row: item,
      magnitude: magnitudeBadge(item.magnitude),
      magnitudeLowerBound: item.magnitude?.lowerBound ?? false,
      magnitudeWarnings: item.magnitude?.warnings ?? const [],
      time: _finite(origin.time),
      place: placeText(item),
      depthKm: _finite(origin.depthKm),
      depthFixed: origin.depthKm.isFinite && origin.depthFixed,
      depthSource: origin.depthSource,
      quality: _worded(origin.quality),
      picks: item.picks,
      stations: item.stations,
    );
  }

  factory EventSummary._view(EventView view, EventGroup? source) {
    final origin = view.origin;
    final reference = view.reference;
    final preferred = preferredMagnitude(view.magnitudes);
    final originDepth = _finite(origin?.depthKm);
    final counted = origin != null || view.picks.isNotEmpty;
    return EventSummary._(
      source: source,
      row: null,
      magnitude: preferred != null
          ? magnitudeLabel(
              preferred.value,
              preferred.magType,
              lowerBound: preferred.lowerBound,
            )
          : magnitudeLabel(reference?.magnitude, reference?.magType),
      magnitudeLowerBound: preferred?.lowerBound ?? false,
      // Only the engine's own magnitude carries a warning.
      magnitudeWarnings: preferred?.warnings ?? const [],
      time: _finite(origin?.time) ?? _finite(reference?.time),
      place:
          _worded(reference?.place) ??
          (_finite(origin?.lat) != null && _finite(origin?.lon) != null
              ? latLonText(origin?.lat, origin?.lon)
              : latLonText(reference?.lat, reference?.lon)),
      depthKm: originDepth ?? _finite(reference?.depthKm),
      // Only a located depth can be held; a catalogue one is as it was given.
      depthFixed: originDepth != null && (origin?.depthFixed ?? false),
      depthSource: originDepth == null
          ? DepthSource.free
          : origin?.depthSource ?? DepthSource.free,
      quality: _worded(origin?.quality),
      picks: counted ? view.picks.length : null,
      stations: counted ? stationCount(view.picks) : null,
    );
  }

  /// Where the event came from, a saved file before the event it was made from;
  /// null for one that names none.
  final EventGroup? source;

  /// The monitor's row the summary was read from.
  final AutoEventItem? row;

  /// `ML 3.4` (`Mw ≥6.6` for a lower bound), or a dash.
  final String magnitude;

  /// Whether the method saturates here.
  final bool magnitudeLowerBound;

  /// Why the magnitude may be inaccurate, in the engine's words.
  final List<MessageView> magnitudeWarnings;

  /// The origin time.
  final double? time;

  /// The place, else the epicentre, else a dash.
  final String place;

  /// The depth.
  final double? depthKm;

  /// Whether the locator held it.
  final bool depthFixed;

  /// What decided it.
  final DepthSource depthSource;

  /// The quality letter.
  final String? quality;

  /// The picks; null before there is anything to count.
  final int? picks;

  /// Their stations.
  final int? stations;

  static EventGroup? _sourceOf(EventView view) {
    if (_worded(view.path) != null) return EventGroup.saved;
    if (_worded(view.autoId) != null) return EventGroup.auto;
    return view.reference == null ? null : EventGroup.catalog;
  }
}

double? _finite(double? value) =>
    value != null && value.isFinite ? value : null;

String? _worded(String? text) {
  final trimmed = text?.trim() ?? '';
  return trimmed.isEmpty ? null : trimmed;
}

/// The automatic events a saved event was reviewed from.
///
/// The saved list is sent again after every save in either window, so the mark
/// on the monitor's rows follows a review by itself.
Set<String> reviewedAutoIds(SavedEventsView? saved) => {
  for (final item in saved?.items ?? const <SavedEvent>[])
    if (item.source case SavedSource(kind: 'auto', :final id)
        when id.trim().isNotEmpty)
      id,
};

/// The epicentre of a saved event, null without one.
({double lat, double lon})? savedEpicentre(SavedEvent item) =>
    switch ((item.lat, item.lon)) {
      (final lat?, final lon?) when lat.isFinite && lon.isFinite => (
        lat: lat,
        lon: lon,
      ),
      _ => null,
    };

/// Whether [item] is the file the workspace has open. The view names it
/// relative to the event folder.
bool isOpenFile(SavedEvent item, EventView? view) => switch (view?.path) {
  final path? when path.isNotEmpty => item.path.endsWith(path),
  _ => false,
};
