import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/app/router/app_router.dart';
import 'package:quakeneko_pocket/core/engine/engine_info.dart';
import 'package:quakeneko_pocket/core/realtime/engine_time_source.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/wave/data/wave_repository.dart';
import 'package:quakeneko_pocket/features/wave/domain/default_channels.dart';
import 'package:quakeneko_pocket/features/wave/presentation/wave_channel_panel.dart';
import 'package:quakeneko_pocket/features/wave/presentation/wave_controller.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/buttons.dart';

import '../core/engine/fake_engine_hub.dart';
import '../features/wave/fake_wave_feed.dart';
import '../support/window_harness.dart';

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
        FakeWaveFeed(WaveRepository(FakeEngineWindow())),
        EngineTimeSource(),
      );
      addTearDown(controller.dispose);

      await tester.pumpWidget(
        MultiProvider(
          providers: [
            ...windowProviders(FakeWindow(folded: true).scope),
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
        find.text(l10n.engineVersion(version: engine.engineVersion)),
        findsOneWidget,
      );
    });
  }

  testWidgets('eight channels fit on a 874x402 home', (tester) async {
    tester.view.physicalSize = const Size(874, 402);
    tester.view.devicePixelRatio = 1;
    tester.view.padding = const FakeViewPadding(left: 62, right: 62);
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    addTearDown(tester.view.resetPadding);

    const engine = EngineInfo(
      bridgeVersion: '0.0.1-bridge',
      engineVersion: '9.9.9-test',
    );
    final controller = WaveController(
      FakeWaveFeed(WaveRepository(FakeEngineWindow())),
      EngineTimeSource(),
    );
    addTearDown(controller.dispose);

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ...windowProviders(FakeWindow(folded: true).scope),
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
    // A phone opens with the waves alone; the list is behind its rail.
    expect(find.byType(WaveChannelPanel), findsNothing);
    await tester.tap(find.byIcon(Icons.sensors));
    await tester.pump();
    expect(tester.takeException(), isNull);
    final panel = tester.getRect(find.byType(WaveChannelPanel));
    expect(defaultChannels, hasLength(8));
    for (final nslc in defaultChannels) {
      final row = tester.getRect(find.widgetWithText(InkWell, nslc.sta));
      expect(row.height, lessThanOrEqualTo(40));
      expect(row.bottom, lessThanOrEqualTo(panel.bottom));
    }
    final gear = tester.getRect(
      find.widgetWithIcon(QnButton, Icons.settings_outlined),
    );
    // Clear of the notch, at the end of the bar.
    expect(gear.right, closeTo(874 - 62 - 8, 1));
  });
}
