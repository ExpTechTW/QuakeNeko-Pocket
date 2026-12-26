import 'dart:async';

import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_actions.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/shared/shell/workspace_shell.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

import '../ui/pump.dart';

const Size phone = Size(874, 402);
const Size tablet = Size(1366, 1024);
const Size portrait = Size(402, 874);

void main() {
  late WorkspaceController workspace;
  late int drags;
  late int builds;

  setUp(() {
    drags = 0;
    builds = 0;
  });

  Future<void> pump(
    WidgetTester tester,
    Size size, {
    bool folded = true,
    List<LeftTab> tabs = const [LeftTab.channels, LeftTab.map],
  }) async {
    workspace = WorkspaceController(
      initial: WorkspaceState.monitor(folded: folded)
          .setLeft(tab: LeftTab.channels),
      now: () => 1794282200,
    );
    addTearDown(workspace.dispose);
    await pumpUi(
      tester,
      WorkspaceShell(
        workspace: workspace,
        labels: const ShellLabels(
          collapseLeft: 'Fold left',
          expandLeft: 'Unfold left',
          collapseRight: 'Fold right',
          expandRight: 'Unfold right',
        ),
        topBar: const Text('Top'),
        statusBar: const Text('Status'),
        center: GestureDetector(
          key: const ValueKey('waves'),
          behavior: HitTestBehavior.opaque,
          onScaleStart: (_) => drags++,
        ),
        leftTabs: [
          for (final tab in tabs)
            ShellTab(
              id: tab,
              label: tab.name,
              icon: tab == LeftTab.map ? Icons.map_outlined : Icons.sensors,
              keepAlive: tab == LeftTab.map,
              builder: (context, {required visible}) {
                builds++;
                return _Content('${tab.name} content', visible: visible);
              },
            ),
        ],
        right: ShellTab(
          id: RightTab.event,
          label: 'events',
          icon: Icons.list,
          builder: (context, {required visible}) => const Text('event list'),
        ),
        modal: (context, _) => QnModalFrame(
          title: 'Sure?',
          onClose: workspace.closeModal,
          child: const SizedBox(),
        ),
      ),
      size: size,
      center: false,
    );
  }

  Rect waves(WidgetTester tester) =>
      tester.getRect(find.byKey(const ValueKey('waves')));

  group('on a phone', () {
    testWidgets('a rail icon opens the panel on its tab, over the waves', (
      tester,
    ) async {
      await pump(tester, phone);
      final before = waves(tester);
      expect(find.text('map content'), findsNothing);
      await tester.tap(find.byIcon(Icons.map_outlined));
      await tester.pump();
      expect(workspace.state.left.tab, LeftTab.map);
      expect(workspace.state.left.collapsed, isFalse);
      expect(find.text('map content'), findsOneWidget);
      expect(waves(tester), before);
    });

    testWidgets('a tap on the waves closes it, a drag goes through', (
      tester,
    ) async {
      await pump(tester, phone, folded: false);
      expect(workspace.state.left.collapsed, isFalse);
      await tester.dragFrom(const Offset(437, 200), const Offset(60, 0));
      await tester.pump();
      expect(drags, 1);
      expect(workspace.state.left.collapsed, isFalse);
      await tester.tapAt(const Offset(437, 200));
      await tester.pump(const Duration(milliseconds: 400));
      expect(workspace.state.left.collapsed, isTrue);
      expect(workspace.state.eventPanel.collapsed, isTrue);
    });

    testWidgets('there is no edge to drag', (tester) async {
      await pump(tester, phone, folded: false);
      final width = workspace.state.leftWidth;
      await tester.dragFrom(const Offset(340, 200), const Offset(80, 0));
      expect(workspace.state.leftWidth, width);
    });

    testWidgets('an open panel ends above the keyboard', (tester) async {
      await pump(tester, phone, folded: false);
      final before = waves(tester);
      tester.view.viewInsets = const FakeViewPadding(bottom: 210);
      await tester.pump();
      expect(waves(tester), before);
      final panel = find
          .ancestor(
            of: find.text('channels content'),
            matching: find.byType(Offstage),
          )
          // The first is the tab's own, the next the panel's.
          .at(1);
      expect(tester.getRect(panel).bottom, lessThanOrEqualTo(402 - 210 + 0.01));
    });
  });

  group('on a tablet', () {
    testWidgets('an edge follows the finger and is stored once', (
      tester,
    ) async {
      await pump(tester, tablet, folded: false);
      final widths = <double>[];
      workspace
          .slice((state) => state.leftWidth)
          .addListener(() => widths.add(workspace.state.leftWidth));
      final start = waves(tester).left;
      expect(start, workspace.state.leftWidth);
      final built = builds;
      final finger = await tester.startGesture(Offset(start, 500));
      await finger.moveBy(const Offset(30, 0));
      await finger.moveBy(const Offset(30, 0));
      await tester.pump();
      expect(waves(tester).left, greaterThan(start + 20));
      // The content is laid out again, not built again.
      expect(builds, built);
      expect(widths, isEmpty);
      // Past the limit and back: the edge is under the finger again.
      await finger.moveBy(const Offset(900, 0));
      await tester.pump();
      expect(waves(tester).left, leftWidthLimits.max);
      await finger.moveBy(const Offset(-900, 0));
      await finger.up();
      await tester.pump(const Duration(milliseconds: 400));
      expect(widths, hasLength(1));
      expect(waves(tester).left, closeTo(start + 60, 0.01));
    });

    testWidgets('a double tap on the edge resets the width', (tester) async {
      await pump(tester, tablet, folded: false);
      workspace.setRightWidth(500);
      await tester.pump();
      final at = Offset(waves(tester).right, 500);
      expect(at.dx, 1366 - 500);
      await tester.tapAt(at);
      await tester.pump(const Duration(milliseconds: 60));
      await tester.tapAt(at);
      await tester.pump();
      expect(workspace.state.rightWidth, rightWidthLimits.initial);
      await tester.pump(const Duration(milliseconds: 400));
    });

    testWidgets('a panel that folds, or a window that turns, ends the drag', (
      tester,
    ) async {
      await pump(tester, tablet, folded: false);
      final finger = await tester.startGesture(Offset(waves(tester).left, 500));
      await finger.moveBy(const Offset(80, 0));
      await tester.pump();
      workspace.setLeft(collapsed: true);
      await tester.pump();
      expect(tester.takeException(), isNull);
      expect(waves(tester).left, lessThan(60));
      await finger.up();
      workspace.setLeft(collapsed: false);
      await tester.pump();
      final again = await tester.startGesture(Offset(waves(tester).left, 500));
      await again.moveBy(const Offset(80, 0));
      await tester.pump();
      tester.view.physicalSize = const Size(1024, 1366);
      await tester.pump();
      expect(tester.takeException(), isNull);
      await again.up();
      tester.view.physicalSize = tablet;
      await tester.pump(const Duration(milliseconds: 400));
      expect(waves(tester).left, workspace.state.leftWidth);
    });

    testWidgets('typing does not turn it into a phone', (tester) async {
      await pump(tester, tablet, folded: false);
      final before = waves(tester);
      tester.view.viewInsets = const FakeViewPadding(bottom: 500);
      await tester.pump();
      expect(waves(tester), before);
    });
  });

  testWidgets('upright, the panels are bars under the waves', (tester) async {
    await pump(tester, portrait);
    expect(waves(tester).width, 402);
    expect(find.text('channels').hitTestable(), findsOneWidget);
    await tester.tap(find.text('map').hitTestable());
    await tester.pump();
    expect(find.text('map content'), findsOneWidget);
    expect(
      tester.getRect(find.text('map content')).top,
      greaterThan(waves(tester).bottom),
    );
    await tester.tap(find.byIcon(Icons.expand_more));
    await tester.pump();
    expect(workspace.state.left.collapsed, isTrue);
  });

  testWidgets('a tab that is kept survives a fold; another is built again', (
    tester,
  ) async {
    await pump(tester, tablet, folded: false);
    State<_Content> state(String text) => tester.state(
      find.ancestor(
        of: find.text(text, skipOffstage: false),
        matching: find.byType(_Content, skipOffstage: false),
      ),
    );
    final stations = state('channels content');
    // The map is not made before somebody looks at it.
    expect(find.text('map content', skipOffstage: false), findsNothing);
    workspace.setLeft(tab: LeftTab.map);
    await tester.pump();
    final map = state('map content');
    expect(stations.mounted, isFalse);
    workspace.setLeft(collapsed: true);
    await tester.pump();
    expect(find.text('map content'), findsNothing);
    expect(state('map content'), same(map));
    expect((map.widget).visible, isFalse);
    workspace.setLeft(collapsed: false);
    await tester.pump();
    expect(state('map content'), same(map));
    expect((map.widget).visible, isTrue);
  });

  testWidgets('a tab this window does not have shows the first one', (
    tester,
  ) async {
    await pump(tester, tablet, folded: false);
    workspace.setLeft(tab: LeftTab.data);
    await tester.pump();
    expect(find.text('channels content'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the crosshair and the time window do not build the shell', (
    tester,
  ) async {
    await pump(tester, tablet, folded: false);
    final built = builds;
    workspace
      ..setCursor(const Cursor(t: 1794282100))
      ..setWindow(const FixedWindow(1794282000, 1794282100));
    await tester.pump();
    expect(builds, built);
  });

  testWidgets('the dialog is the workspace modal', (tester) async {
    await pump(tester, phone);
    workspace.openModal(
      const WorkspaceModal.confirm(ConfirmAction.clearWorkspace()),
    );
    await tester.pump();
    expect(find.text('Sure?'), findsOneWidget);
    unawaited(tester.binding.handlePopRoute());
    await tester.pump();
    expect(workspace.state.modal, isNull);
    expect(find.text('Sure?'), findsNothing);
  });
}

class _Content extends StatefulWidget {
  const _Content(this.text, {required this.visible});

  final String text;
  final bool visible;

  @override
  State<_Content> createState() => _ContentState();
}

class _ContentState extends State<_Content> {
  @override
  Widget build(BuildContext context) => Text(widget.text);
}
