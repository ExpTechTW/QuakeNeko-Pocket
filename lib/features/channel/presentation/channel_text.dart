/// The words of a channel's report, and the report as plain text.
library;

import 'package:quakeneko_pocket/core/display/channel_status.dart';
import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/engine/model/channel_details.dart';
import 'package:quakeneko_pocket/features/channel/domain/channel_report.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/l10n/gen/desktop_text.dart';

/// The name of [health].
String healthName(AppLocalizations l10n, ChannelHealth health) =>
    _named(l10n, 'wave.status_', health.wire);

/// What [health] means for the analysis.
String healthMeaning(AppLocalizations l10n, ChannelHealth health) =>
    _named(l10n, 'wave.status_desc_', health.wire);

/// The name of a quality reason code; the code itself for one this build does
/// not know.
String qcReasonName(AppLocalizations l10n, String reason) =>
    _named(l10n, 'qc.reason_', reason);

/// Where the samples came from.
String sourceModeName(AppLocalizations l10n, ChannelSourceMode mode) =>
    mode == ChannelSourceMode.unknown
    ? dash
    : _named(l10n, 'cd.mode_', mode.wire);

/// How the response was found.
String responseStatusName(AppLocalizations l10n, ResponseMatchStatus status) =>
    _named(l10n, 'cd.resp_', status.wire);

String _named(AppLocalizations l10n, String family, String value) =>
    desktopText(l10n, '$family$value') ?? value;

/// What [health] rests on in this report, where that says more than its
/// meaning.
String healthDetail(
  AppLocalizations l10n,
  ChannelHealth health,
  ChannelStatus status,
  ChannelDetailsReport report,
) => switch (health) {
  ChannelHealth.anomaly || ChannelHealth.teleseismic
      when status.qcReason != null =>
    '${qcReasonName(l10n, status.qcReason!)} \u2014 '
        '${healthMeaning(l10n, health)}',
  ChannelHealth.incompleteData when report.buffer.gaps > 0 =>
    l10n.cdStatusDetailGaps(n: report.buffer.gaps),
  ChannelHealth.missingResponse when status.responseOutOfRange =>
    l10n.cdStatusDetailRespOutOfRange,
  ChannelHealth.lowSampleRate when status.lowSampleRateHz != null =>
    // The sentence has the unit itself.
    l10n.cdStatusDetailLowRate(
      hz: hertzText(status.lowSampleRateHz).replaceFirst(' Hz', ''),
    ),
  _ => healthMeaning(l10n, health),
};

/// `start ~ end`; an epoch without an end is still open.
String epochText(
  AppLocalizations l10n,
  double? start,
  double? end,
  int offsetSeconds,
) =>
    '${localStamp(start, offsetSeconds)} ~ '
    '${end == null ? l10n.cdRespOpenEnd : localStamp(end, offsetSeconds)}';

/// How many samples, segments and gaps are held.
String samplesText(AppLocalizations l10n, ChannelBufferInfo buffer) =>
    l10n.cdSamplesGapsFmt(
      samples: countText(buffer.samples),
      segments: buffer.segments,
      gaps: buffer.gaps,
    );

/// Whether [report] has a name for the station beside its code.
String? stationName(ChannelDetailsReport report) =>
    report.stationName.isEmpty || report.stationName == report.sta
    ? null
    : report.stationName;

/// [report] as text to paste into a message.
String reportText(
  AppLocalizations l10n,
  ChannelDetailsReport report,
  ChannelStatus status,
  int offsetSeconds,
) {
  final ChannelDetailsReport(
    :source,
    :buffer,
    :response,
    :event,
    :qc,
    :lat,
    :lon,
    :elevM,
  ) = report;
  String stamp(double? epoch) => localStamp(epoch, offsetSeconds);
  final issues = [for (final health in status.issues) healthName(l10n, health)];
  return [
    '=== ${report.nslc} ===',
    '${l10n.cdSecStatus}: ${healthName(l10n, status.primary)}'
        '${issues.length > 1 ? ' [${issues.join(', ')}]' : ''}',
    '${l10n.cdStation}: ${report.net}.${report.sta}'
        '${report.stationName.isEmpty ? '' : ' (${report.stationName})'}',
    '${l10n.cdCoords}: ${positionText(lat, lon, 4) ?? dash} | '
        '${l10n.cdElev}: ${elevM == null ? dash : '${fixed(elevM, 1)} m'}',
    '${l10n.cdSampleRate}: ${hertzText(report.sampleRate)} | '
        '${l10n.cdOrientation}: '
        '${orientationText(report.azimuth, report.dip)}',
    '${l10n.cdSource}: [${source.mode.wire}] ${source.name}'
        '${source.endpoint.isEmpty ? '' : ' (${source.endpoint})'}',
    '${l10n.cdBufferSpan}: ${stamp(buffer.start)} ~ ${stamp(buffer.end)} '
        '(${lengthText(buffer.durationS)}, ${samplesText(l10n, buffer)})',
    '${l10n.cdQcStatus}: ${report.qcStatus}'
        '${report.stationQcIssue == null ? '' : ' (station: ${report.stationQcIssue})'}',
    if (qc != null)
      'QC: range=${measureText(qc.peakToPeak)} rms=${measureText(qc.rms)} '
          'mean=${measureText(qc.mean)} '
          'same=${fixed(qc.sameConsecutivePct, 1)}% '
          'clip=${fixed(qc.clippedPct, 1)}% '
          'localAC=${measureText(qc.localAc2s)} '
          'driftIQR=${fixed(qc.driftIqrRatio, 2)}x '
          'drift95=${fixed(qc.driftP95Ratio, 2)}x '
          'drift10s=${fixed(qc.drift10sRatio, 2)}x',
    '${l10n.cdResponse}: ${response.status.wire}'
        '${response.temporary ? ' [${l10n.responsesTemporaryResponse}]' : ''}'
        '${response.format.isEmpty ? '' : ' (${formatAndFile(response.format, response.sourceFile)})'}'
        ' sens=${measureText(response.sensitivity)} ${response.inputUnits}'
        ' stages=${response.stageCount} PAZ='
        '${response.hasPaz ? '${response.zerosCount}Z/${response.polesCount}P' : 'none'}',
    if (event.hasOrigin)
      '${l10n.cdEvent}: dist=${fixed(event.distKm, 1)} km '
          'az=${fixed(event.azimuthDeg, 1)}° locate=${event.usedInLocate} '
          'mags=[${event.usedInMagnitudes.join(', ')}]',
  ].join('\n');
}

/// `23.4567°, 121.4567°`, or null without both.
String? positionText(double? lat, double? lon, int digits) =>
    lat == null || lon == null
    ? null
    : '${fixed(lat, digits)}°, ${fixed(lon, digits)}°';

/// Which way the sensor points.
String orientationText(double? azimuth, double? dip) =>
    'Az ${fixed(azimuth, 1)}° / Dip ${fixed(dip, 1)}°';

/// A response's format, and the file it came from when there is one.
String formatAndFile(String format, String file) =>
    file.isEmpty ? format : '$format · $file';
