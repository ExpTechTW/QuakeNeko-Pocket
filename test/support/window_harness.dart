/// A window of the app around a widget under test.
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:quakeneko_pocket/app/theme/qn_theme.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

import '../core/engine/fake_engine_hub.dart';
import 'fake_settings.dart';

/// The window sizes every page has to fit: two phones, a tablet, and a small
/// portrait one.
const List<(String, Size)> testSizes = [
  ('844x390', Size(844, 390)),
  ('667x375', Size(667, 375)),
  ('1194x834', Size(1194, 834)),
  ('320x568', Size(320, 568)),
];

/// A [WindowScope] over a fake engine whose settings are a new store's.
final class FakeWindow {
  /// The monitor wall, or the desk. Disposed at the end of the test.
  /// [stored] is what the store holds beside a new store's values, by section.
  /// [range] is what the desk opens on.
  FakeWindow({
    WindowMode mode = WindowMode.live,
    bool folded = false,
    ({double t0, double t1})? range,
    Map<String, Map<String, Object?>> stored = const {},
  }) : engine = FakeEngineWindow(
         label: mode == WindowMode.live ? 'main' : 'manual-1',
       ) {
    settings = FakeSettings(engine);
    stored.forEach(settings.put);
    scope = switch (mode) {
      WindowMode.live => WindowScope.live(engine, folded: folded),
      WindowMode.desk => WindowScope.desk(engine, range: range),
    };
    settings.notify();
    addTearDown(scope.dispose);
  }

  /// Push notices and frames here, and read the commands.
  final FakeEngineWindow engine;

  /// The engine's settings.
  late final FakeSettings settings;

  /// What the pages share.
  late final WindowScope scope;
}

/// Pumps [child] inside [window] on a screen of [size], and gives back the
/// strings it is drawn with.
Future<AppLocalizations> pumpInWindow(
  WidgetTester tester,
  FakeWindow window,
  Widget child, {
  Size size = const Size(844, 390),
  AppLanguage language = AppLanguage.en,
  Brightness brightness = Brightness.dark,
  List<SingleChildWidget> providers = const [],
}) async {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  await tester.pumpWidget(
    MultiProvider(
      providers: [...windowProviders(window.scope), ...providers],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: qnThemeData(brightness: brightness),
        locale: language.locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLanguage.locales,
        home: child,
      ),
    ),
  );
  await tester.pump();
  return AppLocalizations.delegate.load(language.locale);
}
