import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

import 'pump.dart';

void main() {
  group('QnModalHost', () {
    late ValueNotifier<String?> open;
    late int behind;

    setUp(() {
      open = ValueNotifier(null);
      behind = 0;
      addTearDown(open.dispose);
    });

    Widget page({Widget? body}) => Scaffold(
      body: ValueListenableBuilder(
        valueListenable: open,
        builder: (context, title, _) => QnModalHost(
          onClose: () => open.value = null,
          modal: title == null
              ? null
              : QnModalFrame(
                  title: title,
                  onClose: () => open.value = null,
                  actions: [
                    QnButton(label: 'Yes', onPressed: () => open.value = null),
                  ],
                  child: body ?? const Text('Body'),
                ),
          child: Align(
            alignment: Alignment.topLeft,
            child: QnButton(label: 'Behind', onPressed: () => behind++),
          ),
        ),
      ),
    );

    testWidgets('closes on the button, beside it, on Escape and on back', (
      tester,
    ) async {
      await pumpUi(tester, page(), center: false);
      for (final close in <Future<void> Function()>[
        () => tester.tap(find.byIcon(Icons.close)),
        () => tester.tapAt(const Offset(20, 380)),
        () => tester.sendKeyEvent(LogicalKeyboardKey.escape),
        () async => tester.binding.handlePopRoute(),
      ]) {
        open.value = 'Unsaved';
        await tester.pump();
        await tester.pump();
        expect(find.text('Unsaved'), findsOneWidget);
        await close();
        await tester.pump();
        expect(open.value, isNull);
        expect(find.text('Unsaved'), findsNothing);
      }
    });

    testWidgets('the page behind takes no touch and no focus', (tester) async {
      await pumpUi(tester, page(), center: false);
      open.value = 'Unsaved';
      await tester.pump();
      await tester.tap(find.text('Behind'), warnIfMissed: false);
      expect(behind, 0);
      await tester.pump();
      open.value = 'Again';
      await tester.pump();
      for (var i = 0; i < 6; i++) {
        await tester.sendKeyEvent(LogicalKeyboardKey.tab);
        await tester.pump();
        final focused = FocusManager.instance.primaryFocus!.context!;
        expect(
          focused.findAncestorWidgetOfExactType<QnModalFrame>(),
          isNotNull,
        );
      }
    });

    testWidgets('the answers stay in view under a long body, and above the '
        'keyboard', (tester) async {
      await pumpUi(
        tester,
        page(
          body: Column(
            children: [for (var i = 0; i < 40; i++) Text('Line $i')],
          ),
        ),
        center: false,
      );
      open.value = 'Report';
      await tester.pump();
      expect(tester.takeException(), isNull);
      expect(tester.getRect(find.text('Yes')).bottom, lessThan(402));
      tester.view.viewInsets = const FakeViewPadding(bottom: 210);
      await tester.pump();
      // The scaffold here makes room; a page that does not gets the inset.
      expect(tester.takeException(), isNull);
      expect(tester.getRect(find.text('Yes')).bottom, lessThan(402 - 210));
    });
  });

  testWidgets('a header holds a second line and actions, and the frame can be '
      'as tall as the screen', (tester) async {
    var refreshed = 0;
    for (final fillHeight in [false, true]) {
      await pumpUi(
        tester,
        QnModalFrame(
          title: 'TW.NACB..BHZ',
          subtitle: 'Channel details',
          fillHeight: fillHeight,
          onClose: () {},
          headerActions: [
            QnButton.icon(
              icon: Icons.refresh,
              tooltip: 'Refresh',
              onPressed: () => refreshed++,
            ),
          ],
          child: const Text('Body'),
        ),
        center: false,
      );
      expect(find.text('Channel details'), findsOneWidget);
      await tester.tap(find.byIcon(Icons.refresh));
      final screen = tester.getSize(find.byType(QnModalFrame)).height;
      final frame = tester
          .getSize(
            find.descendant(
              of: find.byType(QnModalFrame),
              matching: find.byType(Material),
            ),
          )
          .height;
      expect(frame, fillHeight ? screen - 16 : lessThan(120));
    }
    expect(refreshed, 2);
  });

  testWidgets('showQnModal replaces an open dialog', (tester) async {
    late BuildContext context;
    await pumpUi(
      tester,
      Builder(
        builder: (inner) {
          context = inner;
          return const SizedBox();
        },
      ),
    );
    Future<String?> show(String title) => showQnModal<String>(
      context,
      builder: (context, close) => QnModalFrame(
        title: title,
        onClose: close,
        actions: [QnButton(label: 'OK', onPressed: () => close(title))],
        child: const SizedBox(),
      ),
    );
    final first = show('First');
    await tester.pumpAndSettle();
    final second = show('Second');
    await tester.pumpAndSettle();
    expect(find.text('First'), findsNothing);
    expect(find.text('Second'), findsOneWidget);
    expect(await first, isNull);
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(await second, 'Second');
    expect(find.text('Second'), findsNothing);
  });
}
