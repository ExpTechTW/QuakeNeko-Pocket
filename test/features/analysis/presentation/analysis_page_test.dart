import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/engine_notice.dart';
import 'package:quakeneko_pocket/core/engine/model/analysis.dart';
import 'package:quakeneko_pocket/features/analysis/presentation/analysis_charts.dart';
import 'package:quakeneko_pocket/features/analysis/presentation/analysis_page.dart';
import 'package:quakeneko_pocket/features/analysis/presentation/share_image_dialog.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

import '../../../support/window_harness.dart';
import '../analysis_fixtures.dart';
import '../analysis_wire.dart';

/// What the page asked its host for.
final class Host {
  int backs = 0;
  int openedResponses = 0;
  final List<List<String>> imports = [];
  List<String> picked = [];
}

void main() {
  Future<(FakeWindow, Host, AppLocalizations)> open(
    WidgetTester tester, {
    Object? answer,
    double? t0 = fixtureStart,
    double? t1 = fixtureStart + 10,
    Size size = const Size(844, 390),
    AppLanguage language = AppLanguage.en,
  }) async {
    final window = FakeWindow();
    window.engine.answers['analyze_channel'] =
        answer ?? reportJson(fixtureReport());
    window.engine.answers['get_responses_summary'] = {
      'station_count': 12,
      'epoch_count': 34,
    };
    final host = Host();
    final l10n = await pumpInWindow(
      tester,
      window,
      AnalysisPage(
        nslc: 'TW.ABCD.10.HNZ',
        t0: t0,
        t1: t1,
        onBack: () => host.backs++,
        onOpenResponses: () => host.openedResponses++,
        onImportResponses: host.imports.add,
        pickFiles: () async => host.picked,
      ),
      size: size,
      language: language,
    );
    await tester.pump();
    return (window, host, l10n);
  }

  Map<String, Object?>? asked(FakeWindow window) =>
      window.engine.lastArgs('analyze_channel');

  int runs(FakeWindow window) =>
      window.engine.calls.where((c) => c.$1 == 'analyze_channel').length;

  void responses(FakeWindow window, int epochs, {int temporary = 0}) =>
      window.engine.addNotice(
        EngineNotice(
          type: 'responses',
          data: {
            'revision': epochs,
            'summary': {
              'station_count': 12,
              'epoch_count': epochs,
              'temporary_epoch_count': temporary,
            },
          },
        ),
      );

  test('the fixture survives the wire', () {
    for (final report in [
      fixtureReport(),
      fixtureReport(strongAnalysis),
      uncalibratedReport,
    ]) {
      expect(ChannelAnalysisReport.fromJson(reportJson(report)), report);
    }
  });

  testWidgets("analyses the row's window with the best responses", (
    tester,
  ) async {
    final (window, host, l10n) = await open(tester);
    expect(asked(window), {
      'nslc': 'TW.ABCD.10.HNZ',
      't0': fixtureStart,
      't1': fixtureStart + 10,
      'calibration': 'auto',
    });
    expect(find.text('TW.ABCD.10.HN'), findsOneWidget);
    expect(find.text('Test Station'), findsOneWidget);
    expect(find.text(l10n.analysisStatusCalibrated), findsOneWidget);
    expect(
      find.text(l10n.responsesInventoryBadge(stations: 12, epochs: 34)),
      findsOneWidget,
    );
    await tester.tap(find.bySemanticsLabel(l10n.a11yBack));
    expect(host.backs, 1);
  });

  testWidgets('shows every text and chart of the view', (tester) async {
    final (_, _, l10n) = await open(tester, size: const Size(1366, 1024));
    final v = fixtureView(l10n);
    final shown = {
      for (final text in tester.widgetList<Text>(
        find.byType(Text, skipOffstage: false),
      ))
        text.data ?? text.textSpan?.toPlainText(),
    };
    expect(
      shown,
      containsAll(<String?>{
        v.header.ident,
        v.header.stationName,
        v.header.coords,
        v.header.components.label,
        v.header.sampling,
        v.header.status.label,
        v.header.span,
        for (final c in v.cards) ...[c.title, c.badge, c.primary, c.sub],
        v.response.heading,
        for (final option in v.response.options) option.label,
        for (final tab in v.engineering.tabs) tab.label,
        for (final band in v.engineering.lpgmBands!) ...[
          band.label,
          '${band.cls}',
          band.value,
        ],
        v.peaks.title,
        ...v.peaks.columns,
        for (final row in v.peaks.rows) ...[row.label, ...row.values],
        v.metrics.title,
        for (final item in v.metrics.items) ...[item.key, item.value],
        v.durations.title,
        for (final d in v.durations.items) ...[d.level, d.cwa, d.jma],
        v.responses.title,
        v.responses.deconv,
        ...v.responses.columns,
        for (final r in v.responses.rows) ...[
          r.axis,
          r.nslc,
          r.status,
          r.file,
          r.epoch,
          r.units,
          r.sensitivity,
          ?r.temporary,
        ],
      }),
    );
    List<String> charts() => [
      for (final chart in tester.widgetList<AnalysisChart>(
        find.byType(AnalysisChart, skipOffstage: false),
      ))
        chart.panel.id,
    ];
    expect(charts(), [
      'acc', 'vel', 'disp', 'pga', 'pgv', 'jma', 'fourier', 'sv', 'lpgm', //
    ]);

    Future<void> choose(String label) async {
      await tester.ensureVisible(find.text(label));
      await tester.tap(find.text(label));
      await tester.pump();
    }

    await choose('Sa (gal)');
    await choose(l10n.analysisTabHusid);
    expect(charts().skip(7), ['sa', 'husid']);
    expect(find.text('1s', skipOffstage: false), findsNothing);
    await choose(l10n.analysisTabHvsr);
    expect(charts().last, 'hvsr');
  });

  testWidgets('runs again over the whole buffer and in GDMS mode', (
    tester,
  ) async {
    final (window, _, l10n) = await open(tester, size: const Size(1600, 834));
    await tester.tap(find.text(l10n.analysisWindowFull));
    await tester.pump();
    expect((asked(window)!['t0'], asked(window)!['t1']), (null, null));
    await tester.tap(find.text(l10n.analysisCalAuto));
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.analysisCalGdms));
    await tester.pumpAndSettle();
    expect(asked(window)!['calibration'], 'gdms');
    expect(runs(window), 3);
  });

  testWidgets('offers no window where the row had none', (tester) async {
    final (window, _, l10n) = await open(tester, t0: null, t1: null);
    expect((asked(window)!['t0'], asked(window)!['t1']), (null, null));
    expect(find.text(l10n.analysisWindowViewport), findsNothing);
  });

  testWidgets('keeps the answer to the newest request', (tester) async {
    final answers = <Completer<Object?>>[];
    final (_, _, l10n) = await open(
      tester,
      size: const Size(1194, 834),
      answer: (Map<String, Object?> args) =>
          (answers..add(Completer())).last.future,
    );
    expect(find.text(l10n.analysisComputing), findsOneWidget);
    await tester.tap(find.text(l10n.analysisWindowFull));
    await tester.pump();
    answers[1].complete(
      reportJson(fixtureReport().copyWith(stationName: 'New')),
    );
    await tester.pump();
    await tester.pump();
    answers[0].complete(
      reportJson(fixtureReport().copyWith(stationName: 'Old')),
    );
    await tester.pump();
    await tester.pump();
    expect(find.text('New'), findsOneWidget);
    expect(find.text('Old'), findsNothing);
  });

  testWidgets('says what failed and tries again', (tester) async {
    final (window, _, l10n) = await open(
      tester,
      answer: const EngineCommandException('no waveform for TW.ABCD'),
    );
    expect(find.text('no waveform for TW.ABCD'), findsOneWidget);
    window.engine.answers['analyze_channel'] = reportJson(fixtureReport());
    await tester.tap(find.text(l10n.catalogRetry));
    await tester.pump();
    await tester.pump();
    expect(find.text('no waveform for TW.ABCD'), findsNothing);
    expect(find.text('Test Station'), findsOneWidget);
  });

  testWidgets('shows no intensity without a response, and why', (tester) async {
    final (_, host, l10n) = await open(
      tester,
      answer: reportJson(uncalibratedReport),
    );
    expect(find.text(l10n.analysisOutOfRangeTitle), findsOneWidget);
    expect(find.byType(AnalysisChart), findsNothing);
    expect(find.text(l10n.analysisScaleCwa), findsNothing);
    expect(find.text(l10n.analysisStatusCalibrated), findsNothing);
    expect(find.text('NS · TW.ABCD.10.HNN'), findsOneWidget);
    for (final status in ['out_of_range', 'missing', 'error']) {
      expect(find.text(status, skipOffstage: false), findsOneWidget);
    }
    expect(
      find.text('the response has no stage 0', skipOffstage: false),
      findsOneWidget,
    );
    // The days of an epoch are UTC, as in the file.
    expect(
      find.textContaining('2017-07-14 ~ 2020-09-13 (RESP.OLD)'),
      findsOneWidget,
    );
    final openResponses = find.widgetWithText(
      QnButton,
      l10n.settingsResponsesTab,
    );
    await tester.ensureVisible(openResponses.last);
    await tester.tap(openResponses.last);
    expect(host.openedResponses, 1);
  });

  testWidgets('names a response that is not there', (tester) async {
    final (_, _, l10n) = await open(
      tester,
      answer: reportJson(
        uncalibratedReport.copyWith(
          components: [
            fixtureComponent(
              'UD',
              status: CalibrationStatus.missing,
              calibrated: false,
            ),
          ],
        ),
      ),
    );
    expect(find.text(l10n.analysisMissingRespTitle), findsOneWidget);
  });

  testWidgets('never calls numbers without a response calibrated', (
    tester,
  ) async {
    final (_, _, l10n) = await open(
      tester,
      answer: reportJson(fixtureReport().copyWith(calibrated: false)),
    );
    expect(find.text(l10n.analysisStatusUncalibrated), findsOneWidget);
    expect(find.text(l10n.analysisStatusCalibrated), findsNothing);
  });

  testWidgets('runs again when the response library changed', (tester) async {
    final (window, _, l10n) = await open(tester);
    expect(runs(window), 1);
    responses(window, 34);
    await tester.pump();
    expect(runs(window), 1, reason: 'the same library');
    responses(window, 35, temporary: 2);
    await tester.pump();
    await tester.pump();
    expect(runs(window), 2);
    expect(
      find.textContaining(l10n.responsesTemporaryCounts(epochs: 2)),
      findsOneWidget,
    );
  });

  testWidgets('shares the report that is shown, and nothing else', (
    tester,
  ) async {
    final answers = <Completer<Object?>>[];
    final (_, _, l10n) = await open(
      tester,
      size: const Size(1194, 834),
      answer: (Map<String, Object?> _) =>
          (answers..add(Completer())).last.future,
    );
    QnButton share() =>
        tester.widget(find.widgetWithText(QnButton, l10n.analysisShareBtn));
    expect(share().onPressed, isNull);
    expect(share().reason, l10n.analysisComputing);

    answers.last.complete(reportJson(uncalibratedReport));
    await tester.pump();
    await tester.pump();
    expect(share().onPressed, isNull);
    expect(share().reason, l10n.analysisOutOfRangeTitle);

    await tester.tap(find.text(l10n.analysisWindowFull));
    answers.last.complete(reportJson(fixtureReport()));
    await tester.pump();
    await tester.pump();
    await tester.tap(find.text(l10n.analysisShareBtn));
    await tester.pump();
    expect(find.byType(ShareAnalysisDialog), findsOneWidget);
    expect(find.text(l10n.analysisShareTitle), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pump();
    expect(find.byType(ShareAnalysisDialog), findsNothing);

    // The older report is not on the page beside an error.
    await tester.tap(find.text(l10n.analysisWindowViewport));
    answers.last.completeError(const EngineCommandException('no waveform'));
    await tester.pump();
    await tester.pump();
    expect(share().onPressed, isNull);
    expect(share().reason, 'no waveform');
  });

  testWidgets('hands picked response files on, and refuses others', (
    tester,
  ) async {
    final (window, host, l10n) = await open(
      tester,
      answer: reportJson(uncalibratedReport),
    );
    Future<void> choose() async {
      await tester.ensureVisible(find.text(l10n.filesChoose));
      await tester.tap(find.text(l10n.filesChoose));
      await tester.pump();
      await tester.pump();
    }

    host.picked = ['/tmp/a.mseed'];
    window.engine.answers['classify_dropped_paths'] = {
      'responses': <String>[],
      'others': ['/tmp/a.mseed'],
    };
    await choose();
    expect(find.text(l10n.analysisDropNoResponse), findsOneWidget);
    await tester.pump(const Duration(seconds: 6));
    expect(find.text(l10n.analysisDropNoResponse), findsNothing);
    expect(host.imports, isEmpty);

    host.picked = ['/tmp/RESP.TW'];
    window.engine.answers['classify_dropped_paths'] = {
      'responses': ['/tmp/RESP.TW'],
      'others': <String>[],
    };
    await choose();
    expect(host.imports, [
      ['/tmp/RESP.TW'],
    ]);
  });

  for (final (name, size) in testSizes) {
    for (final language in [AppLanguage.en, AppLanguage.zhTW]) {
      testWidgets('fits $name in ${language.name}', (tester) async {
        for (final report in [
          fixtureReport(),
          fixtureReport(
            strongAnalysis,
          ).copyWith(warnings: ['a response covers only part of the window']),
          uncalibratedReport,
        ]) {
          await tester.pumpWidget(const SizedBox());
          await open(
            tester,
            answer: reportJson(report),
            size: size,
            language: language,
          );
          expect(tester.takeException(), isNull);
        }
      });
    }
  }

  testWidgets('fits a small portrait screen with large text', (tester) async {
    tester.platformDispatcher.textScaleFactorTestValue = 1.3;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    for (final report in [fixtureReport(strongAnalysis), uncalibratedReport]) {
      await tester.pumpWidget(const SizedBox());
      await open(
        tester,
        answer: reportJson(report),
        size: const Size(320, 568),
      );
      expect(tester.takeException(), isNull);
    }
  });
}
