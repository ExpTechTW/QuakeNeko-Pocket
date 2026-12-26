/// Whether a channel is ready for picking, and what is missing when it is not.
///
/// One evaluator for the wave rows, the channel details and the monitor wall's
/// station health, live and in review, so that they cannot disagree.
library;

import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:quakeneko_pocket/core/display/status_level.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/core/engine/model/nslc.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';
import 'package:quakeneko_pocket/core/engine/session/session_state.dart';

export 'package:quakeneko_pocket/core/display/status_level.dart';

/// The state of a channel, the most serious first.
enum ChannelHealth {
  /// A quality fault that excludes the channel.
  anomaly('anomaly', StatusLevel.danger),

  /// A healthy instrument that records a distant earthquake.
  teleseismic('teleseismic', StatusLevel.warn),

  /// The station has no coordinates.
  noLocation('no_location', StatusLevel.warn),

  /// No samples in the window.
  noData('no_data', StatusLevel.none),

  /// Gaps inside the record.
  incompleteData('incomplete_data', StatusLevel.warn),

  /// The instrument lacks one of its three components.
  missingChannels('missing_channels', StatusLevel.warn),

  /// No instrument response.
  missingResponse('missing_response', StatusLevel.warn),

  /// Too few samples per second for the picking model.
  lowSampleRate('low_sample_rate', StatusLevel.warn),

  /// The metadata lists a vertical alone: nothing is missing.
  verticalOnly('vertical_only', StatusLevel.none),

  /// Nothing to say.
  ready('ready', StatusLevel.ok);

  const ChannelHealth(this.wire, this.level);

  /// The end of its message keys, `wave.status_<wire>` among them.
  final String wire;

  /// How well the channel is.
  final StatusLevel level;
}

/// Below this many samples per second the picking model cannot use a channel.
const double minAiPickRateHz = 20;

/// Whole seconds since a live row's newest sample when its data has stopped
/// (older than [liveChannelGraceS]), else null.
///
/// [latencyS] is the frame row's distance from the end of the buffer to now.
int? stoppedForS(double? latencyS) =>
    latencyS == null || !latencyS.isFinite || latencyS <= liveChannelGraceS
    ? null
    : latencyS.round();

bool _hasResponse(StationChannel channel) =>
    channel.hasPaz ||
    switch (channel.sensitivity) {
      final value? => value.isFinite && value != 0,
      null => false,
    };

String _code(String raw) => raw.trim().toUpperCase();

({String net, String sta, String loc, String cha}) _parts(String nslc) {
  final parts = nslc.split('.');
  String at(int i) => i < parts.length ? parts[i] : '';
  return (
    net: _code(at(0)),
    sta: _code(at(1)),
    loc: normLoc(at(2)),
    cha: _code(at(3)),
  );
}

/// Whether [station]'s metadata has a response for [nslc]: its own channel,
/// else one of the same instrument, else any.
bool stationHasResponse(Station? station, String nslc) {
  if (station == null || station.channels.isEmpty) return false;
  final (net: _, sta: _, :loc, :cha) = _parts(nslc);
  if (cha.isNotEmpty) {
    final sameLoc = station.channels.where((c) => normLoc(c.loc) == loc);
    final exact = sameLoc.where((c) => _code(c.cha) == cha);
    if (exact.isNotEmpty) return exact.any(_hasResponse);
    final band = cha.substring(0, math.min(2, cha.length));
    final sameBand = sameLoc.where((c) => _code(c.cha).startsWith(band));
    if (sameBand.isNotEmpty) return sameBand.any(_hasResponse);
  }
  return station.channels.any(_hasResponse);
}

/// Whether the channel codes [chas] of one instrument make a complete triplet
/// (`Z` + `N E`, or `Z` + `1 2`) that [isLive] holds for.
bool _completeTriplet(Set<String> chas, bool Function(String cha) isLive) {
  String? find(String component) {
    for (final cha in chas) {
      if (cha.endsWith(component)) return cha;
    }
    return null;
  }

  final z = find('Z');
  if (z == null || !isLive(z)) return false;
  for (final (a, b) in const [('N', 'E'), ('1', '2')]) {
    final first = find(a);
    final second = find(b);
    if (first != null && second != null && isLive(first) && isLive(second)) {
      return true;
    }
  }
  return false;
}

/// Whether [station] has an instrument with three components that automatic
/// location can use, as the engine's monitor decides it.
///
/// [liveChannels] holds `Nslc.liveKey`s; null before the first statistics, and
/// then metadata alone decides.
bool stationCanAutoLocate(Station? station, Set<String>? liveChannels) {
  if (station == null) return false;
  final groups = <(String, String), Set<String>>{};
  for (final channel in station.channels) {
    final cha = _code(channel.cha);
    if (cha.length != 3) continue;
    final key = (normLoc(channel.loc), cha.substring(0, 2));
    groups.putIfAbsent(key, () => {}).add(cha);
  }
  final code = '${_code(station.net)}.${_code(station.sta)}';
  return groups.entries.any(
    (group) => _completeTriplet(
      group.value,
      (cha) =>
          liveChannels == null ||
          liveChannels.contains('$code.${group.key.$1}.$cha'),
    ),
  );
}

/// Whether the instrument of [nslc] has a complete triplet, every component of
/// it live when [liveChannels] is given.
///
/// Without metadata for the station, [siblingChannels] (`LOC.CHA`) says which
/// channels there are.
bool channelHasComplete3c(
  Station? station,
  String nslc,
  Set<String>? liveChannels, {
  List<String> siblingChannels = const [],
}) {
  final (:net, :sta, :loc, :cha) = _parts(nslc);
  if (cha.length != 3) return stationCanAutoLocate(station, liveChannels);
  final band = cha.substring(0, 2);
  final known = station != null && station.channels.isNotEmpty
      ? [for (final c in station.channels) (loc: c.loc, cha: c.cha)]
      : [
          for (final raw in siblingChannels)
            switch (raw.split('.')) {
              [final loc, final cha, ...] => (loc: loc, cha: cha),
              _ => (loc: raw, cha: raw),
            },
        ];
  final chas = <String>{
    for (final item in known)
      if (_code(item.cha) case final code
          when code.length == 3 &&
              code.startsWith(band) &&
              normLoc(item.loc) == loc)
        code,
  };
  return _completeTriplet(
    chas,
    (cha) =>
        liveChannels == null || liveChannels.contains('$net.$sta.$loc.$cha'),
  );
}

/// Whether [station]'s metadata lists the instrument of [nslc] as a vertical
/// alone. Without metadata for the instrument nothing is known: false.
bool metadataListsVerticalOnly(Station? station, String nslc) {
  final (net: _, sta: _, :loc, :cha) = _parts(nslc);
  if (cha.length != 3 || station == null) return false;
  final components = [
    for (final channel in station.channels)
      if (_code(channel.cha) case final code
          when code.length == 3 &&
              code.startsWith(cha.substring(0, 2)) &&
              normLoc(channel.loc) == loc)
        code[2],
  ];
  return components.contains('Z') && !components.any('NE12'.contains);
}

/// Whether a drawn row has no data, or gaps in what it has.
///
/// A gap is data missing between two held spans, or a fetch that failed or
/// still runs. What lies before the first held sample or after the last is
/// outside the record: a triggered record starts and ends at its own time.
({bool noData, bool hasGaps}) rowCoverageFlags({
  required List<QnfrCoverage> coverage,
  required int count,
  required double rate,
  required bool readFailed,
}) {
  final held = [
    for (final span in coverage)
      if (span.state == CoverageState.held) span,
  ]..sort((a, b) => a.t0.compareTo(b.t0));
  final hasRate = rate.isFinite && rate > 0;
  final noData =
      readFailed ||
      (coverage.isNotEmpty
          ? held.isEmpty && count == 0
          : count == 0 && !hasRate);
  if (noData) return (noData: true, hasGaps: false);

  var first = double.nan;
  var last = double.nan;
  var split = false;
  final sampleS = hasRate ? 1.5 / rate : 0.05;
  for (final (index, span) in held.indexed) {
    if (index == 0) {
      first = span.t0;
      last = span.t1;
      continue;
    }
    if (span.t0 - held[index - 1].t1 > sampleS) split = true;
    last = math.max(last, span.t1);
  }
  final hasGaps =
      split ||
      coverage.any(
        (span) => switch (span.state) {
          CoverageState.failed || CoverageState.loading => true,
          CoverageState.empty || CoverageState.unknown =>
            span.t1 - span.t0 > 5 && span.t0 >= first && span.t1 <= last,
          CoverageState.held || CoverageState.awaiting => false,
        },
      );
  return (noData: false, hasGaps: hasGaps);
}

/// What a channel's response lookup said, when somebody asked.
enum ResponseMatch {
  /// Found in the user's response list.
  matchedDb,

  /// Found in the station metadata.
  matchedMetadata,

  /// There is one, for another time.
  outOfRange,

  /// There is none.
  missing,
}

/// What [evaluateChannelStatus] found.
@immutable
class ChannelStatus {
  /// A finding.
  const ChannelStatus({
    required this.issues,
    this.qcReason,
    this.hasGaps = false,
    this.responseOutOfRange = false,
    this.lowSampleRateHz,
  });

  /// Every issue, the most serious first; empty when the channel is ready.
  final List<ChannelHealth> issues;

  /// The quality reason code, if any.
  final String? qcReason;

  /// Whether the record has gaps.
  final bool hasGaps;

  /// Whether the response there is is for another time.
  final bool responseOutOfRange;

  /// The sample rate, when it is too low for the picking model.
  final double? lowSampleRateHz;

  /// The one to show.
  ChannelHealth get primary =>
      issues.isEmpty ? ChannelHealth.ready : issues.first;

  @override
  bool operator ==(Object other) =>
      other is ChannelStatus &&
      listEquals(other.issues, issues) &&
      other.qcReason == qcReason &&
      other.hasGaps == hasGaps &&
      other.responseOutOfRange == responseOutOfRange &&
      other.lowSampleRateHz == lowSampleRateHz;

  @override
  int get hashCode => Object.hash(
    Object.hashAll(issues),
    qcReason,
    hasGaps,
    responseOutOfRange,
    lowSampleRateHz,
  );

  @override
  String toString() => 'ChannelStatus($issues)';
}

/// Judges one channel, the same way live and in review.
///
/// [liveChannels] holds `Nslc.liveKey`s; pass null in review, where nothing is
/// live. [hasLocation] and [response] replace what [station] says when the
/// caller knows better.
ChannelStatus evaluateChannelStatus({
  required Station? station,
  required String nslc,
  required Set<String>? liveChannels,
  required String? qcReason,
  required double rate,
  required bool noData,
  required bool hasGaps,
  bool? hasLocation,
  ResponseMatch? response,
  List<String> siblingChannels = const [],
}) {
  final reason = qcReason == null || qcReason.isEmpty ? null : qcReason;
  final gaps = !noData && hasGaps;
  final complete = channelHasComplete3c(
    station,
    nslc,
    liveChannels,
    siblingChannels: siblingChannels,
  );
  // An instrument listed as a vertical alone misses nothing: it is said last,
  // neutrally, after any real issue.
  final verticalOnly = !complete && metadataListsVerticalOnly(station, nslc);
  final located =
      hasLocation ??
      ((station?.lat?.isFinite ?? false) && (station?.lon?.isFinite ?? false));
  final responds = switch (response) {
    null => stationHasResponse(station, nslc),
    ResponseMatch.matchedDb || ResponseMatch.matchedMetadata => true,
    ResponseMatch.outOfRange || ResponseMatch.missing => false,
  };
  final lowRate =
      !noData && rate.isFinite && rate > 0 && rate < minAiPickRateHz;
  return ChannelStatus(
    issues: [
      if (reason != null)
        isQcFault(reason) ? ChannelHealth.anomaly : ChannelHealth.teleseismic,
      if (!located) ChannelHealth.noLocation,
      if (noData) ChannelHealth.noData,
      if (gaps) ChannelHealth.incompleteData,
      if (!complete && !verticalOnly) ChannelHealth.missingChannels,
      if (!responds) ChannelHealth.missingResponse,
      if (lowRate) ChannelHealth.lowSampleRate,
      if (verticalOnly) ChannelHealth.verticalOnly,
    ],
    qcReason: reason,
    hasGaps: gaps,
    responseOutOfRange: response == ResponseMatch.outOfRange,
    lowSampleRateHz: lowRate ? rate : null,
  );
}
