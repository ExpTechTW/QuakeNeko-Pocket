import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/model/backup.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/features/settings/domain/backup_plan.dart';

import '../../../core/engine/fake_engine_hub.dart';

BackupSectionInfo _info(
  SectionName section, {
  bool defaultExport = true,
  bool readOnly = false,
}) => BackupSectionInfo(
  section: section,
  summary: const BackupSummary.empty(),
  bytes: 10,
  items: null,
  defaultExport: defaultExport,
  readOnly: readOnly,
);

BackupSectionPreview _row(
  String name, [
  Map<String, Object?> extra = const {},
]) => BackupSectionPreview.fromJson({
  'section': name,
  'known': true,
  'summary': {'kind': 'empty'},
  'bytes': 10,
  'modes': ['overwrite', 'skip'],
  'default_mode': 'overwrite',
  'problems': <Object?>[],
  'diff': {
    'fields': ['theme'],
  },
  'importable': true,
  'selected': true,
  ...extra,
});

const _stale =
    'the preview was discarded or has expired; preview the file again';

void main() {
  test('names a command\'s error by the code it starts with', () {
    BackupFailure of(String message) =>
        backupFailure(EngineCommandException(message));
    expect(of('not_an_archive: format is "x"'), (
      code: BackupProblemCode.notAnArchive,
      expired: false,
      detail: 'format is "x"',
    ));
    expect(of('too_large: over 256 MiB').code, BackupProblemCode.tooLarge);
    expect(of(_stale).expired, isTrue);
    for (final text in ['disk: permission denied', '/tmp/x.gz: no such file']) {
      expect(of(text), (code: null, expired: false, detail: text));
    }
  });

  test('ticks what the engine says, and never a section it cannot write', () {
    final sections = [
      _info(SectionName.general),
      _info(SectionName.map, readOnly: true),
      _info(SectionName.window, defaultExport: false),
      _info(SectionName.responses, defaultExport: false),
      _info(SectionName.workspace),
    ];
    final ticks = defaultExportTicks(sections);
    expect(ticks, {SectionName.general, SectionName.workspace});
    expect(
      exportSections(sections, {
        SectionName.responses,
        SectionName.map,
        ...ticks,
      }),
      [SectionName.general, SectionName.responses, SectionName.workspace],
    );
  });

  test('plans only the ticked, importable sections, each with its mode', () {
    final sections = [
      _row('general'),
      _row('sources', {
        'modes': ['merge', 'overwrite', 'skip'],
        'default_mode': 'merge',
        'diff': {'added': 1, 'changed': 0, 'removed': 0, 'unchanged': 3},
      }),
      _row('map', {
        'selected': false,
        'diff': {'fields': <Object?>[]},
      }),
      _row('monitor', {'importable': false, 'selected': false}),
      _row('future', {
        'known': false,
        'modes': <Object?>[],
        'default_mode': 'skip',
        'importable': false,
        'selected': false,
      }),
    ];
    final choices = defaultImportChoices(sections);
    expect(choices, {
      'general': (selected: true, mode: ImportMode.overwrite),
      'sources': (selected: true, mode: ImportMode.merge),
      'map': (selected: false, mode: ImportMode.overwrite),
      'monitor': (selected: false, mode: ImportMode.overwrite),
      'future': (selected: false, mode: ImportMode.skip),
    });
    expect(importPlan(sections, choices), {
      SectionName.general: ImportMode.overwrite,
      SectionName.sources: ImportMode.merge,
    });
    // An unticked row, one on skip and a disabled one stay out whatever their
    // choice, and so does a mode the section does not allow.
    expect(
      importPlan(sections, {
        ...choices,
        'general': (selected: false, mode: ImportMode.overwrite),
        'sources': (selected: true, mode: ImportMode.skip),
        'map': (selected: true, mode: ImportMode.overwrite),
        'monitor': (selected: true, mode: ImportMode.overwrite),
      }),
      {SectionName.map: ImportMode.overwrite},
    );
    expect(
      importPlan(sections, {
        ...choices,
        'general': (selected: true, mode: ImportMode.merge),
      }),
      {SectionName.sources: ImportMode.merge},
    );
  });

  test('a diff that changes nothing', () {
    expect(isUnchanged(const BackupDiff.fields([])), isTrue);
    expect(isUnchanged(const BackupDiff.fields(['theme'])), isFalse);
    expect(
      isUnchanged(const BackupDiff.keyed(ImportCounts(unchanged: 3))),
      isTrue,
    );
    expect(
      isUnchanged(const BackupDiff.keyed(ImportCounts(removed: 1))),
      isFalse,
    );
  });

  test('writes sizes for people', () {
    expect(formatBytes(0), '0 B');
    expect(formatBytes(1023), '1023 B');
    expect(formatBytes(1536), '1.5 KB');
    expect(formatBytes(12 * 1024 * 1024), '12.0 MB');
  });

  test('an export is named by its minute in the display zone', () {
    // 2026-12-15T02:36:12Z.
    expect(
      archiveFileName(1797302172.9, 28800),
      'quakeneko-20261215-1036.json.gz',
    );
    expect(archiveFileName(1797302172, 0), 'quakeneko-20261215-0236.json.gz');
  });

  group('an import that writes the layout', () {
    late FakeEngineWindow engine;
    late List<String> events;
    late BackupActions actions;

    setUp(() {
      engine = FakeEngineWindow();
      events = [];
      engine.answers['backup_command'] = (Map<String, Object?> args) {
        final cmd = args['cmd']! as Map<String, Object?>;
        events.add('${cmd['type']}');
        if (cmd['token'] == 'stale') return EngineCommandException(_stale);
        return {
          'type': 'applied',
          'sections': [
            {'section': 'workspace', 'mode': 'overwrite', 'changed': 1},
          ],
          'restart_needed': false,
        };
      };
      actions = BackupActions(engine, () {
        events.add('hold');
        return ({required imported}) => events.add('release $imported');
      });
    });

    test('holds the layout until the reply', () async {
      await actions.apply('t', {
        SectionName.workspace: ImportMode.overwrite,
        SectionName.general: ImportMode.overwrite,
      });
      expect(events, ['hold', 'apply', 'release true']);
    });

    test('lets a waiting change be saved when it failed', () async {
      await expectLater(
        actions.apply('stale', {SectionName.workspace: ImportMode.overwrite}),
        throwsA(isA<EngineCommandException>()),
      );
      expect(events, ['hold', 'apply', 'release false']);
    });

    test('holds nothing without the layout in the plan', () async {
      await actions.apply('t', {
        SectionName.general: ImportMode.overwrite,
        SectionName.workspace: ImportMode.skip,
      });
      expect(events, ['apply']);
    });
  });

  test('a reply of another kind is an error', () {
    final engine = FakeEngineWindow()
      ..answers['backup_command'] = {'type': 'cancelled'};
    expect(BackupActions(engine, null).inventory(), throwsStateError);
  });
}
