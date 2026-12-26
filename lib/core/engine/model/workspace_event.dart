/// One event of the workspace, for the event list and the map.
library;

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quakeneko_pocket/core/engine/model/magnitude.dart';
import 'package:quakeneko_pocket/core/engine/model/wire.dart';

part 'workspace_event.freezed.dart';

/// What decided an origin's depth.
enum DepthSource implements WireEnum {
  /// Solved from the arrival times. Also what an event without an origin has.
  free('free'),

  /// Measured from teleseismic pP / sP.
  depthPhases('depth_phases'),

  /// Held at the median depth of past earthquakes there.
  seismicityPrior('seismicity_prior'),

  /// Held at 33 km, where past seismicity gives none.
  conventional('conventional'),

  /// Held by the user.
  user('user');

  const DepthSource(this.wire);

  @override
  final String wire;
}

/// An entry of `EventView.events`.
@wireModel
abstract class WorkspaceEvent with _$WorkspaceEvent {
  /// [number] is the display number `#n`: origin-time order, else
  /// first-pick-time order. [time] is the origin time, else the first pick
  /// time, null when empty. [edited]: changed by the user, saved, or opened
  /// from a file, the catalogue or the monitor. [reference] is the catalogue
  /// id when it came from there.
  const factory WorkspaceEvent({
    required String id,
    required int number,
    double? time,
    double? lat,
    double? lon,
    double? depthKm,
    @Default(false) bool depthFixed,
    @Default(DepthSource.free) DepthSource depthSource,
    HeadlineMagnitude? magnitude,
    String? quality,
    @Default(0) int nPicks,
    @Default(0) int nStations,
    @Default(false) bool located,
    @Default(false) bool unreliable,
    @Default(false) bool originStale,
    @Default(false) bool dirty,
    @Default(false) bool edited,
    String? reference,
    String? autoId,
    String? path,
  }) = _WorkspaceEvent;

  /// Reads one entry.
  factory WorkspaceEvent.fromJson(Object? json) {
    final wire = Wire(json);
    return WorkspaceEvent(
      id: wire.text('id'),
      number: wire.integer('number'),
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
      magnitude: HeadlineMagnitude.of(wire, 'magnitude'),
      quality: wire.textOrNull('quality'),
      nPicks: wire.integer('n_picks'),
      nStations: wire.integer('n_stations'),
      located: wire.flag('located'),
      unreliable: wire.flag('unreliable'),
      originStale: wire.flag('origin_stale'),
      dirty: wire.flag('dirty'),
      edited: wire.flag('edited'),
      reference: wire.textOrNull('reference'),
      autoId: wire.textOrNull('auto_id'),
      path: wire.textOrNull('path'),
    );
  }
}
