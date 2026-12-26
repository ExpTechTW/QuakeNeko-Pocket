import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/model/history.dart';
import 'package:quakeneko_pocket/features/review/domain/history_report.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

import '../review_harness.dart';

/// `historyReport.test.ts` of the desktop.
void main() {
  final tw = lookupAppLocalizations(AppLanguage.zhTW.locale);
  final en = lookupAppLocalizations(AppLanguage.en.locale);
  final report = HistoryReportView.fromJson(fallbackReport);

  test('sums up missing and fallback stations', () {
    expect(historyReportSummary(tw, report), (
      missing: '14 站無資料',
      fallback: '1 站改由其他來源取得',
    ));
    expect(historyReportSummary(en, report), (
      missing: '14 stations without data',
      fallback: '1 stations from another source',
    ));
    expect(
      historyReportSummary(tw, report.copyWith(viaFallback: 0))?.fallback,
      isNull,
    );
    expect(
      historyReportSummary(tw, report.copyWith(missing: 0))?.missing,
      isNull,
    );
  });

  test('shows nothing when every station came from its own source', () {
    expect(historyReportSummary(tw, null), isNull);
    expect(
      historyReportSummary(tw, report.copyWith(viaFallback: 0, missing: 0)),
      isNull,
    );
  });

  test('lists station, source and reason, the missing ones first', () {
    expect(historyReportTitle(tw, report), '撈取結果 · 27/41 站有資料');
    final [yulb, nacb] = historyReportRows(tw, report);
    expect(
      (yulb.station, yulb.verdict, yulb.missing),
      ('TW.YULB', '無資料', true),
    );
    expect(yulb.attempts, [
      (source: 'ExpTech Studio (FDSN)', reason: '無資料（HTTP 204）', detail: ''),
      // Without a display name the id stands in.
      (
        source: 'earthscope-tw-fdsn',
        reason: '逾時',
        detail: 'transport error: timeout: global',
      ),
    ]);
    expect(
      (nacb.station, nacb.verdict, nacb.missing),
      ('TW.NACB', '改由 EarthScope (FDSN) 取得', false),
    );
    expect(nacb.attempts, [
      (
        source: 'ExpTech Studio (FDSN)',
        reason: 'HTTP 500',
        detail: 'Internal error',
      ),
    ]);
  });

  test('names every outcome', () {
    String reason(HistoryOutcome outcome, [int? status]) =>
        historyAttemptReason(tw, outcome, status);
    expect(reason(HistoryOutcome.ok), '有資料');
    expect(reason(HistoryOutcome.noData, 404), '無資料（HTTP 404）');
    expect(reason(HistoryOutcome.noData), '無資料');
    expect(reason(HistoryOutcome.http, 503), 'HTTP 503');
    expect(reason(HistoryOutcome.transport), '連線失敗');
    expect(reason(HistoryOutcome.timeout), '逾時');
    expect(reason(HistoryOutcome.empty), '時間窗內沒有樣本');
    expect(reason(HistoryOutcome.noChannels), '測站服務查無可用頻道');
    expect(reason(HistoryOutcome.error), '錯誤');
  });
}
