import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/engine/engine_client.dart';
import 'package:quakeneko_pocket/core/engine/engine_info.dart';
import 'package:quakeneko_pocket/features/home/presentation/home_page.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

void main() {
  const cases = <(String, Size, Locale)>[
    ('844x390 en', Size(844, 390), Locale('en')),
    ('844x390 zh_TW', Size(844, 390), Locale('zh', 'TW')),
    ('1366x1024 en', Size(1366, 1024), Locale('en')),
    ('1366x1024 zh_TW', Size(1366, 1024), Locale('zh', 'TW')),
    ('820x1180 en', Size(820, 1180), Locale('en')),
    ('820x1180 zh_TW', Size(820, 1180), Locale('zh', 'TW')),
  ];

  for (final (name, size, locale) in cases) {
    testWidgets('home lays out without overflow ($name)', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      // A stand-in. The test must not load the bridge library.
      const engine = EngineInfo(
        bridgeVersion: '0.0.1-bridge',
        engineVersion: '9.9.9-test',
      );
      await tester.pumpWidget(
        MultiProvider(
          providers: [
            Provider<EngineInfo>.value(value: engine),
            // A stand-in. The test must not load the bridge library.
            Provider<EngineClient>.value(
              value: const UnavailableEngineClient(),
            ),
          ],
          child: MaterialApp(
            debugShowCheckedModeBanner: false,
            locale: locale,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            home: const HomePage(),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      final l10n = await AppLocalizations.delegate.load(locale);
      expect(
        find.text(l10n.engineVersion(engine.engineVersion)),
        findsOneWidget,
      );
      expect(find.text(l10n.connectionOffline), findsOneWidget);
      expect(find.text(l10n.channelListPlaceholder), findsOneWidget);
      expect(find.text(l10n.waveformPlaceholder), findsOneWidget);
    });
  }
}
