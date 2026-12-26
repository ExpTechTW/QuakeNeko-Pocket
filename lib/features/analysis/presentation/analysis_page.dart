/// The ground-motion and intensity analysis of one station. Port of the
/// desktop's analysis window.
library;

import 'dart:async';

import 'package:file_selector/file_selector.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/response_drops.dart';
import 'package:quakeneko_pocket/core/engine/model/analysis.dart';
import 'package:quakeneko_pocket/core/engine/model/responses.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/analysis/domain/analysis_view.dart';
import 'package:quakeneko_pocket/features/analysis/presentation/analysis_controller.dart';
import 'package:quakeneko_pocket/features/analysis/presentation/analysis_missing_response.dart';
import 'package:quakeneko_pocket/features/analysis/presentation/analysis_report_body.dart';
import 'package:quakeneko_pocket/features/analysis/presentation/share_image_dialog.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/files/share_png.dart';
import 'package:quakeneko_pocket/shared/shell/fitting_row.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Lets the user pick files, and gives back where they are.
typedef PickFiles = Future<List<String>> Function();

Future<List<String>> _pickFiles() async => [
  for (final file in await openFiles()) file.path,
];

/// The analysis of one channel's station, over a window or the whole buffer.
///
/// Reads the [WindowScope] and the [ConfigMirror] of the window it was opened
/// from. It is a page of its own, as the desktop gives it a window.
class AnalysisPage extends StatefulWidget {
  /// The analysis of [nslc] from [t0] to [t1], epoch seconds: the time the row
  /// showed. Without both, everything the engine holds is analysed.
  ///
  /// [onOpenResponses] opens the response library in the settings.
  /// [onImportResponses] asks how to use the response files picked here; the
  /// button is left out without it.
  const AnalysisPage({
    required this.nslc,
    required this.onBack,
    required this.onOpenResponses,
    this.onImportResponses,
    this.t0,
    this.t1,
    this.pickFiles = _pickFiles,
    this.share = sharePng,
    super.key,
  });

  /// The channel.
  final String nslc;

  /// Start of the row's window.
  final double? t0;

  /// End of the row's window.
  final double? t1;

  /// Leaves the page.
  final VoidCallback onBack;

  /// Opens the response library.
  final VoidCallback onOpenResponses;

  /// Asks how to use response files.
  final ValueChanged<List<String>>? onImportResponses;

  /// The system's file picker.
  final PickFiles pickFiles;

  /// The way of the share picture out of the app.
  final SharePng share;

  @override
  State<AnalysisPage> createState() => _AnalysisPageState();
}

class _AnalysisPageState extends State<AnalysisPage> {
  late final WindowScope _scope = context.read<WindowScope>();
  late final ConfigMirror _config = context.read<ConfigMirror>();
  late final AnalysisController _analysis = AnalysisController(
    engine: _scope.window,
    nslc: widget.nslc,
    responses: _config.responses,
    t0: widget.t0,
    t1: widget.t1,
  );
  AnalysisUiState _ui = const AnalysisUiState();

  /// The last view and what it was built from: a chart is painted again only
  /// for another panel.
  AnalysisView? _view;
  Object? _viewOf;

  /// Whether the share dialog is open.
  bool _sharing = false;

  /// Said for a moment, over the page.
  String? _message;
  Timer? _messageEnds;

  @override
  void initState() {
    super.initState();
    unawaited(_config.loadResponses());
  }

  @override
  void dispose() {
    _messageEnds?.cancel();
    _analysis.dispose();
    super.dispose();
  }

  AnalysisView? _viewFor(AppLocalizations l10n, double offsetSeconds) {
    final report = _analysis.report;
    final analysis = report?.analysis;
    if (report == null || analysis == null) return null;
    final key = (identityHashCode(report), _ui, l10n, offsetSeconds);
    if (_viewOf != key) {
      _viewOf = key;
      _view = buildAnalysisView(
        report,
        analysis,
        ui: _ui,
        l10n: l10n,
        offsetSeconds: offsetSeconds,
      );
    }
    return _view;
  }

  void _say(String message) {
    setState(() => _message = message);
    _messageEnds?.cancel();
    _messageEnds = Timer(const Duration(seconds: 6), () {
      if (mounted) setState(() => _message = null);
    });
  }

  Future<void> _chooseFiles(ValueChanged<List<String>> ask) async {
    final l10n = AppLocalizations.of(context);
    final List<String> paths;
    try {
      paths = await widget.pickFiles();
    } on Object catch (error) {
      if (mounted) _say(l10n.filesPickerFailed(error: '$error'));
      return;
    }
    if (!mounted) return;
    await routeAnalysisDrop(
      paths,
      engine: _scope.window,
      askResponses: (responses) {
        if (!mounted) return;
        setState(() => _message = null);
        ask(responses);
      },
      noResponses: () {
        if (mounted) _say(l10n.analysisDropNoResponse);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.qnColors;
    return ListenableBuilder(
      listenable: Listenable.merge([
        _analysis,
        _config.general,
        _config.responses,
      ]),
      builder: (context, _) {
        final offset = _config.general.value.timezone.offsetSeconds.toDouble();
        final view = _viewFor(l10n, offset);
        return QnModalHost(
          modal: _sharing && view != null
              ? ShareAnalysisDialog(
                  view: view,
                  onClose: _closeShare,
                  share: widget.share,
                )
              : null,
          onClose: _closeShare,
          child: Material(
            color: colors.background,
            textStyle: context.qnText.ui,
            child: Stack(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _toolbar(context, l10n, view),
                    Expanded(child: _content(context, l10n, view, offset)),
                  ],
                ),
                if (_message case final message?)
                  Positioned(
                    left: 12,
                    right: 12,
                    bottom: 12 + MediaQuery.paddingOf(context).bottom,
                    child: Center(
                      child: Semantics(
                        liveRegion: true,
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: colors.panel,
                            borderRadius: QnRadius.all,
                            border: Border.all(
                              color: colors.warn.withValues(alpha: 0.5),
                            ),
                          ),
                          child: Text(message, style: context.qnText.sm),
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _closeShare() => setState(() => _sharing = false);

  /// Why there is nothing to share.
  String _shareReason(AppLocalizations l10n) {
    final report = _analysis.report;
    return _analysis.error ??
        (_analysis.loading || report == null
            ? l10n.analysisComputing
            : missingResponseTitle(report, l10n));
  }

  Widget _toolbar(
    BuildContext context,
    AppLocalizations l10n,
    AnalysisView? view,
  ) => ColoredBox(
    color: context.qnColors.panel,
    child: SafeArea(
      bottom: false,
      child: Container(
        height: context.qnDensity.toolbar,
        padding: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: context.qnColors.border)),
        ),
        child: _AnalysisToolbar(
          title: _ident(view),
          analysis: _analysis,
          onBack: widget.onBack,
          onOpenResponses: widget.onOpenResponses,
          onShare: _analysis.loading || _analysis.error != null || view == null
              ? null
              : () => setState(() => _sharing = true),
          shareReason: _shareReason(l10n),
          hasReport: view != null,
        ),
      ),
    ),
  );

  String _ident(AnalysisView? view) {
    final report = _analysis.report;
    return view?.header.ident ??
        (report == null
            ? widget.nslc
            : analysisIdent(
                net: report.net,
                sta: report.sta,
                loc: report.loc,
                band: report.band,
              ));
  }

  Widget _content(
    BuildContext context,
    AppLocalizations l10n,
    AnalysisView? view,
    double offset,
  ) {
    final report = _analysis.report;
    if (_analysis.error case final error?) {
      return QnEmptyState(
        message: error,
        level: StatusLevel.danger,
        actionLabel: l10n.catalogRetry,
        onAction: () => unawaited(_analysis.run()),
      );
    }
    if (report == null) {
      return QnEmptyState(message: l10n.analysisComputing, busy: true);
    }
    final ask = widget.onImportResponses;
    return SingleChildScrollView(
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1600),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                spacing: 8,
                children: [
                  _StationLine(
                    name: report.stationName,
                    header: view?.header,
                    busy: _analysis.loading ? l10n.analysisComputing : null,
                  ),
                  if (view != null)
                    AnalysisReportBody(
                      view: view,
                      onUi: (ui) => setState(() => _ui = ui),
                      bannerExtra: switch (_config.responses.value?.summary) {
                        final summary? => _ResponseCounts(summary: summary),
                        null => null,
                      },
                    )
                  else
                    AnalysisMissingResponse(
                      report: report,
                      offsetSeconds: offset,
                      onOpenResponses: widget.onOpenResponses,
                      onChooseFiles: ask == null
                          ? null
                          : () => unawaited(_chooseFiles(ask)),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// The groups of the toolbar.
enum _Group {
  /// What time is analysed.
  span,

  /// Where the responses come from.
  calibration,

  /// The response library.
  responses,
}

class _AnalysisToolbar extends StatelessWidget {
  const _AnalysisToolbar({
    required this.title,
    required this.analysis,
    required this.onBack,
    required this.onOpenResponses,
    required this.onShare,
    required this.shareReason,
    required this.hasReport,
  });

  final String title;
  final AnalysisController analysis;
  final VoidCallback onBack;
  final VoidCallback onOpenResponses;
  final VoidCallback? onShare;
  final String shareReason;

  /// Whether sharing is what this page is for now. Without a report, the
  /// responses are.
  final bool hasReport;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    String modeName(CalibrationMode mode) => switch (mode) {
      CalibrationMode.auto => l10n.analysisCalAuto,
      CalibrationMode.gdms => l10n.analysisCalGdms,
    };

    List<QnMenuEntry> modes() => [
      for (final mode in CalibrationMode.values)
        QnMenuItem(
          label: modeName(mode),
          checked: mode == analysis.calibration,
          onPressed: () => analysis.setCalibration(mode),
        ),
    ];

    final variant = hasReport
        ? QnButtonVariant.primary
        : QnButtonVariant.outline;
    return FittingRow<_Group>(
      reserveMore: false,
      priority: _Group.values,
      primary: FittingPrimary(
        after: _Group.responses,
        whole: QnButton(
          label: l10n.analysisShareBtn,
          icon: Icons.ios_share,
          variant: variant,
          reason: shareReason,
          onPressed: onShare,
        ),
        icon: QnButton.icon(
          icon: Icons.ios_share,
          tooltip: l10n.analysisShareBtn,
          variant: variant,
          reason: shareReason,
          onPressed: onShare,
        ),
      ),
      leading: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          QnButton.icon(
            icon: Icons.arrow_back,
            tooltip: l10n.a11yBack,
            onPressed: onBack,
          ),
          Flexible(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Semantics(
                header: true,
                label: '$title ${l10n.analysisWindowTitle}',
                excludeSemantics: true,
                child: Text(
                  title,
                  maxLines: 1,
                  softWrap: false,
                  overflow: TextOverflow.ellipsis,
                  style: context.qnText.monoLg.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      groups: [
        if (analysis.viewport != null)
          FittingGroup(
            id: _Group.span,
            alignEnd: true,
            separator: false,
            child: QnSegmented<bool>(
              value: analysis.overViewport,
              onSelected: (only) => analysis.setOverViewport(only: only),
              segments: [
                QnSegment(value: true, label: l10n.analysisWindowViewport),
                QnSegment(value: false, label: l10n.analysisWindowFull),
              ],
            ),
            entries: (context) => [
              for (final (only, label) in [
                (true, l10n.analysisWindowViewport),
                (false, l10n.analysisWindowFull),
              ])
                QnMenuItem(
                  label: label,
                  checked: only == analysis.overViewport,
                  onPressed: () => analysis.setOverViewport(only: only),
                ),
            ],
          ),
        FittingGroup(
          id: _Group.calibration,
          alignEnd: analysis.viewport == null,
          separator: analysis.viewport != null,
          child: QnMenuButton(
            label: modeName(analysis.calibration),
            semanticLabel:
                '${l10n.analysisCalibrationMode}: '
                '${modeName(analysis.calibration)}',
            tooltip: l10n.analysisCalibrationMode,
            entries: (context) => modes(),
          ),
          entries: (context) => modes(),
        ),
        FittingGroup(
          id: _Group.responses,
          child: QnButton(
            label: l10n.settingsResponsesTab,
            icon: Icons.storage,
            onPressed: onOpenResponses,
          ),
          entries: (context) => [
            QnMenuItem(
              label: l10n.settingsResponsesTab,
              icon: Icons.storage,
              onPressed: onOpenResponses,
            ),
          ],
        ),
      ],
    );
  }
}

/// What the desktop writes after the station's code: its name, place, how many
/// components were read, and the record. Under the toolbar, where a phone has
/// the room.
class _StationLine extends StatelessWidget {
  const _StationLine({
    required this.name,
    required this.header,
    required this.busy,
  });

  final String name;
  final AnalysisHeader? header;

  /// What is being worked out, while an older report is still shown.
  final String? busy;

  @override
  Widget build(BuildContext context) {
    final text = context.qnText;
    final header = this.header;
    return Wrap(
      spacing: 10,
      runSpacing: 2,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        if (name.isNotEmpty) Text(name, style: text.smMuted),
        if (header != null) ...[
          if (header.coords case final coords?)
            Text(coords, style: text.monoSmMuted),
          QnChip(
            label: header.components.label,
            level: switch (header.components.tone) {
              Tone.ok => StatusLevel.ok,
              Tone.warn => StatusLevel.warn,
            },
          ),
          Text(header.sampling, style: text.monoSmMuted),
        ],
        if (busy case final busy?)
          Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 6,
            children: [
              const QnSpinner(),
              Flexible(child: Text(busy, style: text.smMuted)),
            ],
          ),
      ],
    );
  }
}

/// How much the response library holds, and what is in it only for now.
class _ResponseCounts extends StatelessWidget {
  const _ResponseCounts({required this.summary});

  final ResponseInventorySummary summary;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final badge = l10n.responsesInventoryBadge(
      stations: summary.stationCount,
      epochs: summary.epochCount,
    );
    return Text.rich(
      TextSpan(
        text: badge,
        children: [
          if (summary.temporaryEpochCount > 0)
            TextSpan(
              text:
                  ' · '
                  '${l10n.responsesTemporaryCounts(epochs: summary.temporaryEpochCount)}',
              style: TextStyle(color: context.qnColors.accent),
            ),
        ],
      ),
      style: context.qnText.monoMicroMuted,
    );
  }
}
