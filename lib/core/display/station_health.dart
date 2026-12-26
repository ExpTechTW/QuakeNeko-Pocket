/// How well a live station works, folded to the three status levels and
/// neutral: the tree's mark, its summary, and the ring on the map.
library;

import 'package:flutter/foundation.dart';
import 'package:quakeneko_pocket/core/display/channel_status.dart';
import 'package:quakeneko_pocket/core/display/channels.dart';
import 'package:quakeneko_pocket/core/engine/model/nslc.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';

export 'package:quakeneko_pocket/core/display/channel_status.dart'
    show ChannelHealth, StatusLevel;

/// The level a station takes from its best instrument's [state]: the state's
/// own, but an instrument that lists a vertical alone is a healthy station.
/// Neutral means no data here.
StatusLevel healthLevel(ChannelHealth state) =>
    state == ChannelHealth.verticalOnly ? StatusLevel.ok : state.level;

/// What the live window knows about its stations beside their metadata.
@immutable
class HealthContext {
  /// [liveChannels] are the [Nslc.liveKey]s with data in the monitor's grace
  /// window, null before the first `stats` notice. [stationQc] has the quality
  /// reason by `NET.STA` and [channelQc] by channel key.
  const HealthContext({
    this.liveChannels,
    this.stationQc = const {},
    this.channelQc = const {},
  });

  /// The channels with data.
  final Set<String>? liveChannels;

  /// The quality reason of a station.
  final Map<String, String> stationQc;

  /// The quality reason of a channel.
  final Map<String, String> channelQc;
}

/// How well one station works.
@immutable
class StationHealth {
  /// The best instrument's [status] and all its [issues].
  const StationHealth({required this.status, this.issues = const []});

  /// No channel, or none with data.
  static const StationHealth noData = StationHealth(
    status: ChannelHealth.noData,
    issues: [ChannelHealth.noData],
  );

  /// The best instrument's state.
  final ChannelHealth status;

  /// Its issues, the most serious first; empty when it is ready.
  final List<ChannelHealth> issues;

  /// The level.
  StatusLevel get level => healthLevel(status);

  @override
  bool operator ==(Object other) =>
      other is StationHealth &&
      other.status == status &&
      listEquals(other.issues, issues);

  @override
  int get hashCode => Object.hash(status, Object.hashAll(issues));

  @override
  String toString() => 'StationHealth($status, $issues)';
}

/// Judges [station]: each instrument as the wave row of its vertical would be,
/// from what the station list knows, and the station by its best instrument.
/// Without a frame, gaps and the sample rate are not judged, and an instrument
/// has no data when none of its channels is live.
StationHealth stationHealth(Station station, HealthContext context) {
  final live = context.liveChannels;
  StationHealth? best;
  for (final instrument in instrumentsOf(station)) {
    final keys = instrument.nslcs;
    bool isLive(String key) =>
        live!.contains(Nslc.tryParse(key)?.liveKey ?? key);
    final reasons = [
      for (final key in keys) ?context.channelQc[key],
      ?context.stationQc[station.code],
    ].where((reason) => reason.isNotEmpty);
    // A fault on any channel, or on the station, outranks a distant
    // earthquake's waves.
    final reason = reasons.where(isQcFault).firstOrNull ?? reasons.firstOrNull;
    final result = evaluateChannelStatus(
      station: station,
      nslc: instrument.vertical ?? keys.first,
      liveChannels: live,
      qcReason: reason,
      rate: double.nan,
      noData: live != null && !keys.any(isLive),
      hasGaps: false,
    );
    if (best == null || result.primary.index > best.status.index) {
      best = StationHealth(status: result.primary, issues: result.issues);
    }
  }
  return best ?? StationHealth.noData;
}

/// The health of every station, by `NET.STA`.
Map<String, StationHealth> healthByStation(
  Iterable<Station> stations,
  HealthContext context,
) => {
  for (final station in stations) station.code: stationHealth(station, context),
};

/// How many stations are at each level.
Map<StatusLevel, int> healthCounts(Map<String, StationHealth> health) {
  final counts = {for (final level in StatusLevel.values) level: 0};
  for (final item in health.values) {
    counts[item.level] = counts[item.level]! + 1;
  }
  return counts;
}

/// The filter after a tap on the count of [level]: that level, or none when it
/// is the filter already.
StatusLevel? toggleHealthFilter(StatusLevel? current, StatusLevel level) =>
    current == level ? null : level;

/// The stations at [filter], or all of them without one.
List<Station> filterByHealth(
  List<Station> stations,
  Map<String, StationHealth> health,
  StatusLevel? filter,
) => filter == null
    ? stations
    : [
        for (final station in stations)
          if (health[station.code]?.level == filter) station,
      ];
