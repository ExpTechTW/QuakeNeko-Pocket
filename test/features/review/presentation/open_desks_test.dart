import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/window/desk_host.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/review/presentation/desk_top_bar.dart';
import 'package:quakeneko_pocket/features/review/presentation/open_desks.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

import '../../../core/engine/fake_engine_hub.dart';
import '../../../support/window_harness.dart';
import '../review_harness.dart';

void main() {
  testOnScreens('the role chip goes to another desk', (
    tester,
    size,
    language,
  ) async {
    final hub = FakeEngineHub();
    final host = DeskHost(hub);
    addTearDown(host.dispose);
    final first = await host.open();
    final second = await host.open();
    host.show(second);
    final shown = <WindowScope>[];
    final l10n = await pumpInWindow(
      tester,
      FakeWindow(),
      size: size,
      language: language,
      MultiProvider(
        providers: windowProviders(second),
        child: Column(
          children: [
            SizedBox(
              height: 44,
              child: OpenDesks(
                host: host,
                builder: (_) => ReviewTopBar(
                  onClose: () {},
                  desks: host.desks.length < 2
                      ? null
                      : (context) => openDeskEntries(
                          context,
                          host,
                          onShow: shown.add,
                          ticked: true,
                        ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
    final role = l10n.reviewShellRole;
    // What the desk without a page says is still followed.
    hub.desks.first.addNotice(
      deskNotice([
        deskEvent(
          1,
          dirty: true,
          more: {
            'magnitude': {'value': 3.4, 'type': 'ML'},
          },
        ),
      ]),
    );
    await pumpWork(tester);
    expect(find.text('$role #1 ML 3.4'), findsNothing);

    await tester.tap(find.byType(ReviewRoleChip));
    await pumpWork(tester);
    Finder entry(String text) =>
        find.descendant(of: find.byType(QnMenuList), matching: find.text(text));
    expect(entry('$role #1 ML 3.4'), findsOneWidget);
    expect(entry('● ${l10n.eventpanelUnsaved}'), findsOneWidget);
    expect(entry('$role #2'), findsOneWidget);
    // The tick of the others is there and not drawn.
    final tick = find.byWidgetPredicate(
      (widget) =>
          widget is Icon &&
          widget.icon == Icons.check &&
          (widget.color?.a ?? 1) > 0,
    );
    expect(
      tester.getCenter(tick).dy,
      closeTo(tester.getCenter(entry('$role #2')).dy, 1),
    );
    await tester.tap(entry('$role #1 ML 3.4'));
    await pumpWork(tester);
    expect(shown, [first]);
    expect(find.byType(QnMenuList), findsNothing);

    // The last desk has nowhere to go: the chip says what it means again.
    await host.close(first, discard: true);
    await pumpWork(tester);
    expect(find.byIcon(Icons.arrow_drop_down), findsNothing);
    await tester.tap(find.byType(ReviewRoleChip));
    await pumpWork(tester);
    expect(find.byType(QnMenuList), findsNothing);
    await tester.pump(const Duration(seconds: 10));
  });
}
