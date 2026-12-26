/// Settings › Backup.
library;

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/engine/model/backup.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/settings/domain/backup_plan.dart';
import 'package:quakeneko_pocket/features/settings/domain/engine_text.dart';
import 'package:quakeneko_pocket/features/settings/domain/settings_files.dart';
import 'package:quakeneko_pocket/features/settings/presentation/backup_text.dart';
import 'package:quakeneko_pocket/features/settings/presentation/widgets/setting_parts.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// What the section waits for. Everything is disabled until then.
enum _Busy { export, preview, apply, discard }

/// How the last command went, the first line in the page's own words.
typedef _Outcome = ({bool ok, List<String> lines});

/// Exports the settings to a file for another app, and imports one after a
/// preview of what it would change.
///
/// The section keeps only the ticks and the preview's choices; the rest is the
/// engine's.
class BackupSection extends StatefulWidget {
  /// The section. [back] closes an open preview.
  const BackupSection({required this.back, super.key});

  /// The page's way back out of the preview.
  final SectionBack back;

  @override
  State<BackupSection> createState() => _BackupSectionState();
}

class _BackupSectionState extends State<BackupSection> {
  late final ConfigMirror _config;
  late final BackupActions _actions;
  late (int, int?) _revisions;

  List<BackupSectionInfo>? _inventory;
  Set<SectionName> _ticks = const {};
  bool _withDownloaded = false;
  BackupPreview? _preview;
  Map<String, ImportChoice> _choices = const {};
  _Busy? _busy;
  _Outcome? _outcome;
  int _asked = 0;

  /// The list could not be read, and there is no older one to show.
  String? _unread;

  AppLocalizations get _l10n => AppLocalizations.of(context);

  @override
  void initState() {
    super.initState();
    final scope = context.read<WindowScope>();
    _config = context.read<ConfigMirror>();
    _actions = BackupActions(scope.window, scope.layout?.holdForImport);
    _revisions = _stored;
    _config.addListener(_onStore);
    _config.responses.addListener(_onStore);
    unawaited(_read());
  }

  @override
  void dispose() {
    _config.removeListener(_onStore);
    _config.responses.removeListener(_onStore);
    if (_preview case final preview?) unawaited(_drop(preview.token));
    super.dispose();
  }

  (int, int?) get _stored =>
      (_config.view.revision, _config.responses.value?.revision);

  /// A change anywhere, in the settings or the responses, changes the list.
  void _onStore() {
    if (_stored == _revisions) return;
    _revisions = _stored;
    unawaited(_read());
  }

  Future<void> _read() async {
    final asked = ++_asked;
    try {
      final sections = await _actions.inventory();
      if (!mounted || asked != _asked) return;
      setState(() {
        if (_inventory == null) _ticks = defaultExportTicks(sections);
        _inventory = sections;
        _unread = null;
      });
    } on Object catch (error) {
      final text = engineText(error);
      Log.warning('backup: $text');
      if (!mounted || asked != _asked) return;
      setState(() {
        if (_inventory == null) _unread = text;
      });
    }
  }

  void _retry() {
    setState(() => _unread = null);
    unawaited(_read());
  }

  Future<void> _drop(String token) async {
    try {
      await _actions.discard(token);
    } on Object catch (error) {
      Log.warning('backup: ${engineText(error)}');
    }
  }

  void _setPreview(BackupPreview? preview) {
    _preview = preview;
    _choices = preview == null
        ? const {}
        : defaultImportChoices(preview.sections);
    widget.back.value = preview == null ? null : _cancel;
  }

  Future<void> _run(_Busy what, Future<void> Function() work) async {
    if (_busy != null) return;
    setState(() => _busy = what);
    try {
      await work();
    } on Object catch (error) {
      final failure = backupFailure(error);
      Log.warning('backup ${what.name}: ${failure.detail}');
      if (mounted) {
        setState(() {
          // A preview that is gone cannot be applied again.
          if (failure.expired) _setPreview(null);
          _outcome = (ok: false, lines: backupFailureLines(_l10n, failure));
        });
      }
    } finally {
      if (mounted) setState(() => _busy = null);
    }
  }

  /// [anchor] is the pressed button, which a tablet's share sheet points at.
  void _export(BuildContext anchor, List<SectionName> sections) {
    final files = context.read<SettingsFiles>();
    final name = archiveFileName(
      context.read<WindowScope>().now,
      _config.view.general.timezone.offsetSeconds,
    );
    final box = anchor.findRenderObject()! as RenderBox;
    final at = box.localToGlobal(Offset.zero) & box.size;
    unawaited(
      _run(_Busy.export, () async {
        setState(() => _outcome = null);
        final written = await _actions.export(
          sections,
          await files.exportPath(name),
          includeDownloaded:
              _withDownloaded && sections.contains(SectionName.responses),
        );
        final taken = await files.share(
          written.path,
          origin: (
            left: at.left,
            top: at.top,
            width: at.width,
            height: at.height,
          ),
        );
        if (!taken || !mounted) return;
        setState(() {
          _outcome = (
            ok: true,
            lines: [
              _l10n.settingsBackupShared(
                name: name,
                size: formatBytes(written.bytes),
              ),
              if (written.redacted.isNotEmpty)
                _l10n.backupRedacted(ids: written.redacted.join(', ')),
            ],
          );
        });
      }),
    );
  }

  void _import() {
    final files = context.read<SettingsFiles>();
    unawaited(
      _run(_Busy.preview, () async {
        final path = await files.pickArchive();
        if (path == null) return;
        final preview = await _actions.preview(path);
        if (!mounted) return _drop(preview.token);
        setState(() {
          _outcome = null;
          _setPreview(preview);
        });
      }),
    );
  }

  void _apply(BackupPreview preview, Map<SectionName, ImportMode> plan) =>
      unawaited(
        _run(_Busy.apply, () async {
          final reply = await _actions.apply(preview.token, plan);
          if (!mounted) return;
          setState(() {
            _setPreview(null);
            _outcome = (ok: true, lines: _applied(reply));
          });
        }),
      );

  List<String> _applied(BackupApplied reply) => [
    _l10n.backupApplied(n: '${reply.sections.length}'),
    for (final row in reply.sections) ...[
      _l10n.backupAppliedCounts(
        section: backupSectionText(_l10n, row.name),
        added: '${row.counts.added}',
        changed: '${row.counts.changed}',
        removed: '${row.counts.removed}',
      ),
      for (final problem in row.problems)
        '${backupSectionText(_l10n, row.name)}: '
            '${backupProblemText(_l10n, problem.code)}',
    ],
    if (reply.restartNeeded) _l10n.backupRestartNeeded,
  ];

  void _cancel() {
    final preview = _preview;
    if (preview == null) return;
    unawaited(
      _run(_Busy.discard, () async {
        await _drop(preview.token);
        if (mounted) setState(() => _setPreview(null));
      }),
    );
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: 8,
    children: [
      if (_outcome case final outcome?)
        _OutcomeCard(
          outcome: outcome,
          onClose: () => setState(() => _outcome = null),
        ),
      if (_preview case final preview?)
        ..._previewed(preview)
      else ...[
        ..._exporting(),
        SettingBlock(
          line: true,
          children: [
            SettingLabel(
              _l10n.backupImportTitle,
              actions: [
                QnButton(
                  label: _l10n.backupImport,
                  icon: Icons.upload_file,
                  busy: _busy == _Busy.preview,
                  reason: _l10n.backupLoading,
                  onPressed: _busy == null ? _import : null,
                ),
              ],
            ),
            SettingHint(_l10n.backupImportHint),
          ],
        ),
      ],
    ],
  );

  List<Widget> _exporting() {
    final l10n = _l10n;
    final inventory = _inventory;
    final chosen = exportSections(inventory ?? const [], _ticks);
    return [
      SettingLabel(
        l10n.backupExportTitle,
        actions: [
          Builder(
            builder: (button) => QnButton(
              label: l10n.backupExport,
              icon: Icons.ios_share,
              busy: _busy == _Busy.export,
              reason: _busy != null || inventory == null
                  ? l10n.backupLoading
                  : l10n.settingsBackupNothingTicked,
              onPressed: _busy != null || chosen.isEmpty
                  ? null
                  : () => _export(button, chosen),
            ),
          ),
        ],
      ),
      SettingHint(l10n.backupExportHint),
      if (inventory != null)
        for (final info in inventory) _exportRow(info)
      else if (_unread case final text?)
        QnEmptyState(
          message: l10n.backupFailed(detail: text),
          level: StatusLevel.danger,
          actionLabel: l10n.catalogRetry,
          onAction: _retry,
        )
      else
        QnEmptyState(message: l10n.backupLoading, busy: true),
    ];
  }

  Widget _exportRow(BackupSectionInfo info) {
    final l10n = _l10n;
    final ticked = _ticks.contains(info.section) && !info.readOnly;
    final downloaded = info.downloaded;
    return _Rows(
      children: [
        SettingCheck(
          label: backupSectionText(l10n, info.section.wire),
          hint: info.readOnly
              ? l10n.backupReadOnly
              : backupSummaryText(l10n, info.summary),
          detail: formatBytes(info.bytes),
          value: ticked,
          reason: info.readOnly ? l10n.backupReadOnly : l10n.backupLoading,
          onChanged: info.readOnly || _busy != null
              ? null
              : (on) => setState(() {
                  _ticks = on
                      ? {..._ticks, info.section}
                      : _ticks.difference({info.section});
                }),
        ),
        if (info.section == SectionName.responses && !info.readOnly)
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 24),
            child: SettingCheck(
              label: l10n.backupIncludeDownloaded,
              hint: l10n.backupIncludeDownloadedCount(
                items: '${downloaded?.items ?? 0}',
                size: formatBytes(downloaded?.bytes ?? 0),
              ),
              value: ticked && _withDownloaded,
              reason: ticked
                  ? l10n.backupLoading
                  : l10n.settingsBackupNothingTicked,
              onChanged: !ticked || _busy != null
                  ? null
                  : (on) => setState(() => _withDownloaded = on),
            ),
          ),
      ],
    );
  }

  List<Widget> _previewed(BackupPreview preview) {
    final l10n = _l10n;
    final text = context.qnText;
    final plan = importPlan(preview.sections, _choices);
    return [
      SettingLabel(l10n.backupImportTitle),
      QnCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(preview.file.name, style: text.monoSm),
            Text(
              l10n.backupFileMeta(
                version: preview.file.appVersion,
                created: _created(preview.file.created),
              ),
              style: text.smMuted,
            ),
          ],
        ),
      ),
      for (final problem in preview.problems) _ProblemLine(problem),
      for (final row in preview.sections)
        _PreviewRow(
          row: row,
          choice:
              _choices[row.name] ?? (selected: false, mode: row.defaultMode),
          busy: _busy != null,
          onChoice: (choice) =>
              setState(() => _choices = {..._choices, row.name: choice}),
        ),
      Wrap(
        alignment: WrapAlignment.end,
        spacing: 4,
        children: [
          QnButton(
            label: l10n.backupCancel,
            variant: QnButtonVariant.ghost,
            busy: _busy == _Busy.discard,
            reason: l10n.backupLoading,
            onPressed: _busy == null ? _cancel : null,
          ),
          QnButton(
            label: l10n.backupApply(n: '${plan.length}'),
            variant: QnButtonVariant.primary,
            busy: _busy == _Busy.apply,
            reason: _busy != null
                ? l10n.backupLoading
                : l10n.settingsBackupNothingTicked,
            onPressed: _busy != null || plan.isEmpty
                ? null
                : () => _apply(preview, plan),
          ),
        ],
      ),
    ];
  }

  /// The archive's own UTC text in the zone the app shows times in, or as it is
  /// when it does not read.
  String _created(String text) {
    final at = DateTime.tryParse(text);
    if (at == null) return text;
    final offset = _config.view.general.timezone.offsetSeconds;
    final epoch = at.millisecondsSinceEpoch / Duration.millisecondsPerSecond;
    return '${localStamp(epoch, offset)} ${zoneLabel(offset)}';
  }
}

/// The rows of one section, parted from the next by a line.
class _Rows extends StatelessWidget {
  const _Rows({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(
      border: Border(bottom: BorderSide(color: context.qnColors.border)),
    ),
    padding: const EdgeInsets.only(bottom: 4),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 2,
      children: children,
    ),
  );
}

/// How the last command went.
class _OutcomeCard extends StatelessWidget {
  const _OutcomeCard({required this.outcome, required this.onClose});

  final _Outcome outcome;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) => QnCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 2,
      children: [
        QnFieldNote(
          level: outcome.ok ? StatusLevel.ok : StatusLevel.danger,
          message: outcome.lines.first,
          action: QnButton.icon(
            icon: Icons.close,
            tooltip: AppLocalizations.of(context).actionClose,
            onPressed: onClose,
          ),
        ),
        for (final line in outcome.lines.skip(1))
          Text(line, style: context.qnText.monoMicroMuted),
      ],
    ),
  );
}

/// A problem of the file or of one section: its name, where, the engine's
/// words.
class _ProblemLine extends StatelessWidget {
  const _ProblemLine(this.problem);

  final BackupProblem problem;

  @override
  Widget build(BuildContext context) => QnFieldNote(
    level: problem.severity == ProblemSeverity.error
        ? StatusLevel.danger
        : StatusLevel.warn,
    message: [
      backupProblemText(AppLocalizations.of(context), problem.code),
      if (problem.path case final path?) ' · $path',
      ' — ${problem.message}',
    ].join(),
  );
}

/// One section of an archive: whether it is imported, what it holds, what
/// would change, and how.
class _PreviewRow extends StatelessWidget {
  const _PreviewRow({
    required this.row,
    required this.choice,
    required this.busy,
    required this.onChoice,
  });

  final BackupSectionPreview row;
  final ImportChoice choice;
  final bool busy;
  final ValueChanged<ImportChoice> onChoice;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final known = row.known && row.section != null;
    final enabled = known && row.importable;
    final ticked = enabled && choice.selected;
    final error = row.problems
        .where((problem) => problem.severity == ProblemSeverity.error)
        .firstOrNull;
    final why = !known
        ? l10n.backupWhyUnknown
        : error == null
        ? null
        : l10n.backupWhyError(reason: backupProblemText(l10n, error.code));
    final defaultMode = importModeText(l10n, row.defaultMode);
    return _Rows(
      children: [
        SettingCheck(
          label: known ? backupSectionText(l10n, row.name) : row.name,
          hint: backupSummaryText(l10n, row.summary),
          value: ticked,
          reason: why ?? l10n.backupLoading,
          onChanged: !enabled || busy
              ? null
              : (on) => onChoice((selected: on, mode: choice.mode)),
        ),
        if (enabled)
          Wrap(
            spacing: 4,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              ..._changes(l10n, defaultMode),
              if (row.modes.isNotEmpty)
                SettingChoices<ImportMode>(
                  semanticLabel: l10n.backupMode,
                  value: choice.mode,
                  reason: busy
                      ? l10n.backupLoading
                      : l10n.settingsBackupNothingTicked,
                  onSelected: !ticked || busy
                      ? null
                      : (mode) =>
                            onChoice((selected: choice.selected, mode: mode)),
                  options: [
                    for (final mode in row.modes)
                      (mode, importModeText(l10n, mode)),
                  ],
                ),
            ],
          ),
        if (ticked && choice.mode != row.defaultMode)
          SettingHint(l10n.backupChangesFor(mode: defaultMode)),
        if (why != null) SettingHint(why),
        for (final problem in row.problems)
          if (problem.code != BackupProblemCode.unknownSection)
            _ProblemLine(problem),
      ],
    );
  }

  /// What the default mode would change, as chips.
  List<Widget> _changes(AppLocalizations l10n, String mode) {
    if (isUnchanged(row.diff)) return [QnChip(label: l10n.backupNoChange)];
    final tooltip = l10n.backupChangesFor(mode: mode);
    QnChip chip(String label, StatusLevel level) =>
        QnChip(label: label, level: level, mono: true, tooltip: tooltip);
    return switch (row.diff) {
      BackupDiffFields(:final fields) => [
        for (final field in fields) chip(field, StatusLevel.warn),
      ],
      BackupDiffKeyed(:final counts) => [
        if (counts.added > 0) chip('+${counts.added}', StatusLevel.ok),
        if (counts.changed > 0) chip('~${counts.changed}', StatusLevel.warn),
        if (counts.removed > 0)
          chip('\u2212${counts.removed}', StatusLevel.danger),
      ],
    };
  }
}
