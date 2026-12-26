/// What a channel's report means: its status, what the quality check found and
/// which numbers it found it in.
library;

import 'package:quakeneko_pocket/core/display/channel_status.dart';
import 'package:quakeneko_pocket/core/engine/model/channel_details.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';

/// How the quality check judged a channel.
enum QcVerdict {
  /// A fault that excludes the channel.
  fault(StatusLevel.danger),

  /// A distant earthquake on a healthy instrument: a warning, not a fault.
  teleseismic(StatusLevel.warn),

  /// The channel passed, and its station is excluded all the same.
  stationExcluded(StatusLevel.warn),

  /// It passed.
  pass(StatusLevel.ok),

  /// There was nothing to check.
  noData(StatusLevel.none);

  const QcVerdict(this.level);

  /// How well that is.
  final StatusLevel level;

  /// The verdict of [report].
  static QcVerdict of(ChannelDetailsReport report) => switch (report.qcStatus) {
    'pass' ||
    'no_data' when isQcFault(report.stationQcIssue) => stationExcluded,
    'pass' => pass,
    'no_data' => noData,
    final reason => isQcFault(reason) ? fault : teleseismic,
  };
}

/// A measurement of the quality check that can be out of bounds.
enum QcFigure {
  /// Peak to peak: the channel is flat.
  peakToPeak,

  /// Equal neighbours: the channel is stuck.
  sameSamples,

  /// Samples at the limit of the digitizer.
  clipped,

  /// The background is only the noise of the digitizer.
  localAc,

  /// Drift within 2 s windows, interquartile.
  driftIqr,

  /// Drift within 2 s windows, 95 %.
  driftP95,

  /// Drift within 10 s windows, 95 %.
  drift10s,
}

/// The measurements of [report] that are out of the engine's bounds.
///
/// A drift is only out of bounds when the check called the channel a fault:
/// the waves of a distant earthquake look the same in these numbers.
Set<QcFigure> badFigures(ChannelDetailsReport report) {
  final qc = report.qc;
  if (qc == null) return const {};
  final fault = QcVerdict.of(report) == QcVerdict.fault;
  final peakToPeak = qc.peakToPeak ?? 0;
  // A strong-motion or low-gain sensor is quiet in counts by design.
  final countsTell = qc.allInteger && !_isLowGain(report.nslc);
  return {
    if (countsTell && qc.durationS >= 30 && peakToPeak <= 20)
      QcFigure.peakToPeak,
    if (qc.sameConsecutivePct >= 98) QcFigure.sameSamples,
    if (qc.clippedPct > 25) QcFigure.clipped,
    if (qc.localAc2s case final ac?
        when countsTell && ac <= 12 && (qc.rms ?? 0) <= 15 && peakToPeak <= 250)
      QcFigure.localAc,
    if (fault && (qc.driftIqrRatio ?? 0) > 2.2) QcFigure.driftIqr,
    if (fault && (qc.driftP95Ratio ?? 0) > 5.5) QcFigure.driftP95,
    if (fault && (qc.drift10sRatio ?? 0) > 5) QcFigure.drift10s,
  };
}

bool _isLowGain(String nslc) {
  final parts = nslc.split('.');
  final cha = parts.length > 3 ? parts[3].trim().toUpperCase() : '';
  return cha.length > 1 && 'NLG'.contains(cha[1]);
}

/// Whether a response applies to the channel.
bool responseMatched(ResponseMatchStatus status) => switch (status) {
  ResponseMatchStatus.matchedDb || ResponseMatchStatus.matchedMetadata => true,
  ResponseMatchStatus.outOfRange || ResponseMatchStatus.missing => false,
};

/// The status of the channel of [report], as the wave rows judge it.
///
/// [liveChannels] are the window's, and count for a channel that is live or
/// with [liveWindow]; in review nothing is live and they say nothing.
ChannelStatus reportStatus(
  ChannelDetailsReport report, {
  required Station? station,
  required Set<String>? liveChannels,
  required bool liveWindow,
}) => evaluateChannelStatus(
  station: station,
  nslc: report.nslc,
  liveChannels: liveWindow || report.source.mode == ChannelSourceMode.live
      ? liveChannels
      : null,
  qcReason: switch (report.qcStatus) {
    'pass' || 'no_data' => report.stationQcIssue,
    final reason => reason,
  },
  rate: report.sampleRate ?? 0,
  noData: report.buffer.samples == 0,
  hasGaps: report.buffer.gaps > 0,
  hasLocation: report.lat != null && report.lon != null,
  response: switch (report.response.status) {
    ResponseMatchStatus.matchedDb => ResponseMatch.matchedDb,
    ResponseMatchStatus.matchedMetadata => ResponseMatch.matchedMetadata,
    ResponseMatchStatus.outOfRange => ResponseMatch.outOfRange,
    ResponseMatchStatus.missing => ResponseMatch.missing,
  },
  siblingChannels: [
    for (final sibling in report.siblingChannels) channelCode(sibling),
  ],
);

/// `LOC.CHA` of a dotted NSLC.
String channelCode(String nslc) => nslc.split('.').skip(2).join('.');

const String _none = '\u2014';

/// A measurement: at most three decimals with grouped thousands, or an
/// exponent for one that is very large or very small.
String measureText(double? value) {
  if (value == null || !value.isFinite) return _none;
  final size = value.abs();
  if (size == 0) return '0';
  if (size >= 1e5 || size < 1e-2) return value.toStringAsExponential(4);
  final fixed = size.toStringAsFixed(3).replaceFirst(RegExp(r'\.?0+$'), '');
  final [whole, ...decimals] = fixed.split('.');
  return '${value < 0 ? '-' : ''}${countText(int.parse(whole))}'
      '${decimals.isEmpty ? '' : '.${decimals.single}'}';
}

/// A count with grouped thousands.
String countText(int count) => '$count'.replaceAllMapped(
  RegExp(r'(\d)(?=(\d{3})+$)'),
  (digit) => '${digit[1]},',
);

/// A length of time: `42.5 s`, `12m 5s`, `3h 20m`.
String lengthText(double seconds) {
  if (!seconds.isFinite || seconds <= 0) return '0 s';
  if (seconds < 120) return '${seconds.toStringAsFixed(1)} s';
  final whole = seconds.round();
  final minutes = whole ~/ 60;
  return minutes < 60
      ? '${minutes}m ${whole % 60}s'
      : '${minutes ~/ 60}h ${minutes % 60}m';
}

/// A sample rate or a frequency, without the zeros a double carries.
String hertzText(double? hertz) {
  if (hertz == null || !hertz.isFinite) return _none;
  final whole = hertz.roundToDouble();
  return '${whole == hertz ? whole.toInt() : hertz} Hz';
}
