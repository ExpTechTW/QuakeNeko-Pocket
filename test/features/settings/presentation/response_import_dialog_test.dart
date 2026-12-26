import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/features/settings/presentation/response_import_dialog.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

import '../../../support/window_harness.dart';
import 'settings_harness.dart';

void main() {
  const stats = {
    'files_scanned': 4,
    'added': 9,
    'replaced': 1,
    'errors': ['b.txt: not a response file'],
  };

  Future<AppLocalizations> show(
    WidgetTester tester,
    FakeWindow window, {
    VoidCallback? onClose,
    Size size = const Size(844, 390),
    AppLanguage language = AppLanguage.en,
  }) => pumpInWindow(
    tester,
    window,
    Scaffold(
      body: ResponseImportDialog(
        key: UniqueKey(),
        paths: const ['/tmp/a.xml', '/tmp/b.txt', '/tmp/c.xml', '/tmp/d.xml'],
        engine: window.engine,
        onClose: onClose ?? () {},
      ),
    ),
    size: size,
    language: language,
  );

  testWidgets('it fits every size, before and after', (tester) async {
    for (final (name, size) in testSizes) {
      for (final language in [AppLanguage.en, AppLanguage.zhTW]) {
        final window = FakeWindow();
        window.engine.answers['import_temporary_response_files'] = {
          'temporary_last_import': stats,
        };
        final l10n = await show(tester, window, size: size, language: language);
        await tapOn(tester, find.text(l10n.actionNext));
        expect(find.text(l10n.actionDone), findsOneWidget);
        expect(tester.takeException(), isNull, reason: '$name $language');
      }
    }
  });

  testWidgets('for now is the first choice', (tester) async {
    final window = FakeWindow();
    window.engine.answers['import_temporary_response_files'] = {
      'temporary_last_import': stats,
    };
    var closed = 0;
    final l10n = await show(tester, window, onClose: () => closed++);
    expect(find.textContaining('a.xml, b.txt, c.xml, …'), findsOneWidget);
    await tapOn(tester, find.text(l10n.actionNext));
    expect(find.textContaining('+9'), findsOneWidget);
    expect(find.text('b.txt: not a response file'), findsOneWidget);
    await tapOn(tester, find.text(l10n.actionDone));
    expect(closed, 1);
    expect(window.engine.lastArgs('import_response_files'), isNull);
  });

  testWidgets(
    'saving them goes to the library, and a refusal can be repeated',
    (tester) async {
      final window = FakeWindow();
      window.engine.answers['import_response_files'] =
          const EngineCommandException('disk full');
      final l10n = await show(tester, window);
      await tapOn(tester, find.text(l10n.responsesUseSaved));
      await tapOn(tester, find.text(l10n.actionNext));
      expect(find.text('disk full'), findsOneWidget);

      window.engine.answers['import_response_files'] = {'last_import': stats};
      await tapOn(tester, find.text(l10n.actionNext));
      expect(find.textContaining(l10n.responsesSectionTitle), findsOneWidget);
    },
  );
}
