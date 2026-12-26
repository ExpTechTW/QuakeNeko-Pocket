import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

import 'pump.dart';

void main() {
  late List<String> done;
  setUp(() => done = []);

  Widget menu({String filter = 'None'}) => QnMenuButton(
    label: 'Menu',
    entries: (context) => [
      for (final name in ['None', 'Highpass'])
        QnMenuItem(
          label: name,
          checked: name == filter,
          onPressed: () => done.add(name),
        ),
      const QnMenuDivider(),
      QnMenuItem(
        label: 'Taller',
        keepOpen: true,
        onPressed: () => done.add('Taller'),
      ),
      const QnMenuItem(label: 'Restore', reason: 'Nothing was changed'),
      QnMenuItem.submenu(
        label: 'Sort',
        detail: 'name',
        children: [
          QnMenuItem(label: 'By distance', onPressed: () => done.add('sort')),
        ],
      ),
    ],
  );

  testWidgets('an entry closes the menu and acts', (tester) async {
    await pumpUi(tester, menu());
    await tester.tap(find.text('Menu'));
    await tester.pump();
    await tester.tap(find.text('Highpass'));
    await tester.pump();
    expect(done, ['Highpass']);
    expect(find.text('Highpass'), findsNothing);
  });

  testWidgets('a stepper keeps it open; a disabled entry says why', (
    tester,
  ) async {
    await pumpUi(tester, menu());
    await tester.tap(find.text('Menu'));
    await tester.pump();
    await tester.tap(find.text('Taller'));
    await tester.tap(find.text('Taller'));
    await tester.pump();
    expect(done, ['Taller', 'Taller']);
    await tester.tap(find.text('Restore'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text('Nothing was changed'), findsOneWidget);
    expect(find.text('Taller'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('a submenu takes the place of the menu, with a way back', (
    tester,
  ) async {
    await pumpUi(tester, menu(), size: const Size(1366, 1024));
    await tester.tap(find.text('Menu'));
    await tester.pump();
    await tester.tap(find.text('Sort'));
    await tester.pump();
    expect(find.text('By distance'), findsOneWidget);
    expect(find.text('Highpass'), findsNothing);
    await tester.tap(find.text('Sort'));
    await tester.pump();
    expect(find.text('Highpass'), findsOneWidget);
    await tester.tap(find.text('Sort'));
    await tester.pump();
    await tester.tap(find.text('By distance'));
    await tester.pump();
    expect(done, ['sort']);
    expect(find.text('By distance'), findsNothing);
  });

  testWidgets('an open menu shows the state as it is now', (tester) async {
    Widget page(String filter) => menu(filter: filter);
    IconData? checkOf(String label) {
      final row = find.ancestor(
        of: find.text(label),
        matching: find.byType(Row),
      );
      final icon = tester.widget<Icon>(
        find.descendant(of: row.first, matching: find.byIcon(Icons.check)),
      );
      return icon.color == Colors.transparent ? null : icon.icon;
    }

    await pumpUi(tester, page('None'));
    await tester.tap(find.text('Menu'));
    await tester.pump();
    expect(checkOf('None'), Icons.check);
    await pumpUi(tester, page('Highpass'));
    expect(checkOf('None'), isNull);
    expect(checkOf('Highpass'), Icons.check);
  });

  testWidgets('a touch outside only closes it', (tester) async {
    await pumpUi(
      tester,
      Row(
        children: [
          menu(),
          const SizedBox(width: 400),
          QnButton(label: 'Behind', onPressed: () => done.add('behind')),
        ],
      ),
    );
    await tester.tap(find.text('Menu'));
    await tester.pump();
    await tester.tap(find.text('Behind'));
    await tester.pump();
    expect(find.text('Highpass'), findsNothing);
    expect(done, isEmpty);
    await tester.tap(find.text('Behind'));
    expect(done, ['behind']);
  });

  testWidgets('Escape and the back gesture close it, and only it', (
    tester,
  ) async {
    await pumpUi(tester, menu());
    for (final close in [
      () => tester.sendKeyEvent(LogicalKeyboardKey.escape),
      tester.binding.handlePopRoute,
    ]) {
      await tester.tap(find.text('Menu'));
      await tester.pump();
      await tester.pump();
      expect(find.text('Highpass'), findsOneWidget);
      await close();
      await tester.pump();
      expect(find.text('Highpass'), findsNothing);
      expect(find.text('Menu'), findsOneWidget);
    }
  });

  testWidgets('it stays clear of the edges and the notch, whatever corner it '
      'opens from', (tester) async {
    const screen = Size(667, 375);
    const notch = FakeViewPadding(left: 59, right: 59, bottom: 21);
    const clear = Rect.fromLTRB(59, 8, 667 - 59, 375 - 21);
    for (final corner in [
      Alignment.topLeft,
      Alignment.topRight,
      Alignment.bottomLeft,
      Alignment.bottomRight,
      Alignment.center,
    ]) {
      await pumpUi(
        tester,
        size: screen,
        Align(alignment: corner, child: menu()),
      );
      tester.view.viewPadding = notch;
      await tester.tap(find.text('Menu'));
      await tester.pump();
      final list = tester.getRect(find.byType(QnMenuList));
      expect(clear.expandToInclude(list), clear, reason: '$corner: $list');
      expect(tester.takeException(), isNull);
      // On a low screen it may cover its button, so it is not closed there.
      await tester.sendKeyEvent(LogicalKeyboardKey.escape);
      await tester.pump();
    }
  });

  testWidgets('a popover moves above the keyboard', (tester) async {
    await pumpUi(
      tester,
      Align(
        alignment: Alignment.bottomLeft,
        child: QnPopover(
          width: 200,
          anchor: (context, controller) =>
              QnButton(label: 'Open', onPressed: controller.open),
          content: (context, _) =>
              const SizedBox(height: 100, child: Text('Content')),
        ),
      ),
    );
    await tester.tap(find.text('Open'));
    await tester.pump();
    tester.view.viewInsets = const FakeViewPadding(bottom: 200);
    await tester.pump();
    expect(
      tester.getRect(find.text('Content')).bottom,
      lessThanOrEqualTo(402 - 200),
    );
  });

  testWidgets('a long press opens a context menu at the finger', (
    tester,
  ) async {
    Offset? asked;
    await pumpUi(
      tester,
      SizedBox(
        width: 400,
        height: 200,
        child: QnContextMenu(
          entries: (context, position) {
            asked = position;
            return [
              QnMenuItem(label: 'Delete', onPressed: () => done.add('delete')),
            ];
          },
          child: const ColoredBox(color: Color(0xFF000000)),
        ),
      ),
    );
    final area = tester.getRect(find.byType(QnContextMenu));
    await tester.longPressAt(area.topLeft + const Offset(100, 50));
    await tester.pump();
    expect(asked, const Offset(100, 50));
    final list = tester.getRect(find.byType(QnMenuList));
    expect(list.left, greaterThan(area.left + 100));
    expect(list.left, lessThan(area.left + 130));
    await tester.tap(find.text('Delete'));
    await tester.pump();
    expect(done, ['delete']);
  });

  testWidgets('a finger beside the menu of a point only closes it', (
    tester,
  ) async {
    await pumpUi(
      tester,
      SizedBox(
        width: 400,
        height: 200,
        child: QnContextMenu(
          entries: (_, _) => [QnMenuItem(label: 'Delete', onPressed: () {})],
          child: GestureDetector(
            onTap: () => done.add('row'),
            onHorizontalDragStart: (_) => done.add('drag'),
            child: const ColoredBox(color: Color(0xFF000000)),
          ),
        ),
      ),
    );
    final area = tester.getRect(find.byType(QnContextMenu));
    final beside = area.topLeft + const Offset(300, 20);
    Future<void> open() async {
      await tester.longPressAt(area.topLeft + const Offset(20, 100));
      await tester.pump();
      expect(find.byType(QnMenuList), findsOneWidget);
    }

    await open();
    await tester.tapAt(beside);
    await tester.pump();
    expect(find.byType(QnMenuList), findsNothing);
    await open();
    await tester.dragFrom(beside, const Offset(-60, 0));
    await tester.pump();
    expect(find.byType(QnMenuList), findsNothing);
    expect(done, isEmpty);
    await tester.tapAt(beside);
    expect(done, ['row']);
  });

  testWidgets('a mouse opens a menu with the second button, and a click beside '
      'it only closes it', (tester) async {
    await pumpUi(
      tester,
      SizedBox(
        width: 400,
        height: 200,
        child: QnContextMenu(
          entries: (_, _) => [QnMenuItem(label: 'Delete', onPressed: () {})],
          child: GestureDetector(
            onTap: () => done.add('row'),
            child: const ColoredBox(color: Color(0xFF000000)),
          ),
        ),
      ),
    );
    final area = tester.getRect(find.byType(QnContextMenu));
    Future<void> click(Offset at, {int buttons = kPrimaryButton}) async {
      await tester.tapAt(
        area.topLeft + at,
        kind: PointerDeviceKind.mouse,
        buttons: buttons,
      );
      await tester.pump();
    }

    await click(const Offset(100, 50), buttons: kSecondaryButton);
    final first = tester.getTopLeft(find.byType(QnMenuList));
    await click(const Offset(20, 100), buttons: kSecondaryButton);
    expect(tester.getTopLeft(find.byType(QnMenuList)).dx, lessThan(first.dx));
    await click(const Offset(300, 20));
    expect(find.byType(QnMenuList), findsNothing);
    expect(done, isEmpty);
    await click(const Offset(300, 20));
    expect(done, ['row']);
  });
}
