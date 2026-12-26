import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/settings/setting_keys.dart';
import 'package:quakeneko_pocket/core/settings/settings_store.dart';
import 'package:quakeneko_pocket/features/settings/presentation/settings_page.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

void main() {
  testWidgets('choosing a theme writes SettingsStore', (tester) async {
    final store = SettingsStore.inMemory();
    final l10n = await _show(tester, store);

    expect(store.getString(SettingKeys.themeMode), isNull);
    await tester.scrollUntilVisible(find.text(l10n.settingsThemeDark), 80);
    await tester.ensureVisible(find.text(l10n.settingsThemeDark));
    await tester.pump();
    await tester.tap(find.text(l10n.settingsThemeDark));
    await tester.pump();

    expect(store.getString(SettingKeys.themeMode), ThemeSetting.dark.wire);
    // "Follow system" is stored too: absent means dark.
    await tester.tap(find.text(l10n.settingsThemeSystem).last);
    await tester.pump();
    expect(store.getString(SettingKeys.themeMode), ThemeSetting.system.wire);
  });

  testWidgets('each language can be chosen, and following the system again', (
    tester,
  ) async {
    final store = SettingsStore.inMemory();
    final l10n = await _show(tester, store);
    Future<void> choose(String label) async {
      await tester.tap(find.byIcon(Icons.arrow_drop_down).first);
      await tester.pump();
      await tester.tap(find.text(label).last);
      await tester.pump();
    }

    for (final language in AppLanguage.values) {
      await choose(language.label(l10n));
      expect(store.getString(SettingKeys.locale), language.tag);
    }
    await choose(l10n.settingsLanguageSystem);
    expect(store.getString(SettingKeys.locale), isNull);
  });
}

Future<AppLocalizations> _show(WidgetTester tester, SettingsStore store) async {
  await tester.pumpWidget(
    ChangeNotifierProvider<SettingsStore>.value(
      value: store,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        locale: const Locale('en'),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLanguage.locales,
        home: const SettingsPage(),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return AppLocalizations.delegate.load(const Locale('en'));
}
