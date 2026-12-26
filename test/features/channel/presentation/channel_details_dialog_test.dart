import 'dart:async';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/display/channel_status.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/engine_notice.dart';
import 'package:quakeneko_pocket/core/engine/model/channel_details.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/channel/domain/channel_report.dart';
import 'package:quakeneko_pocket/features/channel/presentation/channel_details_dialog.dart';
import 'package:quakeneko_pocket/features/channel/presentation/channel_text.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

import '../../../support/window_harness.dart';
import '../channel_reports.dart';

const _nacb = 'TW.NACB..BHZ';

FakeWindow _window(Object? answer, {WindowMode mode = WindowMode.live}) =>
    FakeWindow(mode: mode)..engine.answers['inspect_channel'] = answer;

Future<AppLocalizations> _pump(
  WidgetTester tester,
  FakeWindow window, {
  Size size = const Size(844, 390),
  AppLanguage language = AppLanguage.en,
  Brightness brightness = Brightness.dark,
  VoidCallback? onClose,
  double? t0,
  double? t1,
}) async {
  final l10n = await pumpInWindow(
    tester,
    window,
    ChannelDetailsDialog(
      nslc: _nacb,
      t0: t0,
      t1: t1,
      onClose: onClose ?? () {},
    ),
    size: size,
    language: language,
    brightness: brightness,
  );
  await tester.pump();
  return l10n;
}

/// The colour of the value under [label].
Color? _colorOf(WidgetTester tester, String value) =>
    tester.widget<Text>(find.text(value)).style?.color;

void main() {
  testWidgets('asks for the range of its row, and shows every part', (
    tester,
  ) async {
    final window = _window(channelReport());
    var closed = 0;
    final l10n = await _pump(
      tester,
      window,
      t0: 1782939300,
      t1: 1782939600,
      onClose: () => closed++,
    );
    expect(window.engine.lastArgs('inspect_channel'), {
      'nslc': _nacb,
      't0': 1782939300,
      't1': 1782939600,
    });
    expect(find.text('$_nacb  和平'), findsOne);
    expect(find.text('${l10n.cdTitle} · UTC+8'), findsOne);
    for (final section in [
      l10n.cdSecStatus,
      l10n.cdSecIdentity,
      l10n.cdSecSource,
      l10n.cdSecQc,
      l10n.cdSecResponse,
      l10n.cdSecEvent,
    ]) {
      expect(find.text(section), findsOne);
    }
    for (final value in [
      '24.17380°, 121.59470°',
      '130.0 m',
      '100 Hz',
      'Az 0.0° / Dip -90.0°',
      l10n.cdModeLive,
      'SEEDLINK',
      'rtserve.example.org:18000',
      '4.3 s',
      '2026-07-02 04:00:00 ~ 2026-07-02 05:00:00',
      '1h 0m',
      '5m 0s (30,000)',
      '3,579',
      '40 (0.47×)',
      l10n.cdQcPass,
      'StationXML · TW.NACB.xml',
      '1.6770e+9 @ 0.02 Hz',
      '2020-01-01 08:00:00 ~ ${l10n.cdRespOpenEnd}',
      '2 Z / 5 P · A0=6.0077e+7',
      '42.4 km · 193.2°',
      'ML, Mw',
    ]) {
      expect(find.text(value), findsOne, reason: value);
    }
    expect(find.textContaining('04:56:40.125'), findsOne);
    expect(find.text('${l10n.eventMethodAi} · W0 · +0.12s'), findsOne);
    expect(find.text('${l10n.eventMethodManual} · W2 · −0.40s'), findsOne);
    await tester.tap(find.byIcon(Icons.close).first);
    expect(closed, 1);
  });

  testWidgets('loading, a refusal with its reason, and trying again', (
    tester,
  ) async {
    final answer = Completer<Object?>();
    final window = _window((Map<String, Object?> _) => answer.future);
    final l10n = await _pump(tester, window);
    expect(find.text(l10n.cdLoading), findsOne);
    answer.completeError(const EngineCommandException('no such channel'));
    await tester.pump();
    await tester.pump();
    expect(find.text('no such channel'), findsOne);
    expect(find.text(l10n.cdSecStatus), findsNothing);

    window.engine.answers['inspect_channel'] = channelReport();
    await tester.tap(find.text(l10n.cdRefresh));
    await tester.pump();
    await tester.pump();
    expect(find.text('no such channel'), findsNothing);
    expect(find.text(l10n.cdSecStatus), findsOne);

    // Asking again keeps what is there until the answer comes.
    final again = Completer<Object?>();
    window.engine.answers['inspect_channel'] = (Map<String, Object?> _) =>
        again.future;
    await tester.tap(find.byIcon(Icons.refresh));
    await tester.pump();
    expect(find.text('100 Hz'), findsOne);
    final asked = window.engine.calls.length;
    await tester.tap(find.bySemanticsLabel(l10n.cdRefresh));
    expect(window.engine.calls, hasLength(asked));
    again.complete(channelReport(over: {'sample_rate': 50.0}));
    await tester.pump();
    await tester.pump();
    expect(find.text('50 Hz'), findsOne);
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('an answer for the channel before is dropped', (tester) async {
    final answers = <String, Completer<Object?>>{};
    final window = _window(
      (Map<String, Object?> args) =>
          (answers[args['nslc']! as String] = Completer()).future,
    );
    Future<void> show(String nslc) => pumpInWindow(
      tester,
      window,
      ChannelDetailsDialog(nslc: nslc, onClose: () {}),
    );
    await show(_nacb);
    await show('TW.YULB..BHZ');
    answers['TW.YULB..BHZ']!.complete(
      channelReport(nslc: 'TW.YULB..BHZ', name: '玉里'),
    );
    answers[_nacb]!.complete(channelReport());
    await tester.pump();
    await tester.pump();
    expect(find.text('TW.YULB..BHZ  玉里'), findsOne);
    expect(find.textContaining('和平'), findsNothing);
  });

  testWidgets('a channel with everything wrong says so', (tester) async {
    final window = _window(
      channelReport(
        stationQcIssue: 'dead_channel',
        source: {'mode': 'file', 'endpoint': '', 'latency_s': null},
        buffer: {'gaps': 3},
        qc: {'same_consecutive_pct': 99.1},
        response: pastResponse,
        event: {'has_origin': false},
        over: {'lat': null, 'sample_rate': 10.0},
      ),
      mode: WindowMode.desk,
    );
    final l10n = await _pump(tester, window);
    expect(find.text(l10n.waveStatusAnomaly), findsWidgets);
    expect(
      find.text('${l10n.qcReasonDeadChannel} — ${l10n.waveStatusDescAnomaly}'),
      findsOne,
    );
    expect(find.text(l10n.cdStatusDetailGaps(n: 3)), findsOne);
    expect(find.text(l10n.cdStatusDetailRespOutOfRange), findsOne);
    expect(find.text(l10n.cdStatusDetailLowRate(hz: 10)), findsOne);
    expect(find.text(l10n.cdUnknown), findsOne);
    expect(find.text(l10n.cdQcStationExcluded), findsOne);
    expect(
      find.text(l10n.cdStationQcBanner(reason: l10n.qcReasonDeadChannel)),
      findsOne,
    );
    expect(find.text(l10n.cdLatency), findsNothing);
    expect(find.text(l10n.cdEndpoint), findsNothing);
    expect(find.text(l10n.cdRespOutOfRangeHint), findsOne);
    expect(find.text('RESP · RESP.TW.NACB..BHZ'), findsOne);
    expect(find.text(l10n.cdEvNoOrigin), findsOne);
    // A number out of bounds stands out from one that is not.
    expect(_colorOf(tester, '99.1%'), isNot(_colorOf(tester, '0.0%')));
  });

  testWidgets('without samples or a response', (tester) async {
    final window = _window(
      channelReport(
        qcStatus: 'no_data',
        qc: null,
        buffer: {'start': null, 'end': null, 'samples': 0, 'duration_s': 0},
        response: {'status': 'missing'},
      ),
    );
    final l10n = await _pump(tester, window);
    // The status, its line, the span and the verdict.
    expect(find.text(l10n.cdNoData), findsNWidgets(4));
    expect(find.text(l10n.cdQcNoSamples), findsOne);
    // The verdict on the response, and the status it gives the channel.
    expect(find.text(l10n.cdRespMissing), findsNWidgets(2));
    expect(find.text(l10n.cdRespMissingHint), findsOne);
  });

  testWidgets('the status follows what is live', (tester) async {
    final window = _window(channelReport());
    final l10n = await _pump(tester, window);
    expect(find.text(l10n.waveStatusDescMissingChannels), findsNothing);
    window.engine.addNotice(
      const EngineNotice(
        type: 'stats',
        data: {
          'latency': [
            {
              'nslc': {'net': 'TW', 'sta': 'NACB', 'loc': '', 'cha': 'BHZ'},
              'seconds': 2,
            },
          ],
        },
      ),
    );
    await tester.pump();
    await tester.pump();
    // The other two components have stopped.
    expect(find.text(l10n.waveStatusDescMissingChannels), findsOne);
  });

  testWidgets('the legend is folded on a phone and open on a tablet', (
    tester,
  ) async {
    final window = _window(channelReport());
    final l10n = await _pump(tester, window);
    expect(find.text(l10n.waveStatusDescVerticalOnly), findsNothing);
    await tester.tap(find.text(l10n.cdColorLegendTitle));
    await tester.pump();
    for (final health in ChannelHealth.values) {
      expect(find.text(healthMeaning(l10n, health)), findsWidgets);
    }
    await tester.tap(find.text(l10n.cdColorLegendTitle));
    await tester.pump();
    expect(find.text(l10n.waveStatusDescVerticalOnly), findsNothing);
    await tester.pumpWidget(const SizedBox());
    await _pump(tester, window, size: const Size(1194, 834));
    expect(find.text(l10n.waveStatusDescVerticalOnly), findsOne);
  });

  testWidgets('copies the report as text', (tester) async {
    final copied = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          copied.add((call.arguments as Map)['text'] as String);
        }
        return null;
      },
    );
    final l10n = await _pump(tester, _window(channelReport()));
    await tester.tap(find.text(l10n.cdCopyAll));
    await tester.pump();
    expect(find.text(l10n.inspectorCopied), findsOne);
    await tester.pump(const Duration(seconds: 2));
    expect(find.text(l10n.cdCopyAll), findsOne);
    expect(copied.single.split('\n'), [
      '=== TW.NACB..BHZ ===',
      'Channel Status: Ready',
      startsWith('Station: TW.NACB (和平)'),
      'Coordinates (Lat / Lon): 24.1738°, 121.5947° | Elevation: 130.0 m',
      contains('100 Hz'),
      endsWith('[live] IRIS (rtserve.example.org:18000)'),
      contains('2026-07-02 04:00:00 ~ 2026-07-02 05:00:00 (1h 0m, 360,000'),
      endsWith(': pass'),
      startsWith('QC: range=3,579 rms=321.5 mean=12.346 same=2.5% clip=0.0%'),
      endsWith(
        'matched_db (StationXML · TW.NACB.xml) sens=1.6770e+9 M/S stages=4 '
        'PAZ=2Z/5P',
      ),
      endsWith('dist=42.4 km az=193.2° locate=true mags=[ML, Mw]'),
    ]);
  });

  test('every value the engine can send has words', () async {
    for (final language in AppLanguage.values) {
      final l10n = lookupAppLocalizations(language.locale);
      for (final health in ChannelHealth.values) {
        expect(healthName(l10n, health), isNot(health.wire));
        expect(healthMeaning(l10n, health), isNot(health.wire));
      }
      for (final status in ResponseMatchStatus.values) {
        expect(responseStatusName(l10n, status), isNot(status.wire));
      }
      for (final mode in ChannelSourceMode.values) {
        expect(sourceModeName(l10n, mode), isNot(mode.wire));
      }
      for (final code in [
        'dead_channel',
        'clipped',
        'baseline_drift',
        'teleseismic',
      ]) {
        expect(qcReasonName(l10n, code), isNot(code));
      }
      expect(qcReasonName(l10n, 'a_new_reason'), 'a_new_reason');
    }
  });

  for (final (name, size) in testSizes) {
    for (final language in AppLanguage.values) {
      testWidgets('fits $name in ${language.name}', (tester) async {
        final reports = [
          channelReport(name: 'Hualien Heping Seismological Station'),
          channelReport(
            qcStatus: 'baseline_drift',
            stationQcIssue: 'dead_channel',
            buffer: {'gaps': 12},
            qc: {
              'drift_iqr_ratio': 3.0,
              'drift_p95_ratio': 9.0,
              'drift_10s_ratio': 9.0,
              'min': -123456.0,
              'max': 123456.0,
            },
            response: pastResponse,
            over: {'lat': null, 'sample_rate': 10.0},
          ),
          channelReport(response: {'temporary': true}),
        ];
        for (final report in reports) {
          final window = _window(report);
          await _pump(tester, window, size: size, language: language);
          expect(tester.takeException(), isNull);
          final legend = find.text(
            lookupAppLocalizations(language.locale).cdColorLegendTitle,
          );
          await tester.ensureVisible(legend);
          await tester.pump();
          await tester.tap(legend);
          await tester.pump();
          expect(tester.takeException(), isNull);
          await tester.drag(
            find.byType(SingleChildScrollView).first,
            const Offset(0, -3000),
          );
          await tester.pump();
          expect(tester.takeException(), isNull);
          await tester.pumpWidget(const SizedBox());
        }
        expect(badFigures(ChannelDetailsReport.fromJson(reports[1])), {
          QcFigure.driftIqr,
          QcFigure.driftP95,
          QcFigure.drift10s,
        });
      });
    }
  }
}
