import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/app/window/desk_window.dart';
import 'package:quakeneko_pocket/core/window/desk_host.dart';

import '../../core/engine/fake_engine_hub.dart';
import '../../support/window_harness.dart';

void main() {
  testWidgets('says that the desk opens, in the text of the app', (
    tester,
  ) async {
    final host = DeskHost(FakeEngineHub());
    addTearDown(host.dispose);
    final l10n = await pumpInWindow(
      tester,
      FakeWindow(),
      ChangeNotifierProvider.value(
        value: host,
        child: const DeskWindow(child: Text('desk')),
      ),
    );
    final said = find.text(l10n.reviewDeskOpening);
    expect(said, findsOneWidget);
    expect(find.text('desk'), findsNothing);
    final style = tester
        .widget<RichText>(
          find.descendant(of: said, matching: find.byType(RichText)),
        )
        .text
        .style!;
    expect(style.decoration, isNot(TextDecoration.underline));
  });
}
