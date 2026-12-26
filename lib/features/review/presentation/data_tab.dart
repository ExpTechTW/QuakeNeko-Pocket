/// The review desk's 資料 tab: where its data comes from.
library;

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/job.dart' as job;
import 'package:quakeneko_pocket/core/engine/model/history.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/engine/session/engine_session.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/review.dart';
import 'package:quakeneko_pocket/features/review/domain/wave_files.dart';
import 'package:quakeneko_pocket/features/review/presentation/file_import.dart';
import 'package:quakeneko_pocket/features/review/presentation/history_query.dart';
import 'package:quakeneko_pocket/features/review/presentation/history_report_chip.dart';
import 'package:quakeneko_pocket/features/review/presentation/history_station_picker.dart';
import 'package:quakeneko_pocket/features/review/presentation/history_time_range.dart';
import 'package:quakeneko_pocket/features/review/presentation/review_desk_controller.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// 歷史, the history query, or 檔案, the import of files.
///
/// The source changes only when the user picks it: loading a file does not
/// switch to 檔案. A hand-off shows 歷史. All state is the desk's, so it outlives
/// the tab.
class DataTab extends StatelessWidget {
  /// The tab of the desk above it. [pickFiles] asks the system for files, and
  /// [map] draws the station picker's map.
  const DataTab({required this.pickFiles, this.map, super.key});

  /// Asks for waveform files.
  final WaveFilePicker pickFiles;

  /// The station picker's map.
  final HistoryMapBuilder? map;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final desk = context.read<ReviewDesk>();
    final controller = ReviewDeskController.attach(context.read<WindowScope>());
    return ListenableBuilder(
      listenable: desk,
      builder: (context, _) => Column(
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: context.qnColors.border),
              ),
            ),
            child: QnTabs<DeskSource>(
              look: QnTabLook.pill,
              fill: true,
              value: desk.source,
              onSelected: desk.setSource,
              tabs: [
                QnTab(
                  value: DeskSource.history,
                  label: l10n.modeHistory,
                  icon: Icons.history,
                ),
                QnTab(
                  value: DeskSource.file,
                  label: l10n.modeFile,
                  icon: Icons.folder_open,
                ),
              ],
            ),
          ),
          Expanded(
            // Each source keeps its own scroll position.
            child: QnKeepScroll(
              key: ValueKey(desk.source),
              id: desk.source,
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(8),
                child: QnOwnScroll(
                  child: switch (desk.source) {
                    DeskSource.history => HistoryQueryView(
                      query: controller.history,
                      map: map,
                    ),
                    DeskSource.file => FileImportView(
                      files: controller.files,
                      pickFiles: pickFiles,
                    ),
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// The history query, one step under the other: when, which stations, fetch.
class HistoryQueryView extends StatelessWidget {
  /// The view of [query].
  const HistoryQueryView({required this.query, this.map, super.key});

  /// The query.
  final HistoryQuery query;

  /// The station picker's map.
  final HistoryMapBuilder? map;

  @override
  Widget build(BuildContext context) {
    final offset = context.select<ConfigMirror, int>(
      (config) => config.general.value.timezone.offsetSeconds,
    );
    return ListenableBuilder(
      // It hears of the engine's fetches and settings itself.
      listenable: query,
      builder: (context, _) => Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 4,
        children: [
          HistoryTimeRange(query: query, offsetSeconds: offset),
          HistoryStationsButton(query: query, map: map),
          _fetch(context),
          _result(context),
        ],
      ),
    );
  }

  Widget _fetch(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final history = context.read<EngineSession>().history.value;
    final loading = query.loading;
    final percent = loading
        ? job.historyProgressDisplay(history?.progress, l10n).percent
        : null;
    return QnButton(
      label: loading
          ? percent == null
                ? l10n.historyLoadingShort
                : '${l10n.historyLoadingShort} $percent%'
          : l10n.historyFetch,
      icon: Icons.download,
      fill: true,
      busy: loading,
      variant: history?.state == HistoryState.ready
          ? QnButtonVariant.outline
          : QnButtonVariant.primary,
      reason: loading ? l10n.historyLoading : l10n.historyStationsNone,
      onPressed: query.canFetch ? query.submit : null,
    );
  }

  Widget _result(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final history = context.read<EngineSession>().history.value;
    if (query.refusal case final refusal?) return QnFieldNote(message: refusal);
    if (history == null ||
        (history.state != HistoryState.ready &&
            history.state != HistoryState.error)) {
      return const SizedBox.shrink();
    }
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 4,
      children: [
        if (history.state == HistoryState.ready)
          Text(
            l10n.historyLoadedSummary(channels: '${history.channels.length}'),
            style: context.qnText.monoSmMuted,
          )
        else if (history.error case final error?)
          Text(
            error,
            style: context.qnText.sm.copyWith(color: context.qnColors.danger),
          ),
        HistoryReportChip(history.report),
      ],
    );
  }
}

/// The import of waveform files, and what is loaded.
class FileImportView extends StatelessWidget {
  /// The view of [files]; [pickFiles] asks the system for them.
  const FileImportView({
    required this.files,
    required this.pickFiles,
    super.key,
  });

  /// The import.
  final FileImport files;

  /// Asks for waveform files.
  final WaveFilePicker pickFiles;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: Listenable.merge([files, context.read<EngineSession>().mseed]),
    builder: (context, _) => _body(context),
  );

  Widget _body(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final loaded = context.read<EngineSession>().mseed.value;
    final step = files.step;
    final idle = step == FileImportStep.idle;
    QnButton import({
      required String label,
      required String tooltip,
      required IconData icon,
      required QnButtonVariant variant,
      required bool append,
    }) => QnButton(
      label: label,
      icon: icon,
      tooltip: tooltip,
      variant: variant,
      fill: true,
      reason: l10n.filesReading,
      onPressed: idle
          ? () => unawaited(files.run(pickFiles, append: append))
          : null,
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 4,
      children: [
        if (loaded == null) ...[
          import(
            label: l10n.fileImport,
            tooltip: l10n.fileImportTip,
            icon: Icons.upload_file,
            variant: QnButtonVariant.primary,
            append: false,
          ),
          Text(l10n.fileEmptyHint, style: context.qnText.smMuted),
        ] else ...[
          import(
            label: l10n.fileAppend,
            tooltip: l10n.fileAppendTip,
            icon: Icons.note_add_outlined,
            variant: QnButtonVariant.outline,
            append: true,
          ),
          import(
            label: l10n.fileReplace,
            tooltip: l10n.fileReplaceTip,
            icon: Icons.upload_file,
            variant: QnButtonVariant.ghost,
            append: false,
          ),
          _Loaded(loaded),
        ],
        if (step == FileImportStep.reading)
          Row(
            spacing: 6,
            children: [
              const QnSpinner(),
              Flexible(
                child: Text(l10n.filesReading, style: context.qnText.smMuted),
              ),
            ],
          ),
        if (files.pickerError case final error?)
          QnFieldNote(message: l10n.filesPickerFailed(error: '$error')),
        for (final problem in files.problems) QnFieldNote(message: problem),
      ],
    );
  }
}

/// `已載入 2 檔 · 6 頻道`, and the names of the files.
class _Loaded extends StatelessWidget {
  const _Loaded(this.loaded);

  final MseedLoadedView loaded;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(
        AppLocalizations.of(context).fileLoadedSummary(
          files: '${loaded.files.length}',
          channels: '${loaded.channels.length}',
        ),
        style: context.qnText.monoSmMuted,
      ),
      // The desktop's hint over the summary; here there is nothing to hover.
      Text(
        loaded.files.join(', '),
        maxLines: 3,
        overflow: TextOverflow.ellipsis,
        style: context.qnText.monoMicroMuted,
      ),
    ],
  );
}
