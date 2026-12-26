/// The rules of the Backup section: its ticks, its plan and its commands.
library;

import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/engine/engine_commands.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/model/backup.dart';
import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/wire.dart';
import 'package:quakeneko_pocket/features/settings/domain/engine_text.dart';

/// What a failed command said: a known code or none, whether the preview is
/// gone, and the engine's words without a leading code.
typedef BackupFailure = ({
  BackupProblemCode? code,
  bool expired,
  String detail,
});

final RegExp _coded = RegExp(r'^([a-z_]+): ([\s\S]*)$');

/// A command's error as the section names it. The engine starts a file-level
/// error with its problem code (`not_an_archive: …`); a stale preview token has
/// its own sentence.
BackupFailure backupFailure(Object error) {
  final message = engineText(error);
  if (_coded.firstMatch(message) case final match?) {
    final code = wireEnumOrNull(BackupProblemCode.values, match.group(1));
    if (code != null) {
      return (code: code, expired: false, detail: match.group(2)!);
    }
  }
  return (
    code: null,
    expired: message.startsWith('the preview was discarded or has expired'),
    detail: message,
  );
}

/// What an export ticks at first: what the engine says, never a section it
/// cannot write.
Set<SectionName> defaultExportTicks(List<BackupSectionInfo> sections) => {
  for (final info in sections)
    if (info.defaultExport && !info.readOnly) info.section,
};

/// What an export sends: the ticked sections it can write, in the list's
/// order.
List<SectionName> exportSections(
  List<BackupSectionInfo> sections,
  Set<SectionName> ticks,
) => [
  for (final info in sections)
    if (ticks.contains(info.section) && !info.readOnly) info.section,
];

/// The usual name of an export made at [epoch], in the zone the app shows
/// times in: `quakeneko-20261215-1036.json.gz`.
String archiveFileName(double epoch, num offsetSeconds) {
  final digits = localStamp(
    epoch,
    offsetSeconds,
  ).replaceAll(RegExp('[^0-9]'), '');
  return 'quakeneko-${digits.substring(0, 8)}-${digits.substring(8, 12)}'
      '.json.gz';
}

/// One row of a preview as the page holds it.
typedef ImportChoice = ({bool selected, ImportMode mode});

/// The preview's defaults: importable sections that change something are
/// ticked, each with its default mode. By name in the file.
Map<String, ImportChoice> defaultImportChoices(
  List<BackupSectionPreview> sections,
) => {
  for (final row in sections)
    row.name: (selected: row.importable && row.selected, mode: row.defaultMode),
};

/// What `apply` writes: each ticked, importable section with its mode. A row
/// that is unticked, disabled or on `skip` is left out, so it is never touched.
Map<SectionName, ImportMode> importPlan(
  List<BackupSectionPreview> sections,
  Map<String, ImportChoice> choices,
) => {
  for (final row in sections)
    if (row.section case final section?)
      if (choices[row.name] case (selected: true, :final mode)
          when row.importable &&
              mode != ImportMode.skip &&
              row.modes.contains(mode))
        section: mode,
};

/// Whether the default mode changes nothing.
bool isUnchanged(BackupDiff diff) => switch (diff) {
  BackupDiffFields(:final fields) => fields.isEmpty,
  BackupDiffKeyed(:final counts) =>
    counts.added + counts.changed + counts.removed == 0,
};

/// A size for people: `512 B`, `1.5 KB`, `12.0 MB`.
String formatBytes(int bytes) => switch (bytes) {
  < 1024 => '$bytes B',
  < 1024 * 1024 => '${(bytes / 1024).toStringAsFixed(1)} KB',
  _ => '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB',
};

/// Holds the saves of the window's layout; the result lets them go, with
/// whether an import wrote the layout.
typedef HoldLayout = void Function({required bool imported}) Function();

/// The five backup commands.
final class BackupActions {
  /// The commands of [_engine]. An import that writes the layout runs under
  /// [_hold]; null when the window keeps no layout.
  const BackupActions(this._engine, this._hold);

  final EngineWindow _engine;
  final HoldLayout? _hold;

  Future<T> _send<T extends BackupReply>(BackupCommand command) async {
    final reply = BackupReply.fromJson(await _engine.backup(command.toJson()));
    return reply is T
        ? reply
        : throw StateError('backup ${command.type}: unexpected $reply');
  }

  /// What can be exported.
  Future<List<BackupSectionInfo>> inventory() async =>
      (await _send<BackupInventory>(const BackupCommand.inventory())).sections;

  /// Writes [sections] to [path].
  Future<BackupExported> export(
    List<SectionName> sections,
    String path, {
    required bool includeDownloaded,
  }) => _send(
    BackupCommand.export(
      sections: sections,
      path: path,
      includeDownloadedResponses: includeDownloaded,
    ),
  );

  /// Reads the archive at [path] without changing anything.
  Future<BackupPreview> preview(String path) =>
      _send(BackupCommand.preview(path));

  /// Imports [plan] from the archive the preview [token] stands for.
  ///
  /// This window saves its layout after every change. Unheld, such a save
  /// could land on top of the layout that was just imported.
  Future<BackupApplied> apply(
    String token,
    Map<SectionName, ImportMode> plan,
  ) async {
    final writesLayout =
        (plan[SectionName.workspace] ?? ImportMode.skip) != ImportMode.skip;
    final release = writesLayout ? _hold?.call() : null;
    var imported = false;
    try {
      final reply = await _send<BackupApplied>(
        BackupCommand.apply(token, plan),
      );
      imported = reply.sections.any(
        (row) => row.section == SectionName.workspace,
      );
      return reply;
    } finally {
      release?.call(imported: imported);
    }
  }

  /// Drops a preview. A stale token is no error.
  Future<void> discard(String token) => _send(BackupCommand.discard(token));
}
