/// Which stations a history fetch did not get from their own source.
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/engine/model/history.dart';
import 'package:quakeneko_pocket/features/review/domain/history_report.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// `· 15 站無資料 · 12 站改由其他來源取得` after the summary of a fetch.
///
/// A tap lists station, source and reason. Nothing at all when every station
/// came from its own source.
class HistoryReportChip extends StatelessWidget {
  /// The chip of [report].
  const HistoryReportChip(this.report, {super.key});

  /// What the fetch says, null before the first one ended.
  final HistoryReportView? report;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final report = this.report;
    final summary = historyReportSummary(l10n, report);
    if (report == null || summary == null) return const SizedBox.shrink();
    final colors = context.qnColors;
    final text = context.qnText;
    return QnPopover(
      width: 448,
      semanticLabel: historyReportTitle(l10n, report),
      anchor: (context, controller) => QnPressable(
        tooltip: l10n.historyReportTip,
        expanded: controller.isOpen,
        onPressed: () =>
            controller.isOpen ? controller.close() : controller.open(),
        builder: (context, state) => Container(
          padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
          decoration: BoxDecoration(
            color: state.lit ? colors.raised : null,
            borderRadius: QnRadius.all,
          ),
          child: Text.rich(
            TextSpan(
              children: [
                if (summary.missing case final missing?)
                  TextSpan(
                    text: missing,
                    style: TextStyle(color: colors.danger),
                  ),
                if (summary.fallback case final fallback?)
                  TextSpan(
                    text: summary.missing == null ? fallback : ' · $fallback',
                  ),
              ],
            ),
            style: text.monoSmMuted,
          ),
        ),
      ),
      content: (context, _) => _Report(report),
    );
  }
}

class _Report extends StatelessWidget {
  const _Report(this.report);

  final HistoryReportView report;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.qnColors;
    final text = context.qnText;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(historyReportTitle(l10n, report), style: text.uiStrong),
        const SizedBox(height: 6),
        for (final (index, row) in historyReportRows(l10n, report).indexed) ...[
          if (index > 0) Divider(height: 1, color: colors.border),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 2,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  spacing: 8,
                  children: [
                    Text(row.station, style: text.mono),
                    Expanded(
                      child: Text(
                        row.verdict,
                        style: row.missing
                            ? text.ui.copyWith(color: colors.danger)
                            : text.ui,
                      ),
                    ),
                  ],
                ),
                for (final tried in row.attempts)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(start: 16),
                    // The server's own words in full: there is no pointer to
                    // hold over a line that was cut.
                    child: Text(
                      [
                        tried.source,
                        tried.reason,
                        if (tried.detail.isNotEmpty) tried.detail,
                      ].join(' · '),
                      style: text.smMuted,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
