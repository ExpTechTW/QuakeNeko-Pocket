import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/shared/shell/fitting_row.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

import '../ui/pump.dart';

void main() {
  late List<List<String>> moves;
  late List<String> done;
  setUp(() {
    moves = [];
    done = [];
  });

  FittingGroup<String> group(String id, {double width = 100}) => FittingGroup(
    id: id,
    separator: false,
    child: SizedBox(
      width: width,
      child: QnButton(label: id, onPressed: () => done.add(id)),
    ),
    entries: (_) => [
      QnMenuItem(label: '$id entry', onPressed: () => done.add('$id entry')),
    ],
  );

  Widget row(
    double width, {
    Map<String, double> groups = const {'a': 100, 'b': 100, 'c': 100},
    bool primary = false,
    bool reserveMore = true,
    Widget? status,
  }) => SizedBox(
    width: width,
    child: FittingRow<String>(
      moreLabel: 'More',
      leading: const SizedBox(width: 60, child: Text('Time')),
      // Reading order is not the priority: b is the most essential.
      priority: const ['b', 'a', 'c'],
      reserveMore: reserveMore,
      groups: [
        for (final MapEntry(:key, :value) in groups.entries)
          group(key, width: value),
      ],
      primary: primary
          ? FittingPrimary(
              after: 'a',
              whole: QnButton(label: 'Pick', onPressed: () => done.add('pick')),
              icon: QnButton.icon(
                icon: Icons.auto_fix_high,
                tooltip: 'Pick',
                onPressed: () => done.add('pick icon'),
              ),
            )
          : null,
      status: status,
      onMoved: moves.add,
    ),
  );

  Finder more() => find.byIcon(Icons.more_horiz).hitTestable();

  testWidgets('stands in reading order and has no menu while all fits', (
    tester,
  ) async {
    await pumpUi(tester, row(500));
    final x = [
      for (final id in ['a', 'b', 'c']) tester.getTopLeft(find.text(id)).dx,
    ];
    expect(x, orderedEquals([...x]..sort()));
    expect(more(), findsNothing);
    expect(moves, isEmpty);
  });

  testWidgets('a group that does not fit is in the menu, in the same frame', (
    tester,
  ) async {
    await pumpUi(tester, row(300));
    // 60 + 38 of 300 are taken: two groups fit, and c goes first.
    expect(find.text('c').hitTestable(), findsNothing);
    expect(find.text('a').hitTestable(), findsOneWidget);
    expect(moves, [
      ['c'],
    ]);
    await tester.tap(more());
    await tester.pump();
    await tester.tap(find.text('c entry'));
    await tester.pump();
    expect(done, ['c entry']);
    expect(find.text('c entry'), findsNothing);

    // A label that grows moves a group in the frame it grows in.
    await pumpUi(
      tester,
      row(300, groups: const {'a': 100, 'b': 130, 'c': 100}),
    );
    expect(find.text('a').hitTestable(), findsNothing);
    expect(moves.last, ['a', 'c']);
  });

  testWidgets('what moved cannot be reached by the reader or the keyboard', (
    tester,
  ) async {
    final semantics = tester.ensureSemantics();
    await pumpUi(tester, row(300));
    await tester.pump();
    expect(find.semantics.byLabel('c'), findsNothing);
    expect(find.semantics.byLabel('b'), findsOne);
    expect(find.semantics.byLabel('More'), findsOne);
    await pumpUi(tester, row(500));
    await tester.pump();
    expect(find.semantics.byLabel('c'), findsOne);
    expect(find.semantics.byLabel('More'), findsNothing);
    semantics.dispose();
  });

  testWidgets('the open menu follows, and closes once all fits', (
    tester,
  ) async {
    await pumpUi(tester, row(300));
    await tester.tap(more());
    await tester.pump();
    expect(find.text('a entry'), findsNothing);
    await pumpUi(tester, row(200));
    await tester.pump();
    expect(find.text('a entry'), findsOneWidget);
    await pumpUi(tester, row(500));
    await tester.pump();
    expect(find.text('c entry'), findsNothing);
    // It does not come back with the next group that moves.
    await pumpUi(tester, row(300));
    await tester.pump();
    expect(find.text('c entry'), findsNothing);
  });

  testWidgets('the primary action never moves; it gives up its label', (
    tester,
  ) async {
    await pumpUi(tester, row(500, primary: true));
    expect(find.text('Pick').hitTestable(), findsOneWidget);
    expect(
      tester.getTopLeft(find.text('Pick')).dx,
      allOf(
        greaterThan(tester.getTopLeft(find.text('a')).dx),
        lessThan(tester.getTopLeft(find.text('b')).dx),
      ),
    );
    await pumpUi(tester, row(150, primary: true));
    expect(find.text('Pick').hitTestable(), findsNothing);
    await tester.tap(find.byIcon(Icons.auto_fix_high).hitTestable());
    expect(done, ['pick icon']);
    expect(moves.last, ['b', 'a', 'c']);
  });

  testWidgets('the status shows only in room to spare', (tester) async {
    const status = SizedBox(width: 80, child: Text('Reviewed'));
    await pumpUi(tester, row(500, status: status));
    expect(find.text('Reviewed').hitTestable(), findsOneWidget);
    await pumpUi(tester, row(420, status: status));
    expect(find.text('Reviewed').hitTestable(), findsNothing);
    expect(moves, isEmpty);
  });

  testWidgets('narrower than what never moves, it squeezes and does not '
      'overflow', (tester) async {
    for (final width in [120.0, 80.0, 40.0]) {
      await pumpUi(tester, row(width, primary: true));
      expect(tester.takeException(), isNull, reason: '$width');
    }
  });

  testWidgets('a menu without a place of its own appears when it is needed', (
    tester,
  ) async {
    await pumpUi(tester, row(360, reserveMore: false));
    expect(more(), findsNothing);
    expect(moves, isEmpty);
    await pumpUi(tester, row(359, reserveMore: false));
    expect(more(), findsOneWidget);
    expect(moves, [
      ['c'],
    ]);
  });
}
