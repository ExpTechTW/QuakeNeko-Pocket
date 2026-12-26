/// The figures and words of a running job, for every progress bar.
///
/// A share is only ever what was measured: without a total there is no
/// fraction, no count and no percentage.
library;

import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:quakeneko_pocket/core/engine/model/history.dart';
import 'package:quakeneko_pocket/core/engine/model/progress.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/l10n/gen/desktop_text.dart';

/// `done` of `total`, as a progress bar and its label show it.
///
/// All three are null while the total is not known: an unknown share is not
/// shown as a guess.
@immutable
class ProgressFigures {
  /// Figures that were worked out elsewhere.
  const ProgressFigures({this.fraction, this.count, this.percent});

  /// The figures of [done] out of [total], with [counted] (such as
  /// `3 / 8 stations`) in place of the bare `3 / 8`.
  factory ProgressFigures.of(num done, num total, {String? counted}) {
    final percent = progressPercent(done, total);
    if (percent == null) return const ProgressFigures();
    return ProgressFigures(
      fraction: jobFraction(done, total),
      count: counted ?? '$done / $total',
      percent: '$percent%',
    );
  }

  /// 0 to 1.
  final double? fraction;

  /// `3 / 8`.
  final String? count;

  /// `38%`.
  final String? percent;

  @override
  bool operator ==(Object other) =>
      other is ProgressFigures &&
      other.fraction == fraction &&
      other.count == count &&
      other.percent == percent;

  @override
  int get hashCode => Object.hash(fraction, count, percent);

  @override
  String toString() => 'ProgressFigures($fraction, $count, $percent)';
}

/// How much of a bar to fill, 0 to 1. Null without a total.
double? jobFraction(num done, num total) {
  if (!(total > 0) || !done.isFinite || !total.isFinite) return null;
  return math.min(1, math.max(0, done / total));
}

/// The whole percentage of [done] out of [total], or null without a total.
///
/// Never 100 before the work is done: 199 of 200 is 99, not a rounded 100.
int? progressPercent(num done, num total) {
  final fraction = jobFraction(done, total);
  if (fraction == null) return null;
  return fraction >= 1 ? 100 : math.min(99, (fraction * 100).round());
}

/// The words of a job stage and its figures: channels while loading, stations
/// while picking, a bare `done / total` otherwise.
({String stage, ProgressFigures figures}) jobText(
  ProgressView progress,
  AppLocalizations l10n,
) {
  final (:done, :total) = (done: progress.done, total: progress.total);
  return (
    stage: desktopText(l10n, 'job.${progress.stage}') ?? progress.stage,
    figures: ProgressFigures.of(
      done,
      total,
      counted: switch (progress.stageId) {
        JobStage.picking ||
        JobStage.globalAdding ||
        JobStage.farPicking ||
        JobStage.farRepicking => l10n.jobStations(done: done, total: total),
        JobStage.loading => l10n.jobChannels(done: done, total: total),
        _ => null,
      },
    ),
  );
}

/// The progress a bar draws.
///
/// While a job runs, its [live] progress. Once it has ended its message takes
/// over at once: holding the [last] progress would show a count the engine has
/// already passed. Only a job that ends without a message keeps its last
/// progress until it has been [visible] for [least], so it does not flash.
ProgressView? shownProgress({
  required ProgressView? live,
  required ProgressView? last,
  required Duration visible,
  required bool hasMessage,
  required Duration least,
}) {
  if (live != null) return live;
  return hasMessage || visible >= least ? null : last;
}

/// What a bar draws now, and until when it holds it; null when it holds
/// nothing.
typedef StageHandover = ({ProgressView? progress, Duration? until});

/// Shows a stage at its full count before the next one takes over.
///
/// The engine starts the next stage in the instant the count reaches its
/// total, so the full count was never drawn and the bar seemed to skip from
/// 16 / 24 to the next stage. When the stage changes, the one [drawn] is held
/// at its total for [least], counted from [fullSince] when it was already
/// full. A job that ends before its count is full (cancelled, failed) is not
/// shown as finished. [now] and [fullSince] are of one monotonic clock.
StageHandover stageHandover({
  required ProgressView? next,
  required ProgressView? drawn,
  required Duration? fullSince,
  required Duration now,
  required Duration least,
}) {
  final pass = (progress: next, until: null);
  if (drawn == null || drawn.total <= 0 || next?.stage == drawn.stage) {
    return pass;
  }
  final full = drawn.done >= drawn.total;
  if (next == null && !full) return pass;
  final until = (full ? (fullSince ?? now) : now) + least;
  if (now >= until) return pass;
  return (progress: drawn.copyWith(done: drawn.total), until: until);
}

/// A remaining time of [etaS] seconds in a few words, or null when it is not
/// known.
String? formatEta(double? etaS, AppLocalizations l10n) {
  if (etaS == null || !etaS.isFinite || etaS < 0) return null;
  final seconds = etaS.ceil();
  if (seconds <= 1) return l10n.historyEtaSoon;
  if (seconds < 60) return l10n.historyEtaSeconds(s: seconds);
  return l10n.historyEtaMinutes(m: seconds ~/ 60, s: seconds % 60);
}

/// What a bar shows of a historical load.
typedef HistoryProgressDisplay = ({
  String stage,
  double? fraction,
  int? percent,
  int done,
  int total,
  String? eta,
});

/// The words and figures of a historical load's [progress]; before the first
/// notice, the stage that fetches waveforms without a share.
HistoryProgressDisplay historyProgressDisplay(
  HistoryProgressView? progress,
  AppLocalizations l10n,
) {
  final done = progress?.done ?? 0;
  final total = progress?.total ?? 0;
  return (
    stage: switch (progress?.stage) {
      HistoryStage.discovering => l10n.historyStageDiscovering,
      HistoryStage.responses => l10n.historyStageResponses,
      HistoryStage.fallback => l10n.historyStageFallback,
      _ => l10n.historyLoading,
    },
    fraction: jobFraction(done, total),
    percent: progressPercent(done, total),
    done: done,
    total: total,
    eta: formatEta(progress?.etaS, l10n),
  );
}
