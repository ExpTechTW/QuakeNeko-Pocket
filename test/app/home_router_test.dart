import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/app/router/app_router.dart';
import 'package:quakeneko_pocket/core/engine/engine_info.dart';
import 'package:quakeneko_pocket/core/realtime/engine_time_source.dart';
import 'package:quakeneko_pocket/features/wave/data/wave_repository.dart';
import 'package:quakeneko_pocket/features/wave/presentation/wave_controller.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

import '../features/wave/fake_engine_client.dart';
import '../features/wave/fake_wave_feed.dart';

void main() {
  const sizes = <(String, Size)>[
    ('844x390', Size(844, 390)),
    ('820x1180', Size(820, 1180)),
  ];

  for (final (name, size) in sizes) {
    testWidgets('router home pumps ($name)', (tester) async {
      tester.view.physicalSize = size;
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.resetPhysicalSize);
      addTearDown(tester.view.resetDevicePixelRatio);

      const engine = EngineInfo(
        bridgeVersion: '0.0.1-bridge',
        engineVersion: '9.9.9-test',
      );
      final controller = WaveController(
        FakeWaveFeed(WaveRepository(FakeEngineClient())),
        EngineTimeSource(),
      );
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        MultiProvider(
          providers: [
            Provider<EngineInfo>.value(value: engine),
            ChangeNotifierProvider<WaveController>.value(value: controller),
          ],
          child: MaterialApp.router(
            debugShowCheckedModeBanner: false,
            locale: const Locale('en'),
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            routerConfig: appRouter,
          ),
        ),
      );
      await tester.pump();

      expect(tester.takeException(), isNull);
      final l10n = await AppLocalizations.delegate.load(const Locale('en'));
      expect(
        find.text(l10n.engineVersion(engine.engineVersion)),
        findsOneWidget,
      );
    });
  }
}
