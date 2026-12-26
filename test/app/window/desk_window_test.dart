import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/app/window/desk_window.dart';
import 'package:quakeneko_pocket/core/window/desk_host.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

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

  testWidgets('nothing of one desk shows in another', (tester) async {
    final host = DeskHost(FakeEngineHub());
    addTearDown(host.dispose);
    final first = await host.open();
    final second = await host.open();
    host.show(first);
    await pumpInWindow(
      tester,
      FakeWindow(),
      ChangeNotifierProvider.value(
        value: host,
        child: const DeskWindow(child: _Page()),
      ),
    );
    ScrollPosition position() =>
        tester.state<ScrollableState>(find.byType(Scrollable).first).position;
    expect(find.text('manual-1'), findsOneWidget);
    await tester.tap(find.text('taps 0'));
    await tester.drag(find.byType(ListView), const Offset(0, -150));
    await tester.pumpAndSettle();
    expect(find.text('taps 1'), findsOneWidget);
    expect(position().pixels, greaterThan(0));

    host.show(second);
    await tester.pump();
    // One page only: that of the first is not there, not even unseen.
    expect(find.byType(_Page, skipOffstage: false), findsOneWidget);
    expect(find.text('manual-2'), findsOneWidget);
    expect(find.text('taps 0'), findsOneWidget);
    expect(position().pixels, 0);

    await host.close(second);
    await tester.pump();
    expect(find.byType(_Page, skipOffstage: false), findsNothing);
  });
}

/// Has a state of its own, and a list whose position the route would keep.
class _Page extends StatefulWidget {
  const _Page();

  @override
  State<_Page> createState() => _PageState();
}

class _PageState extends State<_Page> {
  late final String _label = context.read<WindowScope>().window.label;
  int _taps = 0;

  @override
  Widget build(BuildContext context) => Material(
    child: Column(
      children: [
        Text(_label),
        TextButton(
          onPressed: () => setState(() => _taps += 1),
          child: Text('taps $_taps'),
        ),
        Expanded(
          child: QnKeepScroll(
            id: 'list',
            child: ListView.builder(
              itemCount: 100,
              itemExtent: 40,
              itemBuilder: (_, index) => Text('$index'),
            ),
          ),
        ),
      ],
    ),
  );
}
