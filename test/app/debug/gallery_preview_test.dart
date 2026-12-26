@Tags(['preview'])
library;

import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/app/debug/gallery_page.dart';
import 'package:quakeneko_pocket/app/debug/shell_demo_page.dart';
import 'package:quakeneko_pocket/app/theme/qn_theme.dart';
import 'package:quakeneko_pocket/core/engine/engine_info.dart';
import 'package:quakeneko_pocket/core/realtime/engine_time_source.dart';
import 'package:quakeneko_pocket/core/settings/settings_store.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_actions.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/home/presentation/home_page.dart';
import 'package:quakeneko_pocket/features/settings/presentation/settings_page.dart';
import 'package:quakeneko_pocket/features/wave/data/wave_repository.dart';
import 'package:quakeneko_pocket/features/wave/presentation/wave_channel_panel.dart';
import 'package:quakeneko_pocket/features/wave/presentation/wave_controller.dart';
import 'package:quakeneko_pocket/features/wave/presentation/wave_plot_panel.dart';
import 'package:quakeneko_pocket/features/wave/presentation/wave_status_chip.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

import '../../core/engine/fake_engine_hub.dart';
import '../../features/wave/fake_wave_feed.dart';

/// Draws the gallery and the shell to PNG files, to be looked at.
///
/// Run on macOS, with the directory they go to:
/// `PREVIEW_DIR=/some/dir tool/dev/test.sh --run-skipped --tags preview`.
void main() {
  final directory = Platform.environment['PREVIEW_DIR'];
  final skip = directory == null
      ? 'set PREVIEW_DIR to a directory outside the repository'
      : null;

  Future<void> load(String family, String path) async {
    final bytes = File(path).readAsBytesSync();
    await (FontLoader(family)..addFont(
          Future.value(ByteData.sublistView(Uint8List.fromList(bytes))),
        ))
        .load();
  }

  setUpAll(() async {
    if (directory == null) return;
    Directory(directory).createSync(recursive: true);
    const system = '/System/Library/Fonts';
    // The test font draws boxes. These draw what a person reads.
    for (final family in ['FlutterTest', 'Roboto']) {
      await load(family, '$system/Supplemental/Arial Unicode.ttf');
    }
    await load('Menlo', '$system/Menlo.ttc');
    await load('monospace', '$system/Supplemental/Arial Unicode.ttf');
    final root = Platform.environment['FLUTTER_ROOT'];
    await load(
      'MaterialIcons',
      '$root/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
    );
  });

  const sizes = [Size(874, 402), Size(1366, 1024), Size(402, 874)];

  Future<void> shoot(
    WidgetTester tester,
    String name,
    Size size,
    Widget page, {
    Brightness brightness = Brightness.dark,
    EdgeInsets padding = EdgeInsets.zero,
    Future<void> Function()? act,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    final notch = FakeViewPadding(
      left: padding.left,
      top: padding.top,
      right: padding.right,
      bottom: padding.bottom,
    );
    tester.view.padding = notch;
    tester.view.viewPadding = notch;
    addTearDown(tester.view.reset);
    final key = GlobalKey();
    debugDisableShadows = false;
    await tester.pumpWidget(
      RepaintBoundary(
        key: key,
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: qnThemeData(brightness: brightness),
          locale: const Locale('zh', 'TW'),
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLanguage.locales,
          home: page,
        ),
      ),
    );
    await tester.pump();
    await act?.call();
    await tester.pump(const Duration(milliseconds: 600));
    await tester.runAsync(() async {
      final boundary =
          key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
      final image = await boundary.toImage(pixelRatio: 1.5);
      final data = await image.toByteData(format: ui.ImageByteFormat.png);
      File('$directory/$name.png').writeAsBytesSync(data!.buffer.asUint8List());
      image.dispose();
    });
    debugDisableShadows = true;
  }

  String label(Size size) => '${size.width.round()}x${size.height.round()}';

  /// The notch and the home indicator of a phone held sideways.
  EdgeInsets inset(Size size) => size.shortestSide >= 600
      ? EdgeInsets.zero
      : size.width > size.height
      ? const EdgeInsets.fromLTRB(62, 0, 62, 21)
      : const EdgeInsets.only(top: 62, bottom: 34);

  for (final brightness in Brightness.values) {
    for (final size in sizes) {
      testWidgets('gallery ${label(size)} ${brightness.name}', (tester) async {
        await shoot(
          tester,
          'gallery-${label(size)}-${brightness.name}',
          // As tall as its content, so that one picture shows all of it.
          Size(size.width, size.width < 500 ? 3000 : 1500),
          GalleryPage(brightness: brightness),
          brightness: brightness,
        );
      }, skip: skip != null);

      testWidgets('shell ${label(size)} ${brightness.name}', (tester) async {
        await shoot(
          tester,
          'shell-${label(size)}-${brightness.name}',
          size,
          ShellDemoPage(brightness: brightness),
          brightness: brightness,
          padding: inset(size),
        );
      }, skip: skip != null);

      testWidgets('open shell ${label(size)} ${brightness.name}', (
        tester,
      ) async {
        await shoot(
          tester,
          'shell-open-${label(size)}-${brightness.name}',
          size,
          ShellDemoPage(
            brightness: brightness,
            review: true,
            initial: WorkspaceState.monitor()
                .setLeft(tab: LeftTab.channels)
                .setArmed(PickPhase.p),
          ),
          brightness: brightness,
          padding: inset(size),
        );
      }, skip: skip != null);
    }
  }

  for (final density in Density.values) {
    testWidgets('gallery ${density.name}', (tester) async {
      await shoot(
        tester,
        'gallery-density-${density.name}',
        const Size(1366, 1700),
        GalleryPage(density: density),
      );
    }, skip: skip != null);
  }

  testWidgets('menu, submenu and dialog', (tester) async {
    await shoot(
      tester,
      'overlay-menu-874x402',
      const Size(874, 402),
      const ShellDemoPage(),
      padding: const EdgeInsets.fromLTRB(62, 0, 62, 21),
      act: () async {
        await tester.tap(find.byIcon(Icons.more_horiz).last);
        await tester.pump();
      },
    );
    await shoot(
      tester,
      'overlay-dialog-874x402',
      const Size(874, 402),
      ShellDemoPage(
        initial: WorkspaceState.monitor(folded: true).openModal(
          const WorkspaceModal.confirm(ConfirmAction.clearWorkspace()),
        ),
      ),
      padding: const EdgeInsets.fromLTRB(62, 0, 62, 21),
    );
  }, skip: skip != null);

  for (final brightness in Brightness.values) {
    testWidgets('home and settings ${brightness.name}', (tester) async {
      final feed = FakeWaveFeed(WaveRepository(FakeEngineWindow()));
      final controller = WaveController(feed, EngineTimeSource());
      addTearDown(controller.dispose);
      final settings = SettingsStore.inMemory();
      const phone = Size(874, 402);
      Widget providers(Widget page) => MultiProvider(
        providers: [
          Provider<EngineInfo>.value(
            value: const EngineInfo(
              bridgeVersion: '0.0.1',
              engineVersion: '0.9.3',
            ),
          ),
          ChangeNotifierProvider<WaveController>.value(value: controller),
          ChangeNotifierProvider<SettingsStore>.value(value: settings),
        ],
        child: page,
      );
      await shoot(
        tester,
        'home-874x402-${brightness.name}',
        phone,
        providers(
          const HomePage(
            statusTrailing: WaveStatusChip(),
            sidePanel: WaveChannelPanel(),
            mainPanel: WavePlotPanel(),
          ),
        ),
        brightness: brightness,
        padding: inset(phone),
        act: () => tester.tap(find.byIcon(Icons.sensors)),
      );
      await shoot(
        tester,
        'settings-874x402-${brightness.name}',
        phone,
        providers(const SettingsPage()),
        brightness: brightness,
        padding: inset(phone),
      );
    }, skip: skip != null);
  }
}
