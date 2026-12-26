import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/app/window/window_modals.dart';
import 'package:quakeneko_pocket/features/settings/presentation/response_import_dialog.dart';

import '../../support/window_harness.dart';

void main() {
  testWidgets('a page asks how to use response files, and closes', (
    tester,
  ) async {
    final window = FakeWindow();
    await pumpInWindow(
      tester,
      window,
      Builder(
        builder: (context) => TextButton(
          onPressed: () =>
              unawaited(askResponses(context, const ['/tmp/a/TATO.xml'])),
          child: const Text('go'),
        ),
      ),
    );
    await tester.tap(find.text('go'));
    await tester.pumpAndSettle();
    final dialog = tester.widget<ResponseImportDialog>(
      find.byType(ResponseImportDialog),
    );
    expect(dialog.engine, same(window.scope.window));
    expect(find.textContaining('TATO.xml'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.close));
    await tester.pumpAndSettle();
    expect(find.byType(ResponseImportDialog), findsNothing);
  });
}
