import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/engine_notice.dart';
import 'package:quakeneko_pocket/features/settings/domain/settings_section.dart';
import 'package:quakeneko_pocket/shared/files/file_intake.dart';

import '../../../support/fake_native_files.dart';
import '../../../support/window_harness.dart';
import 'fake_settings_files.dart';
import 'settings_harness.dart';

Map<String, Object?> _summary({
  int epochs = 2,
  int temporary = 1,
  List<String> errors = const [],
}) => {
  'station_count': 2,
  'channel_count': 6,
  'epoch_count': epochs,
  'temporary_epoch_count': temporary,
  'last_import': {
    'files_scanned': 3,
    'added': 2,
    'replaced': 1,
    'errors': errors,
  },
};

Map<String, Object?> _epoch(String sta, {bool temporary = false}) => {
  'net': 'TW',
  'sta': sta,
  'loc': '',
  'cha': 'HHZ',
  'start_ms': 1577836800000,
  'start': 1577836800.0,
  'end': null,
  'format': 'StationXML',
  'source_file': 'a_long_file_name_of_a_station_inventory_$sta.xml',
  'temporary': temporary,
};

FakeWindow _window({Map<String, Object?>? summary}) {
  final window = FakeWindow();
  window.engine.answers
    ..['get_responses_summary'] = summary ?? _summary()
    ..['query_responses'] = [_epoch('NACB'), _epoch('YULB')]
    ..['query_temporary_responses'] = [_epoch('TATO', temporary: true)];
  return window;
}

void main() {
  final files = FakeSettingsFiles();
  setUp(
    () => files
      ..responses = const []
      ..failure = null,
  );

  testSectionFits(
    SettingsSection.responses,
    prepare: () =>
        _window(summary: _summary(errors: ['a.xml: not a response'])),
    act: (tester, l10n) async {
      await tester.pump(const Duration(milliseconds: 200));
      await tester.pumpAndSettle();
      expect(find.text('TW.NACB.--.HHZ'), findsOneWidget);
    },
  );

  Future<dynamic> show(WidgetTester tester, FakeWindow window) async {
    final l10n = await pumpSettings(
      tester,
      window,
      section: SettingsSection.responses,
      size: const Size(1194, 834),
      providers: [files.provider],
    );
    await tester.pump(const Duration(milliseconds: 200));
    await tester.pumpAndSettle();
    return l10n;
  }

  testWidgets('files are imported, and a closed picker imports nothing', (
    tester,
  ) async {
    final window = _window();
    window.engine.answers['import_response_files'] = _summary();
    final l10n = await pumpSettings(
      tester,
      window,
      section: SettingsSection.responses,
      providers: [files.provider],
    );
    await tapOn(tester, find.text(l10n.responsesImport));
    expect(window.engine.lastArgs('import_response_files'), isNull);

    files.responses = ['/tmp/RESP.TW'];
    await tapOn(tester, find.text(l10n.responsesImport));
    expect(window.engine.lastArgs('import_response_files'), {
      'paths': ['/tmp/RESP.TW'],
    });
    // Lets the search it starts run out.
    await tester.pump(const Duration(milliseconds: 200));
  });

  testWidgets('a picker that does not open and a refusal are told', (
    tester,
  ) async {
    final window = _window();
    window.engine.answers['import_response_files'] =
        const EngineCommandException('disk full');
    files
      ..failure = Exception('no picker')
      ..responses = ['/tmp/RESP.TW'];
    final l10n = await pumpSettings(
      tester,
      window,
      section: SettingsSection.responses,
      providers: [files.provider],
    );
    await tapOn(tester, find.text(l10n.responsesImport));
    expect(find.textContaining('no picker'), findsOneWidget);

    files.failure = null;
    await tapOn(tester, find.text(l10n.responsesImport));
    expect(find.text('disk full'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 200));
  });

  Provider<FileIntake> intake() => Provider<FileIntake>(
    lazy: false,
    create: (_) => FileIntake(),
    dispose: (_, intake) => intake.dispose(),
  );

  testWidgets('a picked folder is imported whole', (tester) async {
    final native = FakeNativeFiles();
    final window = _window();
    window.engine.answers['import_response_files'] = _summary();
    final l10n = await pumpSettings(
      tester,
      window,
      section: SettingsSection.responses,
      providers: [files.provider, intake()],
    );
    // The user changes their mind.
    await tapOn(tester, find.text(l10n.responsesImportFolder));
    expect(window.engine.lastArgs('import_response_files'), isNull);

    native.picked = {
      'folder': '/nowhere/1',
      'paths': ['/nowhere/1/0/TW'],
      'unread': [
        {'name': 'late.xml', 'why': 'not downloaded'},
      ],
    };
    await tapOn(tester, find.text(l10n.responsesImportFolder));
    expect(window.engine.lastArgs('import_response_files'), {
      'paths': ['/nowhere/1/0/TW'],
    });
    expect(
      find.text(
        l10n.filesReadFailed(name: 'late.xml', error: 'not downloaded'),
      ),
      findsOneWidget,
    );

    window.engine.calls.clear();
    native.picked = PlatformException(code: 'too_much');
    await tapOn(tester, find.text(l10n.responsesImportFolder));
    expect(window.engine.lastArgs('import_response_files'), isNull);
    expect(
      find.text(l10n.intakeTooMuch(files: '5000', megabytes: '512')),
      findsOneWidget,
    );
    await tester.pump(const Duration(milliseconds: 200));
  });

  testWidgets('files dropped anywhere on the page are imported', (
    tester,
  ) async {
    final native = FakeNativeFiles();
    final window = _window();
    window.engine.answers['import_response_files'] = _summary();
    final l10n = await pumpSettings(
      tester,
      window,
      section: SettingsSection.responses,
      providers: [files.provider, intake()],
    );
    // The list of sections and the bar over it, too.
    for (final at in const [Offset(40, 380), Offset(420, 10)]) {
      expect(await native.drag(at), isTrue, reason: '$at');
    }
    await tester.pump();
    expect(find.text(l10n.responsesDropHint), findsOneWidget);
    final id = await native.drop(const Offset(420, 200));
    await native.received(id!, '/nowhere/2', ['/nowhere/2/0/a.mseed']);
    await tester.pumpAndSettle();
    // Not sorted first: the library's page takes them all, as the desktop's.
    expect(window.engine.lastArgs('classify_dropped_paths'), isNull);
    expect(window.engine.lastArgs('import_response_files'), {
      'paths': ['/nowhere/2/0/a.mseed'],
    });
    await tester.pump(const Duration(milliseconds: 200));
  });

  testWidgets('another section takes no files', (tester) async {
    final native = FakeNativeFiles();
    final l10n = await pumpSettings(
      tester,
      _window(),
      section: SettingsSection.display,
      providers: [files.provider, intake()],
    );
    expect(await native.drag(const Offset(420, 200)), isFalse);
    await tapOn(tester, find.text(l10n.settingsResponsesTab));
    expect(await native.drag(const Offset(420, 200)), isTrue);
    await tester.pump(const Duration(milliseconds: 200));
  });

  testWidgets('a search waits for a pause in the typing', (tester) async {
    final window = _window();
    await show(tester, window);
    window.engine.calls.clear();
    await tester.enterText(find.byType(TextField), 'N');
    await tester.pump(const Duration(milliseconds: 60));
    await tester.enterText(find.byType(TextField), 'NA');
    await tester.pump(const Duration(milliseconds: 60));
    expect(window.engine.lastArgs('query_responses'), isNull);
    await tester.pump(const Duration(milliseconds: 120));
    expect(window.engine.lastArgs('query_responses'), {
      'filter': 'NA',
      'limit': 80,
    });
    await tester.pumpAndSettle();
  });

  testWidgets('one epoch is deleted, all of them only after a second tap', (
    tester,
  ) async {
    final window = _window();
    await show(tester, window);
    await tapOn(tester, find.byIcon(Icons.delete_outline).last);
    expect(window.engine.lastArgs('delete_response_epoch'), {
      'net': 'TW',
      'sta': 'YULB',
      'loc': '',
      'cha': 'HHZ',
      'start_ms': 1577836800000,
    });

    await tapOn(tester, find.text('Clear'));
    expect(window.engine.lastArgs('clear_responses'), isNull);
    await tapOn(tester, find.text('Confirm clear'));
    expect(window.engine.lastArgs('clear_responses'), isNotNull);
  });

  testWidgets('a temporary epoch is saved or removed', (tester) async {
    final window = _window();
    window.engine.answers
      ..['save_temporary_response_epoch'] = _summary()
      ..['clear_temporary_responses'] = _summary();
    await show(tester, window);
    await tapOn(tester, find.text('Save'));
    expect(
      window.engine.lastArgs('save_temporary_response_epoch')?['sta'],
      'TATO',
    );
    await tapOn(tester, find.text('Remove all'));
    expect(window.engine.lastArgs('clear_temporary_responses'), isNotNull);
  });

  testWidgets('the lists follow a change made elsewhere', (tester) async {
    final window = _window();
    await show(tester, window);
    window.engine
      ..answers['query_responses'] = [_epoch('YULB')]
      ..addNotice(
        EngineNotice(
          type: 'responses',
          data: {'summary': _summary(epochs: 1, temporary: 0), 'revision': 9},
        ),
      );
    await tester.pumpAndSettle(const Duration(milliseconds: 200));
    expect(find.text('TW.NACB.--.HHZ'), findsNothing);
    expect(find.text('TW.TATO.--.HHZ'), findsNothing);
    expect(find.text('TW.YULB.--.HHZ'), findsOneWidget);
  });

  testWidgets('a library that cannot be read offers another try', (
    tester,
  ) async {
    final window = _window();
    window.engine.answers['get_responses_summary'] =
        const EngineCommandException('locked');
    final l10n = await pumpSettings(
      tester,
      window,
      section: SettingsSection.responses,
      providers: [files.provider],
    );
    expect(find.text(l10n.catalogRetry), findsOneWidget);
    window.engine.answers['get_responses_summary'] = _summary();
    await tapOn(tester, find.text(l10n.catalogRetry));
    await tester.pumpAndSettle(const Duration(milliseconds: 200));
    expect(find.text('TW.NACB.--.HHZ'), findsOneWidget);
  });
}
