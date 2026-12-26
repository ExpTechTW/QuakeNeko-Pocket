import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/features/settings/domain/settings_section.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

import '../../../support/window_harness.dart';
import 'fake_settings_files.dart';
import 'settings_harness.dart';

const _tall = Size(1194, 1600);

Map<String, Object?> _info(
  String section,
  Map<String, Object?> summary, {
  bool defaultExport = true,
  bool readOnly = false,
  Map<String, Object?>? downloaded,
}) => {
  'section': section,
  'summary': summary,
  'bytes': 2048,
  'items': null,
  'default_export': defaultExport,
  'read_only': readOnly,
  'downloaded': ?downloaded,
};

final Map<String, Object?> _inventory = {
  'type': 'inventory',
  'sections': [
    _info('general', {
      'kind': 'general',
      'locale': 'en',
      'timezone': 'utc',
      'theme': 'dark',
    }),
    _info('map', {'kind': 'newer_schema', 'schema': 9}, readOnly: true),
    _info(
      'responses',
      {'kind': 'responses', 'epochs': 3, 'imported': 2, 'downloaded': 1},
      defaultExport: false,
      downloaded: {'items': 1, 'bytes': 4096},
    ),
  ],
};

Map<String, Object?> _row(
  String section, {
  Map<String, Object?> diff = const {
    'fields': ['theme', 'locale'],
  },
  List<String> modes = const ['overwrite', 'skip'],
  List<Map<String, Object?>> problems = const [],
  bool known = true,
  bool importable = true,
  bool selected = true,
}) => {
  'section': section,
  'known': known,
  'summary': {'kind': 'empty'},
  'bytes': 10,
  'modes': modes,
  'default_mode': modes.firstOrNull ?? 'skip',
  'problems': problems,
  'diff': diff,
  'importable': importable,
  'selected': selected,
};

final Map<String, Object?> _preview = {
  'type': 'preview',
  'token': 't-1',
  'file': {
    'name': 'quakeneko-20261215-1036.json.gz',
    'version': 1,
    'app_version': '26.3',
    'created': '2026-12-15T02:36:12Z',
  },
  'problems': [
    {
      'code': 'unknown_section',
      'severity': 'warning',
      'message': 'section "future" is not known',
    },
  ],
  'sections': [
    _row('general'),
    _row(
      'sources',
      modes: ['merge', 'overwrite', 'skip'],
      diff: {'added': 2, 'changed': 1, 'removed': 0, 'unchanged': 3},
    ),
    _row('map', diff: {'fields': <Object?>[]}, selected: false),
    _row(
      'monitor',
      importable: false,
      selected: false,
      problems: [
        {
          'code': 'invalid_value',
          'severity': 'error',
          'path': 'step_s',
          'message': 'out of range',
        },
      ],
    ),
    _row('future', known: false, modes: [], importable: false, selected: false),
  ],
};

/// A window whose backup commands answer; [answers] by command type.
FakeWindow _window([Map<String, Object?> answers = const {}]) {
  final window = FakeWindow();
  window.engine.answers['backup_command'] = (Map<String, Object?> args) {
    final cmd = args['cmd']! as Map<String, Object?>;
    final type = cmd['type']! as String;
    if (answers.containsKey(type)) return answers[type];
    return switch (type) {
      'inventory' => _inventory,
      'export' => {
        'type': 'exported',
        'path': cmd['path'],
        'bytes': 1536,
        'sections': cmd['sections'],
        'redacted': <Object?>[],
      },
      'preview' => _preview,
      'apply' => {
        'type': 'applied',
        'sections': [
          {'section': 'general', 'mode': 'overwrite', 'changed': 2},
        ],
        'restart_needed': true,
      },
      _ => {'type': 'discarded'},
    };
  };
  return window;
}

/// The backup commands of [type], in order.
List<Map<String, Object?>> _sent(FakeWindow window, String type) => [
  for (final (name, args) in window.engine.calls)
    if (name == 'backup_command')
      if (args['cmd'] case final Map<String, Object?> cmd
          when cmd['type'] == type)
        cmd,
];

void main() {
  final fits = FakeSettingsFiles()..archive = '/tmp/in.json.gz';
  testSectionFits(
    SettingsSection.backup,
    prepare: _window,
    providers: () => [fits.provider],
  );
  group('the preview', () {
    testSectionFits(
      SettingsSection.backup,
      prepare: _window,
      providers: () => [fits.provider],
      act: (tester, l10n) => tapOn(tester, find.text(l10n.backupImport)),
    );
  });

  late FakeSettingsFiles files;
  setUp(() => files = FakeSettingsFiles()..archive = '/tmp/in.json.gz');

  Future<AppLocalizations> show(WidgetTester tester, FakeWindow window) =>
      pumpSettings(
        tester,
        window,
        section: SettingsSection.backup,
        size: _tall,
        providers: [files.provider],
      );

  // The list of sections beside it has some of the same names.
  Finder inside(Finder finder) => find.descendant(
    of: find.byKey(const ValueKey(SettingsSection.backup)),
    matching: finder,
  );

  QnButton button(WidgetTester tester, String label) =>
      tester.widget<QnButton>(find.widgetWithText(QnButton, label));

  testWidgets('exports what is ticked and shares the file', (tester) async {
    final window = _window({
      'export': {
        'type': 'exported',
        'path': '/tmp/export/x.json.gz',
        'bytes': 1536,
        'sections': ['general'],
        'redacted': ['src-1'],
      },
    });
    final l10n = await show(tester, window);
    await tapOn(tester, inside(find.text(l10n.backupSectionResponses)));
    await tapOn(tester, find.text(l10n.backupIncludeDownloaded));
    await tapOn(tester, find.text(l10n.backupExport));
    final cmd = _sent(window, 'export').single;
    expect(cmd['sections'], ['general', 'responses']);
    expect(cmd['include_downloaded_responses'], isTrue);
    expect(
      cmd['path'],
      matches(RegExp(r'^/tmp/export/quakeneko-\d{8}-\d{4}\.json\.gz$')),
    );
    expect(files.shared, ['/tmp/export/x.json.gz']);
    expect(find.textContaining('1.5 KB'), findsOneWidget);
    expect(find.text(l10n.backupRedacted(ids: 'src-1')), findsOneWidget);
  });

  testWidgets('a share the user closed says nothing', (tester) async {
    files.taken = false;
    final window = _window();
    final l10n = await show(tester, window);
    await tapOn(tester, find.text(l10n.backupExport));
    expect(files.shared, hasLength(1));
    expect(find.textContaining('1.5 KB'), findsNothing);
    expect(find.byType(QnFieldNote), findsNothing);
  });

  testWidgets('nothing ticked: the export is off and says why', (tester) async {
    final window = _window();
    final l10n = await show(tester, window);
    await tapOn(tester, inside(find.text(l10n.backupSectionGeneral)));
    expect(button(tester, l10n.backupExport).onPressed, isNull);
    await tester.longPress(find.text(l10n.backupExport));
    await tester.pumpAndSettle();
    expect(find.text(l10n.settingsBackupNothingTicked), findsOneWidget);
  });

  testWidgets('a list that cannot be read says so and tries again', (
    tester,
  ) async {
    var broken = true;
    final window = _window();
    window.engine.answers['backup_command'] = (Map<String, Object?> args) =>
        broken ? const EngineCommandException('disk: gone') : _inventory;
    final l10n = await show(tester, window);
    expect(find.text(l10n.backupFailed(detail: 'disk: gone')), findsOneWidget);
    broken = false;
    await tapOn(tester, find.text(l10n.catalogRetry));
    expect(inside(find.text(l10n.backupSectionGeneral)), findsOneWidget);
  });

  testWidgets('a change of the settings reads the list again', (tester) async {
    final window = _window();
    await show(tester, window);
    final before = _sent(window, 'inventory').length;
    window.settings.put('general', {'theme': 'light'});
    await tester.pumpAndSettle();
    expect(_sent(window, 'inventory'), hasLength(before + 1));
  });

  testWidgets('a preview shows what would change, and applies the choices', (
    tester,
  ) async {
    final window = _window();
    final l10n = await show(tester, window);
    await tapOn(tester, find.text(l10n.backupImport));
    expect(_sent(window, 'preview').single['path'], '/tmp/in.json.gz');
    expect(find.text('+2'), findsOneWidget);
    expect(find.text('~1'), findsOneWidget);
    expect(find.text(l10n.backupNoChange), findsOneWidget);
    expect(find.text(l10n.backupWhyUnknown), findsOneWidget);
    expect(
      find.text(l10n.backupWhyError(reason: l10n.backupProblemInvalidValue)),
      findsOneWidget,
    );
    expect(find.textContaining('· step_s — out of range'), findsOneWidget);
    // The other mode of the sources: the counts are the default mode's.
    await tapOn(tester, find.text(l10n.backupModeOverwrite).at(1));
    expect(
      find.text(l10n.backupChangesFor(mode: l10n.backupModeMerge)),
      findsOneWidget,
    );
    await tapOn(tester, find.text(l10n.backupApply(n: '2')));
    expect(_sent(window, 'apply').single, {
      'type': 'apply',
      'token': 't-1',
      'plan': {'general': 'overwrite', 'sources': 'overwrite'},
    });
    expect(find.text(l10n.backupApplied(n: '1')), findsOneWidget);
    expect(find.text(l10n.backupRestartNeeded), findsOneWidget);
    expect(find.text(l10n.backupExport), findsOneWidget);
    // Applied, so there is nothing left to drop.
    await tester.pumpWidget(const SizedBox());
    expect(_sent(window, 'discard'), isEmpty);
  });

  testWidgets('no file chosen leaves the page as it is', (tester) async {
    files.archive = null;
    final window = _window();
    final l10n = await show(tester, window);
    await tapOn(tester, find.text(l10n.backupImport));
    expect(_sent(window, 'preview'), isEmpty);
    expect(find.text(l10n.backupExport), findsOneWidget);
  });

  testWidgets('a file that is no archive says what it is', (tester) async {
    final window = _window({
      'preview': const EngineCommandException('not_an_archive: format is "x"'),
    });
    final l10n = await show(tester, window);
    await tapOn(tester, find.text(l10n.backupImport));
    expect(find.text(l10n.backupProblemNotAnArchive), findsOneWidget);
    expect(find.text('format is "x"'), findsOneWidget);
    await tapOn(tester, find.widgetWithIcon(QnButton, Icons.close));
    expect(find.text(l10n.backupProblemNotAnArchive), findsNothing);
  });

  testWidgets('an expired preview closes', (tester) async {
    final window = _window({
      'apply': const EngineCommandException(
        'the preview was discarded or has expired; preview the file again',
      ),
    });
    final l10n = await show(tester, window);
    await tapOn(tester, find.text(l10n.backupImport));
    await tapOn(tester, find.text(l10n.backupApply(n: '2')));
    expect(find.text(l10n.backupExpired), findsOneWidget);
    expect(find.text(l10n.backupImport), findsOneWidget);
  });

  testWidgets('back and leaving both drop the preview', (tester) async {
    final window = _window();
    final l10n = await show(tester, window);
    await tapOn(tester, find.text(l10n.backupImport));
    await tapOn(tester, find.byIcon(Icons.arrow_back));
    expect(_sent(window, 'discard').single['token'], 't-1');
    expect(find.text(l10n.backupImport), findsOneWidget);
    await tapOn(tester, find.text(l10n.backupImport));
    await tapOn(tester, find.text(l10n.settingsCatTime));
    expect(_sent(window, 'discard'), hasLength(2));
  });
}
