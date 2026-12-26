import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/features/settings/domain/settings_section.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

import '../../../support/window_harness.dart';
import 'settings_harness.dart';

const _tall = Size(1194, 1400);

String _url(int id) => 'https://discord.com/api/webhooks/$id/not-a-real-token';

Map<String, Object?> _hook(int id, {String label = 'hook'}) => {
  'label': '$label $id',
  'url': _url(id),
  'enabled': true,
  'min_magnitude': 3.0,
};

FakeWindow _window(int hooks) => FakeWindow(
  stored: {
    'discord': {
      'webhooks': [for (var i = 1; i <= hooks; i++) _hook(i)],
    },
  },
);

/// The list of the last `set`, null when none was sent.
List<Object?>? _sent(FakeWindow window) {
  final sets = configCommands(window, 'set').where(
    (cmd) => (cmd['patch']! as Map<String, Object?>).containsKey('webhooks'),
  );
  return sets.isEmpty
      ? null
      : (sets.last['patch']! as Map<String, Object?>)['webhooks']
            as List<Object?>?;
}

/// The fields of the row at [index]: name, URL, threshold.
Finder _field(int index, int which) =>
    find.byType(TextField).at(index * 3 + which);

Future<void> _done(WidgetTester tester) async {
  await tester.testTextInput.receiveAction(TextInputAction.done);
  await tester.pumpAndSettle();
}

void main() {
  testSectionFits(SettingsSection.discord, prepare: () => _window(2));

  Future<AppLocalizations> show(WidgetTester tester, FakeWindow window) =>
      pumpSettings(
        tester,
        window,
        section: SettingsSection.discord,
        size: _tall,
      );

  testWidgets('no webhook: says so, and a new row is not sent until it has '
      'a URL', (tester) async {
    final window = _window(0);
    final l10n = await show(tester, window);
    expect(find.text(l10n.discordEmpty), findsOneWidget);
    await tapOn(tester, find.text(l10n.discordAdd));
    expect(find.text(l10n.discordEmpty), findsNothing);
    await tester.enterText(_field(0, 0), 'Net');
    await _done(tester);
    expect(_sent(window), isNull);
    await tester.enterText(_field(0, 1), ' ${_url(7)} ');
    await _done(tester);
    expect(_sent(window), [
      {'label': 'Net', 'url': _url(7), 'enabled': true, 'min_magnitude': 3.0},
    ]);
  });

  testWidgets('a URL is hidden until it is asked for, also while typed', (
    tester,
  ) async {
    await show(tester, _window(1));
    TextField url() => tester.widget<TextField>(_field(0, 1));
    expect(url().obscureText, isTrue);
    await tester.enterText(_field(0, 1), _url(2));
    await tester.pump();
    expect(url().obscureText, isTrue);
    expect(url().keyboardType, TextInputType.visiblePassword);
    await tapOn(tester, find.byIcon(Icons.visibility_outlined));
    expect(url().obscureText, isFalse);
    await tapOn(tester, find.byIcon(Icons.visibility_off_outlined));
    expect(url().obscureText, isTrue);
  });

  testWidgets('switching off and deleting save at once', (tester) async {
    final window = _window(2);
    final l10n = await show(tester, window);
    await tapOn(tester, find.text(l10n.discordEnabled).first);
    expect((_sent(window)!.first! as Map)['enabled'], isFalse);
    expect(_sent(window), hasLength(2));
    await tapOn(tester, find.byIcon(Icons.delete_outline).first);
    expect(_sent(window), [_hook(2)]);
  });

  testWidgets('what is typed is saved when the section goes away', (
    tester,
  ) async {
    final window = _window(1);
    await show(tester, window);
    await tester.enterText(_field(0, 0), 'renamed');
    await tester.pumpWidget(const SizedBox());
    await tester.pump();
    expect((_sent(window)!.single! as Map)['label'], 'renamed');
  });

  testWidgets('a threshold that is no number says so and is not sent', (
    tester,
  ) async {
    final window = _window(1);
    final l10n = await show(tester, window);
    await tester.enterText(_field(0, 2), 'big');
    await _done(tester);
    expect(
      find.textContaining(l10n.discordErrorMagnitude(min: '-5', max: '10')),
      findsOneWidget,
    );
    expect(_sent(window), isNull);
  });

  testWidgets('a refused URL stays as typed with the reason, the rest saves', (
    tester,
  ) async {
    final window = _window(2);
    final l10n = await show(tester, window);
    final store = window.engine.answers['config_command']! as Function;
    window.engine.answers['config_command'] = (Map<String, Object?> args) {
      final cmd = args['cmd']! as Map<String, Object?>;
      if (cmd['type'] == 'set' && '${cmd['patch']}'.contains('typo')) {
        throw const EngineCommandException(
          'invalid settings: discord.webhooks[0].url: not a webhook URL',
        );
      }
      return Function.apply(store, [args]);
    };
    await tester.enterText(_field(1, 0), 'second');
    await tester.enterText(_field(0, 1), 'typo');
    await _done(tester);
    expect(find.text(l10n.discordErrorUrl), findsOneWidget);
    expect(window.settings.section('discord')['webhooks'], [
      _hook(1),
      {..._hook(2), 'label': 'second'},
    ]);
    expect(tester.widget<TextField>(_field(0, 1)).controller!.text, 'typo');
  });

  testWidgets('another window\'s change is taken over', (tester) async {
    final window = _window(1);
    await show(tester, window);
    window.settings.put('discord', {
      'webhooks': [_hook(9, label: 'other')],
    });
    window.settings.notify();
    await tester.pumpAndSettle();
    expect(find.text('other 9'), findsOneWidget);
    expect(find.text('hook 1'), findsNothing);
    expect(_sent(window), isNull);
  });

  testWidgets('a test posts to the stored webhook and says how it went', (
    tester,
  ) async {
    final window = _window(2);
    final l10n = await show(tester, window);
    await tapOn(tester, find.text(l10n.discordTest).at(1));
    expect(configCommands(window, 'discord_test').single['index'], 1);
    expect(find.text(l10n.discordTestOk), findsOneWidget);
    // Another URL is another webhook: the answer no longer says anything.
    await tester.enterText(_field(1, 1), _url(5));
    await tester.pump();
    expect(find.text(l10n.discordTestOk), findsNothing);
  });

  testWidgets('a failed test shows the engine\'s words without the token', (
    tester,
  ) async {
    final window = _window(1);
    window.engine.answers['config_command'] = (Map<String, Object?> args) =>
        throw EngineCommandException('404 for ${_url(1)}');
    final l10n = await show(tester, window);
    await tapOn(tester, find.text(l10n.discordTest));
    final shown = tester.widget<Text>(find.textContaining('404 for')).data;
    expect(shown, isNot(contains('not-a-real-token')));
  });

  testWidgets('a full list says how many there may be', (tester) async {
    final window = FakeWindow();
    final max = window.scope.config.view.limits.discord.maxWebhooks;
    window.settings.put('discord', {
      'webhooks': [for (var i = 1; i <= max; i++) _hook(i)],
    });
    window.settings.notify();
    final l10n = await show(tester, window);
    expect(find.text('$max/$max'), findsOneWidget);
    await tester.ensureVisible(find.text(l10n.discordAdd));
    await tester.longPress(find.text(l10n.discordAdd));
    await tester.pumpAndSettle();
    expect(find.text(l10n.discordAddMax(max: '$max')), findsOneWidget);
  });

  testWidgets('update mode and image theme save, or say why not', (
    tester,
  ) async {
    final window = _window(1);
    final l10n = await show(tester, window);
    await tapOn(tester, find.text(l10n.discordModeEdit));
    expect(configCommands(window, 'set').last['patch'], {
      'update_mode': 'edit',
    });
    window.engine.answers['config_command'] = (Map<String, Object?> args) =>
        throw const EngineCommandException(
          'invalid settings: discord.image_theme: unknown theme',
        );
    await tapOn(
      tester,
      find.widgetWithText(QnPressable, l10n.settingsThemeLight),
    );
    expect(find.text('unknown theme'), findsOneWidget);
  });
}
