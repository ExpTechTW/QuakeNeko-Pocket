/// The review desk's event view: the current event, the other picks and
/// events of the workspace, and what the engine can do next.
library;

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quakeneko_pocket/core/engine/model/magnitude.dart';
import 'package:quakeneko_pocket/core/engine/model/message.dart';
import 'package:quakeneko_pocket/core/engine/model/moment_tensor.dart';
import 'package:quakeneko_pocket/core/engine/model/nslc.dart';
import 'package:quakeneko_pocket/core/engine/model/pick.dart';
import 'package:quakeneko_pocket/core/engine/model/progress.dart';
import 'package:quakeneko_pocket/core/engine/model/wire.dart';
import 'package:quakeneko_pocket/core/engine/model/workspace_event.dart';

part 'event.freezed.dart';

/// What the teleseismic depth-phase step found for an origin whose depth the
/// arrival times could not resolve.
sealed class DepthPhasesSummary {
  const DepthPhasesSummary();

  /// A `reason` means it was not measured.
  factory DepthPhasesSummary.fromJson(Object? json) {
    final wire = Wire(json);
    final reason = wire.object('reason', MessageView.fromJson);
    if (reason != null) return DepthPhasesUndetermined(reason);
    return DepthPhasesMeasured(
      nStations: wire.integer('n_stations'),
      depthKm: wire.number('depth_km'),
      uncertaintyKm: wire.number('uncertainty_km'),
    );
  }
}

/// A depth measured from pP / sP.
@wireModel
abstract class DepthPhasesMeasured extends DepthPhasesSummary
    with _$DepthPhasesMeasured {
  /// [nStations] were stacked. [uncertaintyKm] is the stack's uncertainty and
  /// a 10 km systematic term combined, as `erzKm`.
  const factory DepthPhasesMeasured({
    required int nStations,
    required double depthKm,
    required double uncertaintyKm,
  }) = _DepthPhasesMeasured;

  const DepthPhasesMeasured._() : super();
}

/// Not measured, and why.
@wireModel
abstract class DepthPhasesUndetermined extends DepthPhasesSummary
    with _$DepthPhasesUndetermined {
  /// [reason] is the step's own message.
  const factory DepthPhasesUndetermined(MessageView reason) =
      _DepthPhasesUndetermined;

  const DepthPhasesUndetermined._() : super();
}

/// What auto-pick, data loading and magnitudes work on.
@wireModel
abstract class EventScope with _$EventScope {
  /// [channels] are full NSLC strings, including the components the engine
  /// added.
  const factory EventScope({
    required double t0,
    required double t1,
    required List<String> channels,
  }) = _EventScope;

  /// Reads one scope.
  factory EventScope.fromJson(Object? json) {
    final wire = Wire(json);
    return EventScope(
      t0: wire.number('t0'),
      t1: wire.number('t1'),
      channels: wire.texts('channels'),
    );
  }
}

/// The catalogue earthquake an event was loaded from, for comparison.
@wireModel
abstract class EventReference with _$EventReference {
  /// The catalogue's own numbers, never the engine's.
  const factory EventReference({
    required String catalogId,
    required double time,
    required double lat,
    required double lon,
    required double? depthKm,
    required double? magnitude,
    required String? magType,
    required String place,
  }) = _EventReference;

  /// Reads one reference.
  factory EventReference.fromJson(Object? json) {
    final wire = Wire(json);
    return EventReference(
      catalogId: wire.text('catalog_id'),
      time: wire.number('time'),
      lat: wire.number('lat', double.nan),
      lon: wire.number('lon', double.nan),
      depthKm: wire.numberOrNull('depth_km'),
      magnitude: wire.numberOrNull('magnitude'),
      magType: wire.textOrNull('mag_type'),
      place: wire.text('place'),
    );
  }
}

/// One arrival of the location.
@wireModel
abstract class ArrivalView with _$ArrivalView {
  /// [radiusKm] is the arrival location circle's radius.
  const factory ArrivalView({
    required String nslc,
    required String? phase,
    required double? distanceKm,
    required double? azimuth,
    required double? residual,
    required double? weight,
    required bool used,
    double? radiusKm,
  }) = _ArrivalView;

  /// Reads one arrival.
  factory ArrivalView.fromJson(Object? json) {
    final wire = Wire(json);
    return ArrivalView(
      nslc: wire.text('nslc'),
      phase: wire.textOrNull('phase'),
      distanceKm: wire.numberOrNull('distance_km'),
      azimuth: wire.numberOrNull('azimuth'),
      residual: wire.numberOrNull('residual'),
      weight: wire.numberOrNull('weight'),
      used: wire.flag('used'),
      radiusKm: wire.numberOrNull('radius_km'),
    );
  }
}

/// The current event's location. A number that was not determined is null.
@wireModel
abstract class OriginView with _$OriginView {
  /// [depthFixed]: the locator held the depth, so it was not measured and
  /// [erzKm] means nothing; [depthSource] says where it came from. [quality]
  /// is the HYPO71 letter, from [qualityFit] and [qualityGeometry].
  /// [depthPhases] is null when that step did not run.
  const factory OriginView({
    required double? time,
    required double? lat,
    required double? lon,
    required double? depthKm,
    required bool depthFixed,
    required DepthSource depthSource,
    required double? rms,
    required double? erhKm,
    required double? erzKm,
    required double? gapDeg,
    required double? dminKm,
    required String quality,
    required String qualityFit,
    required String qualityGeometry,
    required int nStations,
    required int nP,
    required int nS,
    required String velocityModel,
    required bool unreliable,
    required List<ArrivalView> arrivals,
    DepthPhasesSummary? depthPhases,
  }) = _OriginView;

  const OriginView._();

  /// Reads one origin.
  factory OriginView.fromJson(Object? json) {
    final wire = Wire(json);
    return OriginView(
      time: wire.numberOrNull('time'),
      lat: wire.numberOrNull('lat'),
      lon: wire.numberOrNull('lon'),
      depthKm: wire.numberOrNull('depth_km'),
      depthFixed: wire.flag('depth_fixed'),
      depthSource: wire.choice(
        'depth_source',
        DepthSource.values,
        DepthSource.free,
      ),
      rms: wire.numberOrNull('rms'),
      erhKm: wire.numberOrNull('erh_km'),
      erzKm: wire.numberOrNull('erz_km'),
      gapDeg: wire.numberOrNull('gap_deg'),
      dminKm: wire.numberOrNull('dmin_km'),
      quality: wire.text('quality'),
      qualityFit: wire.text('quality_fit'),
      qualityGeometry: wire.text('quality_geometry'),
      nStations: wire.integer('n_stations'),
      nP: wire.integer('n_p'),
      nS: wire.integer('n_s'),
      velocityModel: wire.text('velocity_model'),
      unreliable: wire.flag('unreliable'),
      arrivals: wire.objects('arrivals', ArrivalView.fromJson),
      depthPhases: wire.object('depth_phases', DepthPhasesSummary.fromJson),
    );
  }

  /// Whether there is an epicentre to draw.
  bool get located => lat != null && lon != null;
}

/// Why each action of the event panel cannot run now; null when it can.
@wireModel
abstract class PrerequisitesView with _$PrerequisitesView {
  /// One reason per action.
  const factory PrerequisitesView({
    MessageView? locate,
    MessageView? autopick,
    MessageView? magnitudes,
  }) = _PrerequisitesView;

  /// Reads the three reasons.
  factory PrerequisitesView.fromJson(Object? json) {
    final wire = Wire(json);
    return PrerequisitesView(
      locate: wire.object('locate', MessageView.fromJson),
      autopick: wire.object('autopick', MessageView.fromJson),
      magnitudes: wire.object('magnitudes', MessageView.fromJson),
    );
  }
}

/// Adding global stations (`add_global_stations`) in the view.
@wireModel
abstract class GlobalStationsView with _$GlobalStationsView {
  /// [block] says why it cannot run now, null when it can. [suggested]: the
  /// origin was located in a global table, so the locate section offers it.
  const factory GlobalStationsView({
    MessageView? block,
    @Default(false) bool suggested,
  }) = _GlobalStationsView;

  /// Reads the two fields.
  factory GlobalStationsView.fromJson(Object? json) {
    final wire = Wire(json);
    return GlobalStationsView(
      block: wire.object('block', MessageView.fromJson),
      suggested: wire.flag('suggested'),
    );
  }
}

/// The 3-D travel-time tables being built in the background.
@wireModel
abstract class TablesView with _$TablesView {
  /// Counts of station tables.
  const factory TablesView({
    @Default(0) int requested,
    @Default(0) int ready,
    @Default(0) int pending,
    @Default(0) int building,
    @Default(0) int failed,
  }) = _TablesView;

  /// Reads the counts.
  factory TablesView.fromJson(Object? json) {
    final wire = Wire(json);
    return TablesView(
      requested: wire.integer('requested'),
      ready: wire.integer('ready'),
      pending: wire.integer('pending'),
      building: wire.integer('building'),
      failed: wire.integer('failed'),
    );
  }
}

/// The engine's event view.
@wireModel
abstract class EventView with _$EventView {
  /// [revision] changes on every edit, job result, open or new event. [dirty]:
  /// edits since the last save or open. [autoId] is the automatic event this
  /// one was opened from, kept through edits and saves. [originStale]: picks
  /// changed after the last location. [magnitudesStale]: picks or origin
  /// changed after the magnitudes. [picks] are the current event's,
  /// [otherPicks] every other one. [events] is in `number` order, [currentId]
  /// always one of them. [pending] names the job that locks edits; [progress]
  /// is set only with it. [measuring] is the magnitude run, which locks
  /// nothing. [rejected] and [associated] are the last auto-pick's counts,
  /// null before any.
  const factory EventView({
    @Default(0) int revision,
    @Default(false) bool dirty,
    String? path,
    String? autoId,
    EventScope? scope,
    EventReference? reference,
    @Default(false) bool originStale,
    @Default(false) bool magnitudesStale,
    @Default(<PickItem>[]) List<PickItem> picks,
    @Default(<PickItem>[]) List<PickItem> otherPicks,
    required List<WorkspaceEvent> events,
    required String currentId,
    @Default(0) int unassociated,
    OriginView? origin,
    @Default(<MagnitudeView>[]) List<MagnitudeView> magnitudes,
    @Default(<MagnitudeDiagnosticView>[])
    List<MagnitudeDiagnosticView> magnitudeDiagnostics,
    CmtView? cmt,
    CmtView? wphase,
    @Default(PrerequisitesView()) PrerequisitesView prerequisites,
    @Default(GlobalStationsView()) GlobalStationsView globalStations,
    String? pending,
    ProgressView? progress,
    ProgressView? measuring,
    MessageView? message,
    int? rejected,
    int? associated,
    @Default(TablesView()) TablesView tables,
    @Default(false) bool fallback1d,
  }) = _EventView;

  const EventView._();

  /// Reads one view, and fills in the workspace fields when the sender left
  /// them out: no other picks, one event summarised from the view, ids made
  /// from channel, phase and time.
  factory EventView.fromJson(Object? json) {
    final wire = Wire(json);
    final events = wire.objects('events', WorkspaceEvent.fromJson);
    final currentId =
        wire.textOrNull('current_id') ??
        (events.isEmpty ? 'current' : events.first.id);
    final otherPicks = wire.objects('other_picks', PickItem.fromJson);
    final view = EventView(
      revision: wire.integer('revision'),
      dirty: wire.flag('dirty'),
      path: wire.textOrNull('path'),
      autoId: wire.textOrNull('auto_id'),
      scope: wire.object('scope', EventScope.fromJson),
      reference: wire.object('reference', EventReference.fromJson),
      originStale: wire.flag('origin_stale'),
      magnitudesStale: wire.flag('magnitudes_stale'),
      picks: wire.objects(
        'picks',
        (item) => PickItem.fromJson(item, defaultEventId: currentId),
      ),
      otherPicks: otherPicks,
      events: events,
      currentId: currentId,
      unassociated:
          wire.integerOrNull('unassociated') ??
          otherPicks.where((pick) => pick.eventId == null).length,
      origin: wire.object('origin', OriginView.fromJson),
      magnitudes: wire.objects('magnitudes', MagnitudeView.fromJson),
      magnitudeDiagnostics: wire.objects(
        'magnitude_diagnostics',
        MagnitudeDiagnosticView.fromJson,
      ),
      cmt: wire.object('cmt', CmtView.fromJson),
      wphase: wire.object('wphase', CmtView.fromJson),
      prerequisites:
          wire.object('prerequisites', PrerequisitesView.fromJson) ??
          const PrerequisitesView(),
      globalStations:
          wire.object('global_stations', GlobalStationsView.fromJson) ??
          const GlobalStationsView(),
      pending: wire.textOrNull('pending'),
      progress: wire.object('progress', ProgressView.fromJson),
      measuring: wire.object('measuring', ProgressView.fromJson),
      message: wire.object('message', MessageView.fromJson),
      rejected: wire.integerOrNull('rejected'),
      associated: wire.integerOrNull('associated'),
      tables: wire.object('tables', TablesView.fromJson) ?? const TablesView(),
      fallback1d: wire.flag('fallback_1d'),
    );
    return events.isNotEmpty
        ? view
        : view.copyWith(events: [view.currentEventItem()]);
  }

  /// A new, empty event as the engine reports it.
  static const EventView empty = EventView(
    events: [WorkspaceEvent(id: 'e1', number: 1)],
    currentId: 'e1',
    prerequisites: PrerequisitesView(
      locate: MessageView(key: 'event.need_picks'),
      magnitudes: MessageView(key: 'event.locate_first'),
    ),
    globalStations: GlobalStationsView(
      block: MessageView(key: 'event.locate_first'),
    ),
  );

  /// The entry of [events] the desk works on, null when the engine's list does
  /// not have it.
  WorkspaceEvent? get currentEvent {
    for (final item in events) {
      if (item.id == currentId) return item;
    }
    return null;
  }

  /// The origin time, else the first pick time, else null.
  double? get time {
    final origin = this.origin?.time;
    if (origin != null) return origin;
    double? first;
    for (final pick in picks) {
      if (first == null || pick.time < first) first = pick.time;
    }
    return first;
  }

  /// The [events] entry of the current event, summarised from the view's own
  /// fields the way the engine does. [number] keeps the existing entry's.
  WorkspaceEvent currentEventItem({int? number}) {
    final known = currentEvent;
    final origin = this.origin;
    final located = origin != null && origin.located;
    final chosen = preferredMagnitude(magnitudes);
    return WorkspaceEvent(
      id: currentId,
      number: number ?? known?.number ?? 1,
      time: time,
      lat: located ? origin.lat : null,
      lon: located ? origin.lon : null,
      depthKm: located ? origin.depthKm : null,
      depthFixed: located && origin.depthFixed,
      depthSource: located ? origin.depthSource : DepthSource.free,
      magnitude: switch (chosen) {
        MagnitudeView(:final value?) => HeadlineMagnitude(
          value: value,
          type: chosen.magType,
          lowerBound: chosen.lowerBound,
          warnings: chosen.warnings,
        ),
        _ => null,
      },
      quality: located && origin.quality.isNotEmpty ? origin.quality : null,
      nPicks: picks.length,
      nStations: {for (final pick in picks) stationKey(pick.nslc)}.length,
      located: located,
      originStale: originStale,
      dirty: dirty,
      edited:
          (known?.edited ?? false) ||
          dirty ||
          path != null ||
          reference != null ||
          autoId != null,
      reference: reference?.catalogId,
      autoId: autoId,
      path: path,
    );
  }

  /// The view with its [events] entry for the current event brought up to date
  /// (added when missing). Other entries are kept as they are.
  EventView withCurrentEvent() {
    final index = events.indexWhere((item) => item.id == currentId);
    if (index < 0) {
      var top = 0;
      for (final item in events) {
        if (item.number > top) top = item.number;
      }
      return copyWith(
        events: [
          ...events,
          currentEventItem(number: top + 1),
        ],
      );
    }
    return copyWith(
      events: [
        for (var i = 0; i < events.length; i++)
          i == index ? currentEventItem(number: events[i].number) : events[i],
      ],
    );
  }
}
