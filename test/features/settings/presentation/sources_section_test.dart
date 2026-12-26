import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/engine_notice.dart';
import 'package:quakeneko_pocket/features/settings/domain/settings_section.dart';

import '../../../support/window_harness.dart';
import 'settings_harness.dart';

/// Not a secret of anybody: `.test` never resolves.
const _address = 'user:example@host.test:18000';

Map<String, Object?> _source(
  String id, {
  bool enabled = true,
  String endpoint = 'host.test:18000',
  String fdsn = '',
  String? name,
}) => {
  'id': id,
  'name': name ?? 'Source $id',
  'protocol': 'seedlink',
  'enabled': enabled,
  'auto_connect': true,
  'endpoint': endpoint,
  'fdsn': fdsn,
  'discover_taiwan': false,
  'filter': 'TW.*.*.BH?',
  'poll_secs': 10,
  'use_seedlink': true,
  'use_fdsn': fdsn.isNotEmpty,
  'streams': <String>[],
};

FakeWindow _window(List<Map<String, Object?>> sources) => FakeWindow(
  stored: {
    'sources': {'sources': sources},
  },
);

void main() {
  FakeWindow several() => _window([
    _source('a', fdsn: 'https://fdsn.test'),
    _source('b', endpoint: _address, name: _address),
    _source('c'),
    _source('off', enabled: false),
  ]);

  testSectionFits(SettingsSection.sources, prepare: several);

  group('the editor', () {
    testSectionFits(
      SettingsSection.sources,
      prepare: several,
      act: (tester, l10n) =>
          tapOn(tester, find.byIcon(Icons.edit_outlined).first),
    );
  });

  testWidgets('no source is on: it says so', (tester) async {
    final l10n = await pumpSettings(
      tester,
      _window([_source('off', enabled: false)]),
      section: SettingsSection.sources,
    );
    expect(find.text(l10n.sourcesNoneEnabled), findsOneWidget);
  });

  testWidgets('no password is on the page', (tester) async {
    final window = several();
    await pumpSettings(tester, window, section: SettingsSection.sources);
    window.engine.addNotice(
      const EngineNotice(
        type: 'sources',
        data: {
          'sources': [
            {
              'id': 'b',
              'name': 'b',
              'protocol': 'seedlink',
              'endpoint': _address,
              'phase': 'error',
              'detail': 'connect $_address: refused',
              'channels': 0,
            },
          ],
        },
      ),
    );
    await tester.pumpAndSettle();
    expect(find.textContaining('example@'), findsNothing);
    expect(find.text('connect ****@host.test:18000: refused'), findsOneWidget);

    await tapOn(tester, find.byIcon(Icons.edit_outlined).at(1));
    TextField field(String text) => tester.widget(
      find.byWidgetPredicate(
        (widget) => widget is TextField && widget.controller!.text == text,
      ),
    );
    expect(field(_address).obscureText, isTrue);
    expect(field('****@host.test:18000').obscureText, isFalse);
    await tapOn(tester, find.byIcon(Icons.visibility_outlined));
    expect(field(_address).obscureText, isFalse);
  });

  testWidgets('a source is turned off and a transport switched', (
    tester,
  ) async {
    final window = several();
    await pumpSettings(tester, window, section: SettingsSection.sources);
    Object? sent(String key) =>
        (configCommands(window, 'source_upsert').last['source']!
            as Map<String, Object?>)[key];

    await tapOn(tester, find.byIcon(Icons.remove).first);
    expect((sent('id'), sent('enabled')), ('a', false));
    await tapOn(tester, find.text('SeedLink').first);
    expect((sent('use_seedlink'), sent('use_fdsn')), (false, true));
  });

  testWidgets('a drag becomes one move', (tester) async {
    final window = several();
    await pumpSettings(
      tester,
      window,
      section: SettingsSection.sources,
      size: const Size(1194, 834),
    );
    final handles = find.byIcon(Icons.drag_indicator);
    final from = tester.getCenter(handles.at(2));
    final gesture = await tester.startGesture(from);
    await tester.pump();
    for (var i = 0; i < 20; i++) {
      await gesture.moveBy(
        Offset(0, (tester.getCenter(handles.first).dy - from.dy - 30) / 20),
      );
      await tester.pump(const Duration(milliseconds: 20));
    }
    await gesture.up();
    await tester.pumpAndSettle();
    final moves = configCommands(window, 'source_move');
    expect(moves, hasLength(1));
    expect((moves.single['id'], moves.single['before']), ('c', 'a'));
  });

  testWidgets('a preset is added, and a refusal is told without a password', (
    tester,
  ) async {
    final window = several();
    final l10n = await pumpSettings(
      tester,
      window,
      section: SettingsSection.sources,
    );
    await tapOn(tester, find.text('Raspberry Shake'));
    expect(configCommands(window, 'source_upsert'), hasLength(1));

    window.engine.answers['config_command'] = const EngineCommandException(
      'bad address $_address',
    );
    await tapOn(tester, find.text(l10n.sourcesApply));
    expect(
      find.text(l10n.eventError(text: 'bad address ****@host.test:18000')),
      findsOneWidget,
    );
  });

  testWidgets('a new source is saved once its test passes', (tester) async {
    final window = _window([]);
    final l10n = await pumpSettings(
      tester,
      window,
      section: SettingsSection.sources,
      size: const Size(1194, 834),
    );
    await tapOn(tester, find.text(l10n.sourcesAdd));
    window.engine.answers['test_source'] = {
      'ok': false,
      'protocol': 'seedlink',
      'endpoint': _address,
      'detail': 'no answer from $_address',
    };
    await tester.enterText(find.byType(TextField).at(1), _address);
    await tester.pump();
    // Typing it: nobody hides half a word.
    expect(
      tester.widget<TextField>(find.byType(TextField).at(1)).obscureText,
      isFalse,
    );
    await tapOn(tester, find.text(l10n.sourcesSaveItem));
    expect(find.text('no answer from ****@host.test:18000'), findsOneWidget);
    expect(configCommands(window, 'source_upsert'), isEmpty);

    window.engine.answers['test_source'] = {
      'ok': true,
      'protocol': 'seedlink',
      'endpoint': _address,
      'detail': '3 stations',
    };
    await tapOn(tester, find.text(l10n.sourcesTest));
    expect(find.text('3 stations'), findsOneWidget);
    // Verified already: saving does not test again.
    window.engine.calls.clear();
    await tapOn(tester, find.text(l10n.sourcesSaveItem));
    expect(window.engine.lastArgs('test_source'), isNull);
    final saved =
        configCommands(window, 'source_upsert').single['source']!
            as Map<String, Object?>;
    expect(saved['endpoint'], _address);
    expect(saved['name'], '****@host.test:18000');
    expect(find.text(l10n.sourcesAdd), findsOneWidget);
  });

  testWidgets('back closes the editor, not the page', (tester) async {
    final l10n = await pumpSettings(
      tester,
      several(),
      section: SettingsSection.sources,
      size: const Size(320, 568),
    );
    await tapOn(tester, find.byIcon(Icons.edit_outlined).first);
    expect(find.text(l10n.sourcesEditTitle), findsOneWidget);
    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();
    expect(find.text(l10n.sourcesEditTitle), findsNothing);
    expect(find.text(l10n.sourcesAdd), findsOneWidget);
  });
}
