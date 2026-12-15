import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/settings/setting_keys.dart';
import 'package:quakeneko_pocket/core/settings/settings_store.dart';
import 'package:quakeneko_pocket/features/settings/presentation/settings_page.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

void main() {
  testWidgets('choosing a theme writes SettingsStore', (tester) async {
    final store = SettingsStore.inMemory();
    final l10n = await AppLocalizations.delegate.load(const Locale('en'));

    await tester.pumpWidget(
      ChangeNotifierProvider<SettingsStore>.value(
        value: store,
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          locale: const Locale('en'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
          home: const SettingsPage(),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(store.getString(SettingKeys.themeMode), isNull);
    await tester.tap(find.text(l10n.themeDark));
    await tester.pump();

    expect(store.getString(SettingKeys.themeMode), SettingKeys.themeDark);
  });
}
