import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/display/job.dart';
import 'package:quakeneko_pocket/core/engine/model/history.dart';
import 'package:quakeneko_pocket/core/engine/model/progress.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

ProgressView _at(String stage, int done, int total) =>
    ProgressView(stage: stage, done: done, total: total);

const Duration _least = Duration(milliseconds: 400);

Duration _ms(int value) => Duration(milliseconds: value);

HistoryProgressView _history(
  HistoryStage stage,
  int done,
  int total, [
  double? etaS,
]) => HistoryProgressView(
  stage: stage,
  done: done,
  total: total,
  elapsedS: 0,
  etaS: etaS,
);

void main() {
  final l10n = lookupAppLocalizations(const Locale('en'));

  test('a counted stage has its unit, the others a bare count', () {
    (String?, String?, double?) figures(String stage, int done, int total) {
      final text = jobText(_at(stage, done, total), l10n).figures;
      return (text.count, text.percent, text.fraction);
    }

    expect(figures('loading', 3, 8), ('3 / 8 channels', '38%', 3 / 8));
    expect(figures('picking', 5, 8), ('5 / 8 stations', '63%', 5 / 8));
    expect(figures('global_adding', 6, 24), ('6 / 24 stations', '25%', 6 / 24));
    expect(figures('far_picking', 3, 12), ('3 / 12 stations', '25%', 3 / 12));
    expect(figures('far_repicking', 1, 4), ('1 / 4 stations', '25%', 1 / 4));
    for (final stage in [
      'model',
      'associating',
      'locating',
      'magnitudes',
      'global_query',
    ]) {
      expect(figures(stage, 3, 8), ('3 / 8', '38%', 3 / 8));
    }
    expect(figures('loading', 24, 24), ('24 / 24 channels', '100%', 1.0));
    expect(jobText(_at('picking', 0, 0), l10n).stage, l10n.jobPicking);
    expect(jobText(_at('new_stage', 0, 0), l10n).stage, 'new_stage');
  });

  test('100 % only when the work is done', () {
    expect(progressPercent(199, 200), 99);
    expect(progressPercent(200, 200), 100);
    expect(progressPercent(1, 3), 33);
    expect(progressPercent(0, 0), isNull);
    expect(
      ProgressFigures.of(199, 200),
      const ProgressFigures(
        fraction: 199 / 200,
        count: '199 / 200',
        percent: '99%',
      ),
    );
    expect(
      ProgressFigures.of(2, 5, counted: '2 / 5 stations').count,
      '2 / 5 stations',
    );
    expect(
      ProgressFigures.of(0, 0, counted: '0 / 0 stations'),
      const ProgressFigures(),
    );
  });

  test('no figures without a total', () {
    for (final stage in JobStage.values) {
      expect(
        jobText(_at(stage.wire, 0, 0), l10n).figures,
        const ProgressFigures(),
      );
    }
    expect(jobFraction(0, 0), isNull);
    expect(jobFraction(4, 4), 1);
    expect(jobFraction(9, 8), 1);
    expect(jobFraction(double.nan, 4), isNull);
  });

  test('the final message replaces a count the engine has passed', () {
    final early = _at('picking', 0, 8);
    final live = _at('associating', 0, 0);
    ProgressView? shown(
      ProgressView? live,
      ProgressView? last,
      int visibleMs, {
      bool hasMessage = false,
    }) => shownProgress(
      live: live,
      last: last,
      visible: _ms(visibleMs),
      hasMessage: hasMessage,
      least: _ms(700),
    );
    expect(shown(live, early, 50), same(live));
    expect(shown(null, early, 300, hasMessage: true), isNull);
    expect(shown(null, early, 300), same(early));
    expect(shown(null, early, 700), isNull);
    expect(shown(null, null, 0), isNull);
  });

  group('handing over to the next stage', () {
    final partial = _at('loading', 16, 24);
    final full = _at('loading', 24, 24);
    final associating = _at('associating', 0, 0);
    StageHandover hand(
      ProgressView? next,
      ProgressView? drawn,
      int now, [
      int? since,
    ]) => stageHandover(
      next: next,
      drawn: drawn,
      fullSince: since == null ? null : _ms(since),
      now: _ms(now),
      least: _least,
    );

    test('shows the full count first', () {
      final held = (progress: full, until: _ms(1400));
      expect(hand(_at('picking', 0, 0), partial, 1000), held);
      expect(hand(associating, full, 1200, 1000), held);
      expect(hand(null, full, 1300, 1000), held);
      expect(hand(associating, full, 1400, 1000), (
        progress: associating,
        until: null,
      ));
      expect(hand(associating, full, 1000, 0).progress, associating);
    });

    test('is immediate when nothing was counted or the job stopped', () {
      final more = _at('loading', 20, 24);
      final picking = _at('picking', 0, 8);
      expect(hand(more, partial, 1000), (progress: more, until: null));
      expect(hand(picking, _at('model', 0, 0), 1000).progress, picking);
      expect(hand(picking, null, 1000).progress, picking);
      expect(hand(null, partial, 1000), (progress: null, until: null));
    });
  });

  test('a historical load names its stage and its remaining time', () {
    expect(formatEta(null, l10n), isNull);
    expect(formatEta(-1, l10n), isNull);
    expect(formatEta(0.4, l10n), l10n.historyEtaSoon);
    expect(formatEta(11.2, l10n), l10n.historyEtaSeconds(s: 12));
    expect(formatEta(75.1, l10n), l10n.historyEtaMinutes(m: 1, s: 16));

    expect(historyProgressDisplay(null, l10n), (
      stage: l10n.historyLoading,
      fraction: null,
      percent: null,
      done: 0,
      total: 0,
      eta: null,
    ));
    expect(
      historyProgressDisplay(_history(HistoryStage.discovering, 0, 0), l10n),
      (
        stage: l10n.historyStageDiscovering,
        fraction: null,
        percent: null,
        done: 0,
        total: 0,
        eta: null,
      ),
    );
    expect(
      historyProgressDisplay(
        _history(HistoryStage.waveforms, 30, 120, 14.3),
        l10n,
      ),
      (
        stage: l10n.historyLoading,
        fraction: 0.25,
        percent: 25,
        done: 30,
        total: 120,
        eta: l10n.historyEtaSeconds(s: 15),
      ),
    );
    final responses = historyProgressDisplay(
      _history(HistoryStage.responses, 118, 120, 0.5),
      l10n,
    );
    expect(responses.stage, l10n.historyStageResponses);
    expect(responses.percent, 98);
    expect(responses.eta, l10n.historyEtaSoon);
    final fallback = historyProgressDisplay(
      _history(HistoryStage.fallback, 120, 126),
      l10n,
    );
    expect(fallback.stage, l10n.historyStageFallback);
    expect(fallback.percent, 95);
  });
}
