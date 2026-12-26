/// The settings page over a fake engine.
library;

import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:flutter/widgets.dart';
import 'package:quakeneko_pocket/core/settings/settings_store.dart';
import 'package:quakeneko_pocket/core/window/language_sync.dart';
import 'package:quakeneko_pocket/features/settings/domain/settings_section.dart';
import 'package:quakeneko_pocket/features/settings/presentation/settings_page.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

import '../../../support/window_harness.dart';

/// Pumps the page, at [section] when one is given. [settle] waits for its
/// animations; false for a page that shows a spinner.
Future<AppLocalizations> pumpSettings(
  WidgetTester tester,
  FakeWindow window, {
  SettingsSection? section,
  SettingsPage? page,
  Size size = const Size(844, 390),
  AppLanguage language = AppLanguage.en,
  List<SingleChildWidget> providers = const [],
  bool settle = true,
}) async {
  final sync = LanguageSync(SettingsStore.inMemory(), window.scope.config);
  addTearDown(sync.dispose);
  final l10n = await pumpInWindow(
    tester,
    window,
    page ?? SettingsPage(initialSection: section),
    size: size,
    language: language,
    providers: [
      ChangeNotifierProvider<LanguageSync>.value(value: sync),
      ...providers,
    ],
  );
  settle ? await tester.pumpAndSettle() : await tester.pump();
  return l10n;
}

/// Declares one test per screen size and language that [section] fits, top to
/// bottom. [prepare] makes the window it is shown in.
void testSectionFits(
  SettingsSection section, {
  FakeWindow Function()? prepare,
  List<SingleChildWidget> Function()? providers,
  Future<void> Function(WidgetTester tester, AppLocalizations l10n)? act,
}) {
  for (final (name, size) in testSizes) {
    for (final language in [AppLanguage.en, AppLanguage.zhTW]) {
      testWidgets('${section.name} fits $name in ${language.tag}', (
        tester,
      ) async {
        // English is the longest text, and the user may have made it larger.
        if (language == AppLanguage.en) {
          tester.platformDispatcher.textScaleFactorTestValue = 1.3;
          addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        }
        final l10n = await pumpSettings(
          tester,
          prepare?.call() ?? FakeWindow(),
          section: section,
          size: size,
          language: language,
          providers: providers?.call() ?? const [],
        );
        await act?.call(tester, l10n);
        final body = find.byKey(ValueKey(section));
        for (var i = 0; i < 12; i++) {
          await tester.drag(body, const Offset(0, -200), warnIfMissed: false);
          await tester.pump();
        }
        final error = tester.takeException();
        expect(
          error,
          isNull,
          // Which row of the page, not only by how much.
          reason: error is FlutterError ? error.toStringDeep() : null,
        );
      });
    }
  }
}

/// The commands of [type] the page sent as `config_command`.
List<Map<String, Object?>> configCommands(FakeWindow window, String type) => [
  for (final (name, args) in window.engine.calls)
    if (name == 'config_command')
      if (args['cmd'] case final Map<String, Object?> cmd
          when cmd['type'] == type)
        cmd,
];

/// Scrolls to the one [finder] finds and taps it.
Future<void> tapOn(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}
