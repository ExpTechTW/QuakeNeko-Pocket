/// Settings › Instrument responses.
library;

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/response_drops.dart';
import 'package:quakeneko_pocket/core/display/secret_text.dart';
import 'package:quakeneko_pocket/core/engine/engine_commands.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/model/responses.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/settings/domain/engine_text.dart';
import 'package:quakeneko_pocket/features/settings/domain/response_text.dart';
import 'package:quakeneko_pocket/features/settings/domain/settings_files.dart';
import 'package:quakeneko_pocket/features/settings/presentation/widgets/setting_parts.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/files/drop_region.dart';
import 'package:quakeneko_pocket/shared/files/file_intake.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// The most temporary epochs the section lists.
const int _temporaryRows = 200;

/// The most saved epochs a search lists.
const int _savedRows = 80;

/// How long after the last change a search starts.
const Duration _pause = Duration(milliseconds: 120);

/// The response library: import, search, delete, and the epochs that are in
/// use only until the app ends.
///
/// The one place that imports responses into the library. The lists follow the
/// `responses` notice, which every window gets after a change anywhere.
class ResponsesSection extends StatefulWidget {
  /// The section.
  const ResponsesSection({super.key});

  @override
  State<ResponsesSection> createState() => _ResponsesSectionState();
}

class _ResponsesSectionState extends State<ResponsesSection> {
  late final ConfigMirror _config = context.read<ConfigMirror>();
  late final EngineWindow _engine = context.read<WindowScope>().window;
  final TextEditingController _query = TextEditingController();
  List<ResponseEpochEntry> _saved = const [];
  List<ResponseEpochEntry> _temporary = const [];
  Timer? _wait;
  int _asked = 0;
  bool _loading = true;
  bool _busy = false;
  bool _confirmClear = false;
  String? _error;

  ResponseInventorySummary? get _summary => _config.responses.value?.summary;

  @override
  void initState() {
    super.initState();
    _config.responses.addListener(_onSummary);
    unawaited(_load());
    if (_summary != null) _refresh();
  }

  @override
  void dispose() {
    _config.responses.removeListener(_onSummary);
    _wait?.cancel();
    _query.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    if (mounted) setState(() => _loading = true);
    await _config.loadResponses();
    if (mounted) setState(() => _loading = false);
  }

  void _onSummary() {
    setState(() {});
    _refresh();
  }

  void _refresh() {
    _search();
    unawaited(_readTemporary());
  }

  void _search() {
    _wait?.cancel();
    _wait = Timer(_pause, () => unawaited(_readSaved()));
  }

  Future<void> _readSaved() async {
    final asked = ++_asked;
    final rows = (_summary?.epochCount ?? 0) == 0
        ? const <ResponseEpochEntry>[]
        : await _rows(
            () =>
                _engine.queryResponses(filter: _query.text, limit: _savedRows),
          );
    // An answer to an older search comes after a newer one was sent.
    if (rows == null || !mounted || asked != _asked) return;
    setState(() => _saved = rows);
  }

  Future<void> _readTemporary() async {
    final rows = (_summary?.temporaryEpochCount ?? 0) == 0
        ? const <ResponseEpochEntry>[]
        : await _rows(
            () => _engine.queryTemporaryResponses(limit: _temporaryRows),
          );
    if (rows != null && mounted) setState(() => _temporary = rows);
  }

  Future<List<ResponseEpochEntry>?> _rows(
    Future<Object?> Function() query,
  ) async {
    try {
      final reply = await query();
      return [
        if (reply is List)
          for (final row in reply) ResponseEpochEntry.fromJson(row),
      ];
    } on Object catch (error) {
      _fail(engineText(error));
      return null;
    }
  }

  void _fail(String text) {
    Log.warning('responses: $text');
    if (mounted) setState(() => _error = text);
  }

  /// Runs one change. The new summary comes as a notice.
  Future<void> _run(Future<void> Function() change) async {
    if (_busy) return;
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await change();
    } on Object catch (error) {
      _fail(engineText(error));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _import() async {
    final files = context.read<SettingsFiles>();
    final l10n = AppLocalizations.of(context);
    List<String> paths;
    try {
      paths = await files.pickResponses();
    } on Object catch (error) {
      _fail(l10n.filesPickerFailed(error: engineText(error)));
      return;
    }
    if (paths.isEmpty || !mounted) return;
    await _run(() => _engine.importResponseFiles(paths));
  }

  /// Every response file in a folder the user picks, subfolders included.
  Future<void> _importFolder() async {
    final intake = context.read<FileIntake>();
    final l10n = AppLocalizations.of(context);
    // Busy from here on: copying the folder takes a while.
    await _run(() async {
      final ReceivedFiles? files;
      try {
        files = await intake.pickTextFolder();
      } on IntakeException catch (error) {
        _fail(intakeText(l10n, error));
        return;
      }
      if (files == null) return;
      try {
        if (files.paths.isNotEmpty) {
          await _engine.importResponseFiles(files.paths);
        }
      } finally {
        files.release?.call();
      }
      if (files.unread.isNotEmpty) {
        _fail(unreadText(l10n, files.unread));
      }
    });
  }

  Future<void> _clear() async {
    setState(() => _confirmClear = false);
    await _run(() async {
      await _engine.clearResponses();
      if (!mounted) return;
      _query.clear();
      setState(() => _saved = const []);
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = context.qnText;
    final summary = _summary;
    final last = summary?.lastImport;
    final hasSaved = (summary?.epochCount ?? 0) > 0;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        SettingLabel(
          l10n.responsesSectionTitle,
          actions: [
            QnButton(
              label: _busy ? l10n.filesReading : l10n.responsesImport,
              icon: Icons.upload_file,
              busy: _busy,
              reason: l10n.filesReading,
              onPressed: _busy ? null : () => unawaited(_import()),
            ),
            QnButton(
              label: l10n.responsesImportFolder,
              icon: Icons.drive_folder_upload,
              reason: l10n.filesReading,
              onPressed: _busy ? null : () => unawaited(_importFolder()),
            ),
            if (hasSaved && !_confirmClear)
              QnButton(
                label: l10n.responsesClear,
                icon: Icons.delete_outline,
                variant: QnButtonVariant.ghost,
                reason: l10n.filesReading,
                onPressed: _busy
                    ? null
                    : () => setState(() => _confirmClear = true),
              ),
            if (hasSaved && _confirmClear) ...[
              QnButton(
                label: l10n.responsesClearConfirm,
                variant: QnButtonVariant.destructive,
                reason: l10n.filesReading,
                onPressed: _busy ? null : () => unawaited(_clear()),
              ),
              QnButton(
                label: l10n.confirmCancel,
                variant: QnButtonVariant.ghost,
                onPressed: () => setState(() => _confirmClear = false),
              ),
            ],
          ],
        ),
        SettingHint(l10n.responsesSectionHint),
        if (_error case final error?) QnFieldNote(message: error),
        if (summary == null)
          _loading
              ? QnEmptyState(message: l10n.backupLoading, busy: true)
              : QnEmptyState(
                  message: l10n.monitorStateError,
                  level: StatusLevel.danger,
                  actionLabel: l10n.catalogRetry,
                  onAction: () => unawaited(_load()),
                )
        else ...[
          Text(
            [
              l10n.responsesSummaryCounts(
                stations: '${summary.stationCount}',
                channels: '${summary.channelCount}',
                epochs: '${summary.epochCount}',
              ),
              if (summary.temporaryEpochCount > 0)
                l10n.responsesTemporaryCounts(
                  epochs: '${summary.temporaryEpochCount}',
                ),
            ].join(' · '),
            style: text.monoMicro,
          ),
          if (last != null)
            QnFieldNote(
              level: StatusLevel.ok,
              message: l10n.responsesLastImport(
                files: '${last.filesScanned}',
                added: '${last.added}',
                replaced: '${last.replaced}',
              ),
            ),
          if (last != null && last.errors.isNotEmpty)
            QnFieldNote(
              level: StatusLevel.warn,
              message: maskSecrets(last.errors.take(2).join(' · ')),
            ),
          if (_temporary.isNotEmpty) _temporaryList(l10n),
          if (hasSaved) _savedList(l10n),
        ],
      ],
    );
  }

  Widget _temporaryList(AppLocalizations l10n) {
    QnButton button(
      String label,
      Future<void> Function() change, {
      IconData? icon,
    }) => QnButton(
      label: label,
      icon: icon,
      variant: QnButtonVariant.ghost,
      reason: l10n.filesReading,
      onPressed: _busy ? null : () => unawaited(_run(change)),
    );
    return QnCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 4,
        children: [
          SettingLabel(
            l10n.responsesTemporaryTitle,
            actions: [
              button(
                l10n.responsesTemporarySaveAll,
                _engine.saveAllTemporary,
                icon: Icons.save_outlined,
              ),
              button(
                l10n.responsesTemporaryRemoveAll,
                _engine.removeAllTemporary,
                icon: Icons.delete_outline,
              ),
            ],
          ),
          for (final row in _temporary)
            _EpochRow(
              row: row,
              badge: l10n.responsesTemporaryBadge,
              actions: [
                button(
                  l10n.responsesTemporarySave,
                  () => _engine.saveTemporary(row),
                ),
                button(
                  l10n.responsesTemporaryRemove,
                  () => _engine.removeTemporary(row),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _savedList(AppLocalizations l10n) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: 4,
    children: [
      const QnDivider(),
      QnTextField(
        controller: _query,
        semanticLabel: l10n.responsesSearchPlaceholder,
        placeholder: l10n.responsesSearchPlaceholder,
        mono: true,
        leading: Icon(
          Icons.search,
          size: context.qnDensity.icon,
          color: context.qnColors.mutedForeground,
        ),
        onChanged: (_) => _search(),
      ),
      if (_saved.isEmpty)
        QnEmptyState(message: l10n.responsesSearchEmpty)
      else
        for (final row in _saved)
          _EpochRow(
            row: row,
            badge: row.format,
            actions: [
              QnButton.icon(
                icon: Icons.delete_outline,
                tooltip: l10n.responsesDeleteEpoch,
                reason: l10n.filesReading,
                onPressed: _busy
                    ? null
                    : () => unawaited(
                        _run(
                          () => _engine.deleteResponseEpoch(
                            row.net,
                            row.sta,
                            row.loc,
                            row.cha,
                            row.startMs,
                          ),
                        ),
                      ),
              ),
            ],
          ),
    ],
  );
}

/// One epoch: its channel and days over the file it came from.
class _EpochRow extends StatelessWidget {
  const _EpochRow({
    required this.row,
    required this.badge,
    required this.actions,
  });

  final ResponseEpochEntry row;
  final String badge;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final text = context.qnText;
    return QnListRow.custom(
      child: Wrap(
        alignment: WrapAlignment.spaceBetween,
        crossAxisAlignment: WrapCrossAlignment.center,
        spacing: 8,
        children: [
          Wrap(
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 8,
            children: [
              Text(epochChannel(row), style: text.monoSm),
              Text(
                epochDays(
                  row,
                  open: AppLocalizations.of(context).responsesEpochOpen,
                ),
                style: text.monoMicroMuted,
              ),
              QnChip(label: badge, mono: true),
              Text(
                maskSecrets(row.sourceFile),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: text.monoMicroMuted,
              ),
            ],
          ),
          Row(mainAxisSize: MainAxisSize.min, children: actions),
        ],
      ),
    );
  }
}
