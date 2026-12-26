/// Settings export, preview and import (`backup_command`).
library;

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/spectro.dart';
import 'package:quakeneko_pocket/core/engine/model/wire.dart';

part 'backup.freezed.dart';

/// How a section of an archive is imported.
enum ImportMode implements WireEnum {
  /// Replace the section.
  overwrite('overwrite'),

  /// Add to it.
  merge('merge'),

  /// Leave it. Also what an unknown mode reads as: importing something the
  /// page cannot name is not a default.
  skip('skip');

  const ImportMode(this.wire);

  @override
  final String wire;
}

/// Whether a problem stops the import.
enum ProblemSeverity implements WireEnum {
  /// Disables the section.
  error('error'),

  /// Does not.
  warning('warning');

  const ProblemSeverity(this.wire);

  @override
  final String wire;
}

/// What is wrong with an archive or a section of it.
enum BackupProblemCode implements WireEnum {
  /// Neither gzip nor JSON.
  notGzipOrJson('not_gzip_or_json'),

  /// The gzip stream is damaged.
  corruptGzip('corrupt_gzip'),

  /// The JSON does not parse.
  invalidJson('invalid_json'),

  /// JSON, but not a settings archive.
  notAnArchive('not_an_archive'),

  /// An archive version this build does not read.
  unsupportedVersion('unsupported_version'),

  /// Larger than the engine reads.
  tooLarge('too_large'),

  /// A field is missing.
  missingField('missing_field'),

  /// The section was written by a newer build.
  newerSchema('newer_schema'),

  /// The section does not read.
  invalidSection('invalid_section'),

  /// A value breaks a rule.
  invalidValue('invalid_value'),

  /// A key is there twice.
  duplicateKey('duplicate_key'),

  /// A section this build does not know. A warning.
  unknownSection('unknown_section'),

  /// A reference to something not there was dropped. A warning.
  droppedReference('dropped_reference'),

  /// Takes effect at the next launch. A warning.
  appliesOnRestart('applies_on_restart'),

  /// A code this build has no sentence for; the message still says it.
  unknown('');

  const BackupProblemCode(this.wire);

  @override
  final String wire;
}

/// A problem of a settings archive.
@wireModel
abstract class BackupProblem with _$BackupProblem {
  /// [path] is inside the section's data, such as `sources[2].poll_secs`.
  /// [message] is the engine's text.
  const factory BackupProblem({
    required BackupProblemCode code,
    required ProblemSeverity severity,
    String? section,
    String? path,
    required String message,
  }) = _BackupProblem;

  /// Reads one problem.
  factory BackupProblem.fromJson(Object? json) {
    final wire = Wire(json);
    return BackupProblem(
      code: wire.choice(
        'code',
        BackupProblemCode.values,
        BackupProblemCode.unknown,
      ),
      severity: wire.choice(
        'severity',
        ProblemSeverity.values,
        ProblemSeverity.error,
      ),
      section: wire.textOrNull('section'),
      path: wire.textOrNull('path'),
      message: wire.text('message'),
    );
  }
}

/// What a section holds: counts, names and setting values, never a sentence.
/// The page words it through `backup.summary.<kind>`.
@wireModel
sealed class BackupSummary with _$BackupSummary {
  /// Language, time zone and theme.
  const factory BackupSummary.general({
    required LocaleSetting locale,
    required TimezoneSetting timezone,
    required ThemeSetting theme,
  }) = BackupSummaryGeneral;

  /// A custom NTP server.
  const factory BackupSummary.ntpServer({required String host}) =
      BackupSummaryNtpServer;

  /// The built-in NTP server.
  const factory BackupSummary.ntpBuiltIn() = BackupSummaryNtpBuiltIn;

  /// The source names, in order.
  const factory BackupSummary.sources({
    required int count,
    required List<String> names,
  }) = BackupSummarySources;

  /// Counts of pinned channels.
  const factory BackupSummary.subscriptions({
    required int pinned,
    required int unpinned,
  }) = BackupSummarySubscriptions;

  /// The history selection's size and the picker mode.
  const factory BackupSummary.stations({
    required int historyStations,
    required PickerMode picker,
  }) = BackupSummaryStations;

  /// The monitor's numbers.
  const factory BackupSummary.monitor({
    required double stepS,
    required double windowS,
    required double notifyMagnitude,
  }) = BackupSummaryMonitor;

  /// The velocity model's id.
  const factory BackupSummary.locate({
    required String model,
    required bool stationTerms,
  }) = BackupSummaryLocate;

  /// The display settings worth naming.
  const factory BackupSummary.display({
    required Density density,
    required PickDisplay pickDisplay,
    required SpectroPalette palette,
    required double spectroWindowS,
  }) = BackupSummaryDisplay;

  /// How many channels have overrides.
  const factory BackupSummary.channelPrefs({required int channels}) =
      BackupSummaryChannelPrefs;

  /// The base map.
  const factory BackupSummary.map({required MapBase base}) = BackupSummaryMap;

  /// How many keys are changed.
  const factory BackupSummary.keybindings({required int overrides}) =
      BackupSummaryKeybindings;

  /// How many wave rows the layout has.
  const factory BackupSummary.workspace({required int rows}) =
      BackupSummaryWorkspace;

  /// How many windows have a geometry.
  const factory BackupSummary.window({required int windows}) =
      BackupSummaryWindow;

  /// Response epochs. [stations] counts the `NET.STA` they cover.
  const factory BackupSummary.responses({
    required int epochs,
    required int imported,
    required int downloaded,
    required int stations,
  }) = BackupSummaryResponses;

  /// Written by a newer build.
  const factory BackupSummary.newerSchema({required int schema}) =
      BackupSummaryNewerSchema;

  /// An unknown section, or data that cannot be read.
  const factory BackupSummary.empty() = BackupSummaryEmpty;

  /// Reads one summary; a kind this build does not know is empty.
  factory BackupSummary.fromJson(Object? json) {
    final wire = Wire(json);
    return switch (wire['kind']) {
      'general' => BackupSummary.general(
        locale: wire.choice('locale', LocaleSetting.values, LocaleSetting.zhTw),
        timezone: wire.choice(
          'timezone',
          TimezoneSetting.values,
          TimezoneSetting.taipei,
        ),
        theme: wire.choice('theme', ThemeSetting.values, ThemeSetting.dark),
      ),
      'ntp_server' => BackupSummary.ntpServer(host: wire.text('host')),
      'ntp_built_in' => const BackupSummary.ntpBuiltIn(),
      'sources' => BackupSummary.sources(
        count: wire.integer('count'),
        names: wire.texts('names'),
      ),
      'subscriptions' => BackupSummary.subscriptions(
        pinned: wire.integer('pinned'),
        unpinned: wire.integer('unpinned'),
      ),
      'stations' => BackupSummary.stations(
        historyStations: wire.integer('history_stations'),
        picker: wire.choice('picker', PickerMode.values, PickerMode.map),
      ),
      'monitor' => BackupSummary.monitor(
        stepS: wire.number('step_s'),
        windowS: wire.number('window_s'),
        notifyMagnitude: wire.number('notify_magnitude'),
      ),
      'locate' => BackupSummary.locate(
        model: wire.text('model'),
        stationTerms: wire.flag('station_terms'),
      ),
      'display' => BackupSummary.display(
        density: wire.choice('density', Density.values, Density.compact),
        pickDisplay: wire.choice(
          'pick_display',
          PickDisplay.values,
          PickDisplay.all,
        ),
        palette: wire.choice(
          'palette',
          SpectroPalette.values,
          SpectroPalette.inferno,
        ),
        spectroWindowS: wire.number('spectro_window_s', defaultSpectroWindowS),
      ),
      'channel_prefs' => BackupSummary.channelPrefs(
        channels: wire.integer('channels'),
      ),
      'map' => BackupSummary.map(
        base: wire.choice('base', MapBase.values, MapBase.standard),
      ),
      'keybindings' => BackupSummary.keybindings(
        overrides: wire.integer('overrides'),
      ),
      'workspace' => BackupSummary.workspace(rows: wire.integer('rows')),
      'window' => BackupSummary.window(windows: wire.integer('windows')),
      'responses' => BackupSummary.responses(
        epochs: wire.integer('epochs'),
        imported: wire.integer('imported'),
        downloaded: wire.integer('downloaded'),
        stations: wire.integer('stations'),
      ),
      'newer_schema' => BackupSummary.newerSchema(
        schema: wire.integer('schema'),
      ),
      _ => const BackupSummary.empty(),
    };
  }
}

/// What "include downloaded responses" adds.
@wireModel
abstract class DownloadedInfo with _$DownloadedInfo {
  /// Epochs and their size.
  const factory DownloadedInfo({required int items, required int bytes}) =
      _DownloadedInfo;

  /// Reads the two counts.
  factory DownloadedInfo.fromJson(Object? json) {
    final wire = Wire(json);
    return DownloadedInfo(
      items: wire.integer('items'),
      bytes: wire.integer('bytes'),
    );
  }
}

/// One section of the export page.
@wireModel
abstract class BackupSectionInfo with _$BackupSectionInfo {
  /// [bytes] is the size of what a plain export writes. [items] counts keyed
  /// entries, null when the section has none. [readOnly]: stored by a newer
  /// build, so it can be neither exported nor imported. [downloaded] is for
  /// `responses` only.
  const factory BackupSectionInfo({
    required SectionName section,
    required BackupSummary summary,
    required int bytes,
    required int? items,
    required bool defaultExport,
    required bool readOnly,
    DownloadedInfo? downloaded,
  }) = _BackupSectionInfo;

  /// Reads one section, null when this build does not know it.
  static BackupSectionInfo? tryParse(Object? json) {
    final wire = Wire(json);
    final section = wireEnumOrNull(SectionName.values, wire['section']);
    if (section == null) return null;
    return BackupSectionInfo(
      section: section,
      summary: BackupSummary.fromJson(wire['summary']),
      bytes: wire.integer('bytes'),
      items: wire.integerOrNull('items'),
      defaultExport: wire.flag('default_export'),
      readOnly: wire.flag('read_only'),
      downloaded: wire.object('downloaded', DownloadedInfo.fromJson),
    );
  }
}

/// Counts of what an import changes.
@wireModel
abstract class ImportCounts with _$ImportCounts {
  /// Per key.
  const factory ImportCounts({
    @Default(0) int added,
    @Default(0) int changed,
    @Default(0) int removed,
    @Default(0) int unchanged,
  }) = _ImportCounts;

  /// Reads the counts from the object that carries them.
  factory ImportCounts.fromJson(Object? json) {
    final wire = Wire(json);
    return ImportCounts(
      added: wire.integer('added'),
      changed: wire.integer('changed'),
      removed: wire.integer('removed'),
      unchanged: wire.integer('unchanged'),
    );
  }
}

/// What the default mode would change.
@wireModel
sealed class BackupDiff with _$BackupDiff {
  /// Per key.
  const factory BackupDiff.keyed(ImportCounts counts) = BackupDiffKeyed;

  /// The names of the changed fields.
  const factory BackupDiff.fields(List<String> fields) = BackupDiffFields;

  /// A `fields` list means the second form.
  factory BackupDiff.fromJson(Object? json) {
    final wire = Wire(json);
    return wire['fields'] is List
        ? BackupDiff.fields(wire.texts('fields'))
        : BackupDiff.keyed(ImportCounts.fromJson(json));
  }
}

/// One section of a preview.
@wireModel
abstract class BackupSectionPreview with _$BackupSectionPreview {
  /// [name] is as in the file; [section] is null when this build does not know
  /// it. [modes] are the allowed ones, default first. [importable]: known and
  /// without an error. [selected]: importable, and the default mode changes
  /// something.
  const factory BackupSectionPreview({
    required String name,
    required SectionName? section,
    required bool known,
    required BackupSummary summary,
    required int bytes,
    required List<ImportMode> modes,
    required ImportMode defaultMode,
    required List<BackupProblem> problems,
    required BackupDiff diff,
    required bool importable,
    required bool selected,
  }) = _BackupSectionPreview;

  /// Reads one section.
  factory BackupSectionPreview.fromJson(Object? json) {
    final wire = Wire(json);
    return BackupSectionPreview(
      name: wire.text('section'),
      section: wireEnumOrNull(SectionName.values, wire['section']),
      known: wire.flag('known'),
      summary: BackupSummary.fromJson(wire['summary']),
      bytes: wire.integer('bytes'),
      modes: List.unmodifiable([
        for (final mode in wire.texts('modes'))
          ?wireEnumOrNull(ImportMode.values, mode),
      ]),
      defaultMode: wire.choice(
        'default_mode',
        ImportMode.values,
        ImportMode.skip,
      ),
      problems: wire.objects('problems', BackupProblem.fromJson),
      diff: BackupDiff.fromJson(wire['diff']),
      importable: wire.flag('importable'),
      selected: wire.flag('selected'),
    );
  }
}

/// One section that was imported.
@wireModel
abstract class BackupAppliedSection with _$BackupAppliedSection {
  /// [problems] are warnings found while validating again.
  const factory BackupAppliedSection({
    required String name,
    required SectionName? section,
    required ImportMode mode,
    required ImportCounts counts,
    required List<BackupProblem> problems,
  }) = _BackupAppliedSection;

  /// Reads one section; the counts are flat beside its name.
  factory BackupAppliedSection.fromJson(Object? json) {
    final wire = Wire(json);
    return BackupAppliedSection(
      name: wire.text('section'),
      section: wireEnumOrNull(SectionName.values, wire['section']),
      mode: wire.choice('mode', ImportMode.values, ImportMode.skip),
      counts: ImportCounts.fromJson(json),
      problems: wire.objects('problems', BackupProblem.fromJson),
    );
  }
}

/// The file a preview read.
@wireModel
abstract class BackupFile with _$BackupFile {
  /// [created] is the archive's own ISO text.
  const factory BackupFile({
    required String name,
    required int version,
    required String appVersion,
    required String created,
  }) = _BackupFile;

  /// Reads the header.
  factory BackupFile.fromJson(Object? json) {
    final wire = Wire(json);
    return BackupFile(
      name: wire.text('name'),
      version: wire.integer('version'),
      appVersion: wire.text('app_version'),
      created: wire.text('created'),
    );
  }
}

/// The answer to a [BackupCommand].
@wireModel
sealed class BackupReply with _$BackupReply {
  /// What can be exported.
  const factory BackupReply.inventory(List<BackupSectionInfo> sections) =
      BackupInventory;

  /// Written. [redacted] are the ids of sources whose URL userinfo was
  /// removed.
  const factory BackupReply.exported({
    required String path,
    required int bytes,
    required List<SectionName> sections,
    required List<String> redacted,
  }) = BackupExported;

  /// A file was read; [token] names it for `apply` and `discard`. [sections]
  /// is every section in the file, sorted by name.
  const factory BackupReply.preview({
    required String token,
    required BackupFile file,
    required List<BackupProblem> problems,
    required List<BackupSectionPreview> sections,
  }) = BackupPreview;

  /// Imported. [restartNeeded]: a setting that applies at launch changed.
  const factory BackupReply.applied({
    required List<BackupAppliedSection> sections,
    required bool restartNeeded,
  }) = BackupApplied;

  /// Nothing was chosen. Also what an unknown reply reads as: nothing changed.
  const factory BackupReply.cancelled() = BackupCancelled;

  /// The preview was dropped.
  const factory BackupReply.discarded() = BackupDiscarded;

  /// Reads one reply.
  factory BackupReply.fromJson(Object? json) {
    final wire = Wire(json);
    return switch (wire['type']) {
      'inventory' => BackupReply.inventory(
        List.unmodifiable(
          wire
              .objects('sections', BackupSectionInfo.tryParse)
              .whereType<BackupSectionInfo>(),
        ),
      ),
      'exported' => BackupReply.exported(
        path: wire.text('path'),
        bytes: wire.integer('bytes'),
        sections: List.unmodifiable([
          for (final name in wire.texts('sections'))
            ?wireEnumOrNull(SectionName.values, name),
        ]),
        redacted: wire.texts('redacted'),
      ),
      'preview' => BackupReply.preview(
        token: wire.text('token'),
        file: BackupFile.fromJson(wire['file']),
        problems: wire.objects('problems', BackupProblem.fromJson),
        sections: wire.objects('sections', BackupSectionPreview.fromJson),
      ),
      'applied' => BackupReply.applied(
        sections: wire.objects('sections', BackupAppliedSection.fromJson),
        restartNeeded: wire.flag('restart_needed'),
      ),
      'discarded' => const BackupReply.discarded(),
      _ => const BackupReply.cancelled(),
    };
  }
}
