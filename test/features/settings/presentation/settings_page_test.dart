import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/settings/settings_store.dart';
import 'package:quakeneko_pocket/core/window/language_sync.dart';
import 'package:quakeneko_pocket/features/settings/presentation/settings_page.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

import '../../../support/window_harness.dart';

void main() {
  testWidgets('a theme goes to the engine', (tester) async {
    final window = FakeWindow();
    final (l10n, _) = await _show(tester, window);

    for (final (label, wire) in [
      (l10n.settingsThemeSystem, 'system'),
      (l10n.settingsThemeLight, 'light'),
      (l10n.settingsThemeDark, 'dark'),
    ]) {
      await tester.tap(find.text(label).last);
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
    final (l10n, language) = await _show(tester, window);
    // The engine writes share images: it has to know the language too.
    expect(window.settings.section('general')['locale'], 'ja');

    Future<void> choose(String label) async {
      await tester.tap(find.byIcon(Icons.arrow_drop_down).first);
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
}

Future<(AppLocalizations, LanguageSync)> _show(
  WidgetTester tester,
  FakeWindow window,
) async {
  final language = LanguageSync(SettingsStore.inMemory(), window.scope.config);
  addTearDown(language.dispose);
  final l10n = await pumpInWindow(
    tester,
    window,
    const SettingsPage(),
    providers: [ChangeNotifierProvider<LanguageSync>.value(value: language)],
  );
  await tester.pumpAndSettle();
  return (l10n, language);
}
