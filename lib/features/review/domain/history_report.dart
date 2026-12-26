/// The words of a history fetch's report: the counts after the summary, and
/// which source gave each station nothing, and why.
library;

import 'package:quakeneko_pocket/core/engine/model/history.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

/// What stands after the summary; each part null when there is none of it.
typedef HistoryReportSummary = ({String? missing, String? fallback});

/// One source tried for a station. [detail] is the server's own text.
typedef HistoryReportAttempt = ({String source, String reason, String detail});

/// One station its chosen source gave no samples. [attempts] are the sources
/// that gave nothing, in the order tried.
typedef HistoryReportRow = ({
  String station,
  String verdict,
  bool missing,
  List<HistoryReportAttempt> attempts,
});

/// The counts of [report], null when every station came from its own source.
HistoryReportSummary? historyReportSummary(
  AppLocalizations l10n,
  HistoryReportView? report,
) {
  if (report == null || (report.missing == 0 && report.viaFallback == 0)) {
    return null;
  }
  return (
    missing: report.missing > 0
        ? l10n.historyReportMissing(n: '${report.missing}')
        : null,
    fallback: report.viaFallback > 0
        ? l10n.historyReportFallback(n: '${report.viaFallback}')
        : null,
  );
}

/// `撈取結果 · 26/41 站有資料`.
String historyReportTitle(AppLocalizations l10n, HistoryReportView report) =>
    l10n.historyReportTitle(
      loaded: '${report.loaded}',
      requested: '${report.requested}',
    );

/// Why a source gave a station nothing.
String historyAttemptReason(
  AppLocalizations l10n,
  HistoryOutcome outcome,
  int? status,
) => switch (outcome) {
  HistoryOutcome.ok => l10n.historyReasonOk,
  HistoryOutcome.noData =>
    status == null
        ? l10n.historyReasonNoData
        : l10n.historyReasonNoDataStatus(status: '$status'),
  HistoryOutcome.http => l10n.historyReasonHttp(status: '${status ?? ''}'),
  HistoryOutcome.transport => l10n.historyReasonTransport,
  HistoryOutcome.timeout => l10n.historyReasonTimeout,
  HistoryOutcome.empty => l10n.historyReasonEmpty,
  HistoryOutcome.noChannels => l10n.historyReasonNoChannels,
  HistoryOutcome.error => l10n.historyReasonError,
};

/// The rows of [report]: stations without data first, then those another
/// source gave.
List<HistoryReportRow> historyReportRows(
  AppLocalizations l10n,
  HistoryReportView report,
) {
  final rows = [
    for (final station in report.stations)
      (
        station: station.station,
        verdict: switch (station.loadedFrom) {
          final source? => l10n.historyReportVia(source: source),
          null => l10n.historyReportNone,
        },
        missing: station.loadedFrom == null,
        attempts: [
          for (final tried in station.attempts)
            if (tried.outcome != HistoryOutcome.ok)
              (
                source: tried.sourceName.isEmpty
                    ? tried.sourceId
                    : tried.sourceName,
                reason: historyAttemptReason(l10n, tried.outcome, tried.status),
                detail: tried.detail,
              ),
        ],
      ),
  ];
  return [
    for (final row in rows)
      if (row.missing) row,
    for (final row in rows)
      if (!row.missing) row,
  ];
}
