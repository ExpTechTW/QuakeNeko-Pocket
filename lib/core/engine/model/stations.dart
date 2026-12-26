/// Stations, their channels, and the quality findings on them.
library;

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quakeneko_pocket/core/engine/model/nslc.dart';
import 'package:quakeneko_pocket/core/engine/model/wire.dart';

part 'stations.freezed.dart';

/// One channel epoch of a station.
@wireModel
abstract class StationChannel with _$StationChannel {
  /// [rate] is samples per second. [azimuth] and [dip] are degrees. [start]
  /// and [end] are the epoch, [end] null while it is current. [sensitivity] is
  /// counts per input unit at [sensitivityFreq] Hz. [units] is `Displacement`,
  /// `Velocity`, `Acceleration`, or the metadata's own text for anything else.
  /// [hasPaz]: poles and zeros came with it.
  const factory StationChannel({
    required String loc,
    required String cha,
    double? rate,
    double? azimuth,
    double? dip,
    double? depthM,
    double? start,
    double? end,
    double? sensitivity,
    double? sensitivityFreq,
    @Default('') String units,
    @Default(false) bool hasPaz,
  }) = _StationChannel;

  /// Reads one channel.
  factory StationChannel.fromJson(Object? json) {
    final wire = Wire(json);
    return StationChannel(
      loc: wire.text('loc'),
      cha: wire.text('cha'),
      rate: wire.numberOrNull('rate'),
      azimuth: wire.numberOrNull('azimuth'),
      dip: wire.numberOrNull('dip'),
      depthM: wire.numberOrNull('depth_m'),
      start: wire.numberOrNull('start'),
      end: wire.numberOrNull('end'),
      sensitivity: wire.numberOrNull('sensitivity'),
      sensitivityFreq: wire.numberOrNull('sensitivity_freq'),
      // An enum with one variant that carries text: `"Velocity"`, or
      // `{"Other": "PA"}`.
      units: Wire(wire['units']).textOrNull('Other') ?? wire.text('units'),
      hasPaz: wire['paz'] != null,
    );
  }
}

/// One station.
@wireModel
abstract class Station with _$Station {
  /// [lat] and [lon] are null when the sender did not say; `0, 0` would put it
  /// off Africa on the map.
  const factory Station({
    required String net,
    required String sta,
    required String name,
    double? lat,
    double? lon,
    double? elevM,
    @Default(<StationChannel>[]) List<StationChannel> channels,
  }) = _Station;

  const Station._();

  /// Reads one station.
  factory Station.fromJson(Object? json) {
    final wire = Wire(json);
    final id = Wire(wire['id']);
    return Station(
      net: id.text('net'),
      sta: id.text('sta'),
      name: wire.text('name'),
      lat: wire.numberOrNull('lat'),
      lon: wire.numberOrNull('lon'),
      elevM: wire.numberOrNull('elev_m'),
      channels: wire.objects('channels', StationChannel.fromJson),
    );
  }

  /// `NET.STA`.
  String get code => netStaKey(net, sta);

  /// Every channel as an NSLC, in the station's order, duplicates kept.
  Iterable<Nslc> get nslcs => channels.map(
    (channel) => Nslc(net: net, sta: sta, loc: channel.loc, cha: channel.cha),
  );

  /// The key of every channel, in the station's order, duplicates kept.
  Iterable<String> get nslcKeys => nslcs.map((nslc) => nslc.key);
}

/// One station a connected SeedLink server advertises.
@wireModel
abstract class AvailableServerStation with _$AvailableServerStation {
  /// [channels] are whole NSLC keys, `NET.STA.LOC.CHA`.
  const factory AvailableServerStation({
    required String net,
    required String sta,
    required String name,
    required double? lat,
    required double? lon,
    required List<String> channels,
    required bool subscribed,
  }) = _AvailableServerStation;

  const AvailableServerStation._();

  /// Reads one station.
  factory AvailableServerStation.fromJson(Object? json) {
    final wire = Wire(json);
    return AvailableServerStation(
      net: wire.text('net'),
      sta: wire.text('sta'),
      name: wire.text('name'),
      lat: wire.numberOrNull('lat'),
      lon: wire.numberOrNull('lon'),
      channels: wire.texts('channels'),
      subscribed: wire.flag('subscribed'),
    );
  }

  /// `NET.STA`.
  String get code => netStaKey(net, sta);
}

/// One station of the bundled global catalogue.
@wireModel
abstract class GlobalStationEntry with _$GlobalStationEntry {
  /// [endYear] is null while the station is [active].
  const factory GlobalStationEntry({
    required String net,
    required String sta,
    required double lat,
    required double lon,
    required double elevM,
    required String name,
    required bool active,
    required int? endYear,
  }) = _GlobalStationEntry;

  const GlobalStationEntry._();

  /// Reads one entry.
  factory GlobalStationEntry.fromJson(Object? json) {
    final wire = Wire(json);
    return GlobalStationEntry(
      net: wire.text('net'),
      sta: wire.text('sta'),
      lat: wire.number('lat'),
      lon: wire.number('lon'),
      elevM: wire.number('elev_m'),
      name: wire.text('name'),
      active: wire.flag('active'),
      endYear: wire.integerOrNull('end_year'),
    );
  }

  /// `NET.STA`.
  String get code => netStaKey(net, sta);
}

/// What one archive lists in a region.
@wireModel
abstract class HistorySourceCatalog with _$HistorySourceCatalog {
  /// [id] is the archive's id; [error] the engine's text when it failed.
  const factory HistorySourceCatalog({
    required String id,
    required List<Station> stations,
    required String? error,
  }) = _HistorySourceCatalog;

  /// Reads one answer.
  factory HistorySourceCatalog.fromJson(Object? json) {
    final wire = Wire(json);
    return HistorySourceCatalog(
      id: wire.text('id'),
      stations: wire.objects('stations', Station.fromJson),
      error: wire.textOrNull('error'),
    );
  }
}

/// A channel's quality finding. Each has its label `qc.reason_<reason>`.
enum QcReason implements WireEnum {
  /// Flat or empty.
  deadChannel('dead_channel'),

  /// Saturated.
  clipped('clipped'),

  /// The baseline drifts.
  baselineDrift('baseline_drift'),

  /// The instrument is healthy and records a distant earthquake's long-period
  /// waves. The one reason that is not a fault.
  teleseismic('teleseismic'),

  /// A reason this build has no label for. It still excludes the channel.
  unknown('');

  const QcReason(this.wire);

  @override
  final String wire;

  /// Null when there is no reason.
  static QcReason? parse(String? raw) =>
      raw == null || raw.isEmpty ? null : wireEnum(values, raw, unknown);

  /// Whether the reason excludes the channel.
  bool get isFault => this != teleseismic;
}

/// Whether a reason code is a fault that excludes the channel: every reason
/// but `teleseismic`; no reason is none.
bool isQcFault(String? reason) => QcReason.parse(reason)?.isFault ?? false;
