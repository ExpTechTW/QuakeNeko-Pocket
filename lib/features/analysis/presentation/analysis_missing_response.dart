/// What the analysis page says when no component could be calibrated.
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/engine/model/analysis.dart';
import 'package:quakeneko_pocket/features/analysis/domain/analysis_view.dart';
import 'package:quakeneko_pocket/features/analysis/presentation/analysis_report_body.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// The title of [report], which has no analysis.
String missingResponseTitle(
  ChannelAnalysisReport report,
  AppLocalizations l10n,
) => report.components.any((c) => c.status == CalibrationStatus.outOfRange)
    ? l10n.analysisOutOfRangeTitle
    : l10n.analysisMissingRespTitle;

/// Why there is no analysis, component by component, and what to do about it.
///
/// No number is shown: one without a response would be a wrong one.
class AnalysisMissingResponse extends StatelessWidget {
  /// Of [report], in the display zone. [onChooseFiles] is null where nobody can
  /// ask how to use the files.
  const AnalysisMissingResponse({
    required this.report,
    required this.offsetSeconds,
    required this.onOpenResponses,
    required this.onChooseFiles,
    super.key,
  });

  /// The engine's report.
  final ChannelAnalysisReport report;

  /// Seconds east of UTC.
  final double offsetSeconds;

  /// Opens the response library.
  final VoidCallback onOpenResponses;

  /// Lets the user pick response files.
  final VoidCallback? onChooseFiles;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.qnColors;
    final text = context.qnText;
    final components = [
      for (final c in report.components)
        if (c.status != CalibrationStatus.absent) c,
    ];
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 672),
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: colors.panel,
            borderRadius: QnRadius.all,
            border: Border.all(color: colors.warn.withValues(alpha: 0.45)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: 10,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 8,
                children: [
                  Icon(
                    Icons.warning_amber_rounded,
                    color: colors.warn,
                    size: 22,
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      spacing: 4,
                      children: [
                        Semantics(
                          header: true,
                          child: Text(
                            missingResponseTitle(report, l10n),
                            style: text.lg.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Text(
                          l10n.analysisMissingRespDesc,
                          style: text.ui.copyWith(
                            color: colors.mutedForeground,
                          ),
                        ),
                        Text(
                          '${l10n.analysisWaveformTime}: '
                          '${localStamp(report.startEpoch, offsetSeconds)} ~ '
                          '${localClock(report.endEpoch, offsetSeconds)} '
                          '(${zoneLabel(offsetSeconds)})',
                          style: text.monoSmMuted,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              for (final component in components)
                _Component(component: component),
              Text(
                l10n.analysisMissingRespDropHint,
                textAlign: TextAlign.center,
                style: text.uiStrong,
              ),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                children: [
                  if (onChooseFiles != null)
                    QnButton(
                      label: l10n.filesChoose,
                      icon: Icons.upload_file,
                      onPressed: onChooseFiles,
                    ),
                  QnButton(
                    label: l10n.settingsResponsesTab,
                    icon: Icons.storage,
                    variant: QnButtonVariant.primary,
                    onPressed: onOpenResponses,
                  ),
                ],
              ),
              Text(
                l10n.analysisMissingRespGdmsHint,
                textAlign: TextAlign.center,
                style: text.smMuted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Component extends StatelessWidget {
  const _Component({required this.component});

  final ComponentCalibrationInfo component;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.qnColors;
    final text = context.qnText;
    final c = component;
    return Container(
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: colors.background,
        borderRadius: QnRadius.all,
        border: Border.all(color: colors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 2,
        children: [
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            runSpacing: 2,
            children: [
              Text(
                '${c.axis} · ${c.nslc}',
                style: text.monoSm.copyWith(fontWeight: FontWeight.w600),
              ),
              Wrap(
                spacing: 4,
                children: [
                  if (c.temporaryResponse)
                    QnChip(
                      label: l10n.responsesTemporaryResponse,
                      color: colors.accent,
                    ),
                  ResponseStatusChip(
                    status: calibrationStatusText(c.status),
                    tone: c.calibrated ? Tone.ok : Tone.warn,
                  ),
                ],
              ),
            ],
          ),
          if (c.note.isNotEmpty) Text(c.note, style: text.smMuted),
          if (c.availableEpochs.isNotEmpty)
            Text(
              '${l10n.analysisAvailableEpochs}: ${[for (final epoch in c.availableEpochs) '${_day(epoch.start)} ~ '
                    '${epoch.end == null ? l10n.responsesEpochOpen : _day(epoch.end)}'
                    ' (${epoch.sourceFile})'].join(' · ')}',
              style: text.monoMicro.copyWith(color: colors.warn),
            ),
        ],
      ),
    );
  }

  /// The UTC day: a response file states its epochs in UTC.
  static String _day(double? epoch) => localStamp(epoch, 0).split(' ').first;
}
