import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/display/channel_status.dart';
import 'package:quakeneko_pocket/core/engine/model/channel_details.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';
import 'package:quakeneko_pocket/features/channel/domain/channel_report.dart';

import '../channel_reports.dart';

ChannelDetailsReport _report(Map<String, Object?> json) =>
    ChannelDetailsReport.fromJson(json);

void main() {
  test('the verdict: the channel first, then its station', () {
    QcVerdict of(String status, [String? station]) => QcVerdict.of(
      _report(channelReport(qcStatus: status, stationQcIssue: station)),
    );
    expect(of('pass'), QcVerdict.pass);
    expect(of('no_data'), QcVerdict.noData);
    expect(of('clipped'), QcVerdict.fault);
    expect(of('clipped', 'dead_channel'), QcVerdict.fault);
    expect(of('a_new_reason'), QcVerdict.fault);
    expect(of('teleseismic'), QcVerdict.teleseismic);
    expect(of('teleseismic', 'dead_channel'), QcVerdict.teleseismic);
    expect(of('pass', 'dead_channel'), QcVerdict.stationExcluded);
    expect(of('no_data', 'dead_channel'), QcVerdict.stationExcluded);
    // Waves from far away exclude no station.
    expect(of('pass', 'teleseismic'), QcVerdict.pass);
  });

  group('the numbers out of bounds', () {
    Set<QcFigure> of(
      Map<String, Object?> qc, {
      String nslc = 'TW.NACB..BHZ',
      String status = 'pass',
    }) => badFigures(
      _report(channelReport(nslc: nslc, qc: qc, qcStatus: status)),
    );

    test('a healthy channel has none, and no numbers have none', () {
      expect(of(const {}), isEmpty);
      expect(badFigures(_report(channelReport(qc: null))), isEmpty);
    });

    test('a flat channel, unless it is short, low-gain or not in counts', () {
      const flat = {'peak_to_peak': 20.0, 'rms': 4.0, 'local_ac_2s': 5.0};
      const both = {QcFigure.peakToPeak, QcFigure.localAc};
      expect(of(flat), both);
      expect(of({...flat, 'duration_s': 29.9}), {QcFigure.localAc});
      expect(of({...flat, 'all_integer': false}), isEmpty);
      for (final cha in ['HNZ', 'HLZ', 'HGZ']) {
        expect(of(flat, nslc: 'TW.NACB..$cha'), isEmpty);
      }
      expect(of({...flat, 'peak_to_peak': 251.0}), isEmpty);
      expect(of({...flat, 'rms': 15.1}), {QcFigure.peakToPeak});
      expect(of({...flat, 'local_ac_2s': null}), {QcFigure.peakToPeak});
    });

    test('a stuck and a clipped one', () {
      expect(of(const {'same_consecutive_pct': 97.9}), isEmpty);
      expect(of(const {'same_consecutive_pct': 98.0}), {QcFigure.sameSamples});
      expect(of(const {'clipped_pct': 25.0}), isEmpty);
      expect(of(const {'clipped_pct': 25.1}), {QcFigure.clipped});
    });

    test('a drift only when the check called it a fault', () {
      const drift = {
        'drift_iqr_ratio': 2.3,
        'drift_p95_ratio': 5.6,
        'drift_10s_ratio': 5.1,
      };
      expect(of(drift), isEmpty);
      expect(of(drift, status: 'teleseismic'), isEmpty);
      expect(of(drift, status: 'baseline_drift'), {
        QcFigure.driftIqr,
        QcFigure.driftP95,
        QcFigure.drift10s,
      });
    });
  });

  group('the status', () {
    const live = {'TW.NACB..BHZ', 'TW.NACB..BHN', 'TW.NACB..BHE'};
    ChannelStatus of(
      Map<String, Object?> json, {
      Set<String>? liveChannels = live,
      bool liveWindow = true,
      Station? station,
    }) => reportStatus(
      _report(json),
      station: station,
      liveChannels: liveChannels,
      liveWindow: liveWindow,
    );

    test('takes the components from the report without metadata', () {
      expect(of(channelReport()).primary, ChannelHealth.ready);
      expect(of(channelReport(over: {'sibling_channels': <String>[]})).issues, [
        ChannelHealth.missingChannels,
      ]);
    });

    test('a component that is not live is missing, except in review', () {
      const alone = {'TW.NACB..BHZ'};
      final file = channelReport(source: {'mode': 'file', 'latency_s': null});
      expect(of(file, liveChannels: alone, liveWindow: false).issues, isEmpty);
      expect(of(file, liveChannels: alone).issues, [
        ChannelHealth.missingChannels,
      ]);
      // A live source is live in the desk's window too.
      expect(
        of(channelReport(), liveChannels: alone, liveWindow: false).issues,
        [ChannelHealth.missingChannels],
      );
    });

    test('names every problem of the report, the worst first', () {
      final status = of(
        channelReport(
          qcStatus: 'pass',
          stationQcIssue: 'dead_channel',
          buffer: {'gaps': 2},
          response: pastResponse,
          over: {'lat': null, 'sample_rate': 10.0},
        ),
      );
      expect(status.issues, [
        ChannelHealth.anomaly,
        ChannelHealth.noLocation,
        ChannelHealth.incompleteData,
        ChannelHealth.missingResponse,
        ChannelHealth.lowSampleRate,
      ]);
      expect(status.qcReason, 'dead_channel');
      expect(status.responseOutOfRange, isTrue);
      expect(status.lowSampleRateHz, 10);
      expect(of(channelReport(buffer: {'samples': 0})).issues, [
        ChannelHealth.noData,
      ]);
    });
  });

  test('measurements', () {
    expect(measureText(null), '—');
    expect(measureText(double.nan), '—');
    expect(measureText(0), '0');
    expect(measureText(-0.0), '0');
    expect(measureText(12.34567), '12.346');
    expect(measureText(1234), '1,234');
    expect(measureText(-99999.5), '-99,999.5');
    expect(measureText(1e5), '1.0000e+5');
    expect(measureText(-0.00123456), '-1.2346e-3');
    expect(measureText(0.01), '0.01');
    expect(countText(0), '0');
    expect(countText(999), '999');
    expect(countText(1234567), '1,234,567');
  });

  test('lengths of time', () {
    expect(lengthText(0), '0 s');
    expect(lengthText(double.nan), '0 s');
    expect(lengthText(42.51), '42.5 s');
    expect(lengthText(125), '2m 5s');
    expect(lengthText(179.7), '3m 0s');
    expect(lengthText(3599.9), '1h 0m');
    expect(lengthText(12000), '3h 20m');
  });

  test('rates', () {
    expect(hertzText(null), '—');
    expect(hertzText(100), '100 Hz');
    expect(hertzText(0.02), '0.02 Hz');
    expect(channelCode('TW.NACB.00.BHZ'), '00.BHZ');
    expect(channelCode('TW.NACB..BHZ'), '.BHZ');
  });
}
