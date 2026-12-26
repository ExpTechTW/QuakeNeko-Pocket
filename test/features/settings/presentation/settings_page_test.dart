import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/window/language_sync.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';
import 'package:quakeneko_pocket/features/settings/domain/settings_section.dart';
import 'package:quakeneko_pocket/features/settings/presentation/settings_page.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

import '../../../support/window_harness.dart';
import 'settings_harness.dart';

const _narrow = Size(320, 568);

void main() {
  testWidgets('a wide screen keeps the list beside the section', (
    tester,
  ) async {
    final l10n = await pumpSettings(tester, FakeWindow());
    expect(find.text(l10n.settingsTheme), findsOneWidget);

    await tester.tap(find.text(l10n.settingsCatTime));
    await tester.pumpAndSettle();
    expect(find.text(l10n.settingsNtp), findsOneWidget);
    expect(find.text(l10n.settingsTheme), findsNothing);
    expect(find.text(l10n.settingsCatGeneral), findsOneWidget);
  });

  testWidgets('a narrow screen goes from the list to a section and back', (
    tester,
  ) async {
    final l10n = await pumpSettings(tester, FakeWindow(), size: _narrow);
    expect(find.text(l10n.settingsTheme), findsNothing);

    await tester.tap(find.text(l10n.settingsCatTime));
    await tester.pumpAndSettle();
    expect(find.text(l10n.settingsNtp), findsOneWidget);
    expect(find.text(l10n.settingsCatGeneral), findsNothing);

    await tester.tap(find.byIcon(Icons.arrow_back));
    await tester.pumpAndSettle();
    expect(find.text(l10n.settingsCatGeneral), findsOneWidget);
    expect(find.text(l10n.settingsNtp), findsNothing);
  });

  testWidgets('opened for one section, back leaves the page', (tester) async {
    final l10n = await pumpSettings(
      tester,
      FakeWindow(),
      size: _narrow,
      page: SettingsPage(
        key: UniqueKey(),
        initialSection: SettingsSection.time,
      ),
    );
    expect(find.text(l10n.settingsNtp), findsOneWidget);
    final pop = tester.widget<PopScope<Object?>>(
      find.byWidgetPredicate((widget) => widget is PopScope),
    );
    expect(pop.canPop, isTrue);
  });

  testWidgets('the list fits every size', (tester) async {
    for (final (name, size) in testSizes) {
      await pumpSettings(tester, FakeWindow(), size: size);
      expect(tester.takeException(), isNull, reason: name);
    }
  });

  group('general', () {
    testSectionFits(SettingsSection.general);

    testWidgets('a theme goes to the engine', (tester) async {
      final window = FakeWindow();
      final l10n = await pumpSettings(tester, window);
      for (final (label, wire) in [
        (l10n.settingsThemeSystem, 'system'),
        (l10n.settingsThemeLight, 'light'),
        (l10n.settingsThemeDark, 'dark'),
      ]) {
        await tester.tap(find.text(label));
        await tester.pumpAndSettle();
        expect(window.settings.section('general')['theme'], wire);
      }
    });

    testWidgets('each language can be chosen, and following the system again', (
      tester,
    ) async {
      tester.platformDispatcher.localesTestValue = const [Locale('ja', 'JP')];
      addTearDown(tester.platformDispatcher.clearLocalesTestValue);
      final window = FakeWindow();
      final l10n = await pumpSettings(tester, window);
      final language = tester
          .element(find.byType(SettingsPage))
          .read<LanguageSync>();
      // The engine writes share images: it has to know the language too.
      expect(window.settings.section('general')['locale'], 'ja');

      Future<void> choose(String label) async {
        await tester.tap(find.byIcon(Icons.arrow_drop_down));
        await tester.pumpAndSettle();
        // The menu is longer than a phone is tall.
        await tester.ensureVisible(find.text(label).last);
        await tester.pumpAndSettle();
        await tester.tap(find.text(label).last);
        await tester.pumpAndSettle();
      }

      for (final chosen in AppLanguage.values) {
        await choose(chosen.label(l10n));
        expect(window.settings.section('general')['locale'], chosen.tag);
        expect(language.language, chosen);
        expect(language.followsSystem, isFalse);
      }
      await choose(l10n.settingsLanguageSystem);
      expect(language.followsSystem, isTrue);
      expect(window.settings.section('general')['locale'], 'ja');
    });

    testWidgets('it says where the log is and opens it', (tester) async {
      final window = FakeWindow();
      window.engine.answers['log_dir'] = '/data/logs';
      var opened = 0;
      final l10n = await pumpSettings(
        tester,
        window,
        page: SettingsPage(onOpenLog: () => opened++),
      );
      expect(find.text('/data/logs'), findsOneWidget);
      await tester.ensureVisible(find.text(l10n.logHeader));
      await tester.tap(find.text(l10n.logHeader));
      expect(opened, 1);
    });

    testWidgets('a folder nobody can name is a dash', (tester) async {
      final window = FakeWindow();
      window.engine.answers['log_dir'] = Exception('no logger');
      final l10n = await pumpSettings(tester, window);
      expect(find.text(l10n.logHeader), findsNothing);
      expect(find.text('\u2014'), findsNWidgets(2));
    });
  });

  group('time', () {
    testSectionFits(SettingsSection.time);

    testWidgets('a zone goes to the engine', (tester) async {
      final window = FakeWindow();
      final l10n = await pumpSettings(
        tester,
        window,
        section: SettingsSection.time,
      );
      await tester.tap(find.text(l10n.settingsTimezoneUtc));
      await tester.pumpAndSettle();
      expect(window.settings.section('general')['timezone'], 'utc');
    });

    testWidgets('a server is stored, and an empty field is the built-in one', (
      tester,
    ) async {
      final window = FakeWindow();
      final l10n = await pumpSettings(
        tester,
        window,
        section: SettingsSection.time,
      );
      QnButton set() =>
          tester.widget(find.widgetWithText(QnButton, l10n.settingsNtpSet));
      expect(set().onPressed, isNull);

      await tester.enterText(find.byType(TextField), ' ntp.example.test ');
      await tester.pump();
      await tester.tap(find.text(l10n.settingsNtpSet));
      await tester.pumpAndSettle();
      expect(window.settings.section('time')['ntp_server'], 'ntp.example.test');
      expect(find.text('ntp.example.test'), findsOneWidget);
      expect(set().onPressed, isNull);

      await tester.enterText(find.byType(TextField), '');
      await tester.testTextInput.receiveAction(TextInputAction.done);
      await tester.pumpAndSettle();
      expect(window.settings.section('time')['ntp_server'], isNull);
    });

    testWidgets('a name the engine refuses says so until it is changed', (
      tester,
    ) async {
      final window = FakeWindow();
      final l10n = await pumpSettings(
        tester,
        window,
        section: SettingsSection.time,
      );
      window.engine.answers['config_command'] = Exception('bad host');
      await tester.enterText(find.byType(TextField), 'not a host');
      await tester.pump();
      await tester.tap(find.text(l10n.settingsNtpSet));
      await tester.pumpAndSettle();
      expect(find.text(l10n.settingsNtpInvalid), findsOneWidget);
      expect(find.text('not a host'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'host');
      await tester.pump();
      expect(find.text(l10n.settingsNtpInvalid), findsNothing);
    });

    testWidgets('a field nobody edits follows the store, an edited one stays', (
      tester,
    ) async {
      final window = FakeWindow();
      await pumpSettings(tester, window, section: SettingsSection.time);
      window.settings.put('time', {'ntp_server': 'a.example.test'});
      await tester.pumpAndSettle();
      expect(find.text('a.example.test'), findsOneWidget);

      await tester.enterText(find.byType(TextField), 'mine');
      window.settings.put('time', {'ntp_server': 'b.example.test'});
      await tester.pumpAndSettle();
      expect(find.text('mine'), findsOneWidget);
    });
  });

  group('display', () {
    testSectionFits(SettingsSection.display);

    testWidgets('density, span and palette go to the engine', (tester) async {
      final window = FakeWindow();
      final l10n = await pumpSettings(
        tester,
        window,
        section: SettingsSection.display,
      );
      Future<void> press(String label) async {
        await tester.ensureVisible(find.text(label));
        await tester.pumpAndSettle();
        await tester.tap(find.text(label));
        await tester.pumpAndSettle();
      }

      Map<String, Object?> stored() => window.settings.section('display');
      await press(l10n.settingsDensitySpacious);
      expect(stored()['density'], 'spacious');
      await press(l10n.heliMinutes(n: '5'));
      expect(stored()['startup_span_s'], 300);
      // The waves on screen show the choice at once.
      expect(window.scope.workspace.state.window, const LiveWindow(300));
      await press(l10n.settingsPaletteViridis);
      expect(stored()['spectro_palette'], 'viridis');
    });
  });
}
