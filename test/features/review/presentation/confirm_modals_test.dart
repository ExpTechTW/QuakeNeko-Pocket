import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/engine_notice.dart';
import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/review/presentation/confirm_modals.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

import '../../../core/engine/notices.dart';
import '../../../support/window_harness.dart';
import '../review_harness.dart';

/// The page's modal slot, as the shell draws it.
class _Slot extends StatelessWidget {
  const _Slot(this.workspace);

  final WorkspaceController workspace;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: workspace,
    builder: (context, _) => QnModalHost(
      onClose: workspace.closeModal,
      modal: switch (workspace.state.modal) {
        final modal? => reviewModal(modal),
        null => null,
      },
      child: const SizedBox.expand(),
    ),
  );
}

void main() {
  testOnScreens('asks before edits are lost', (tester, size, language) async {
    final window = FakeWindow(mode: WindowMode.desk);
    final l10n = await pumpInWindow(
      tester,
      window,
      _Slot(window.scope.workspace),
      size: size,
      language: language,
    );
    await say(
      tester,
      window,
      deskNotice([deskEvent(1, dirty: true), deskEvent(2, dirty: true)]),
    );
    window.scope.events.run(const ConfirmAction.clearWorkspace());
    await tester.pump();
    expect(
      find.text(
        l10n.confirmUnsavedMany(events: '#1${l10n.confirmSeparator}#2'),
      ),
      findsOneWidget,
    );
    await tester.tap(find.text(l10n.confirmSaveContinue));
    await tester.pump();
    expect(eventCommands(window), [
      {'type': 'save_event'},
      {'type': 'select_event', 'id': 'e2'},
      {'type': 'save_event'},
    ]);
    await say(
      tester,
      window,
      deskNotice(
        [deskEvent(1, dirty: true), deskEvent(2)],
        more: {
          'message': {'key': 'event.busy'},
        },
      ),
    );
    // As it was asked, with what the engine says about the save.
    expect(find.textContaining('#1${l10n.confirmSeparator}#2'), findsOneWidget);
    expect(find.text(l10n.eventBusy), findsOneWidget);
    await say(tester, window, deskNotice([deskEvent(1), deskEvent(2)]));
    expect(find.text(l10n.confirmTitle), findsNothing);
    expect(eventCommands(window).last, {'type': 'clear_workspace'});
  });

  testWidgets('removing asks about that event only', (tester) async {
    final window = FakeWindow(mode: WindowMode.desk);
    final l10n = await pumpInWindow(
      tester,
      window,
      _Slot(window.scope.workspace),
    );
    await say(
      tester,
      window,
      deskNotice([deskEvent(1, dirty: true), deskEvent(2, dirty: true)]),
    );
    const remove = ConfirmAction.removeEvent(id: 'e2', keepPicks: true);
    window.scope.events.run(remove);
    await tester.pump();
    expect(find.text(l10n.confirmUnsavedOne(events: '#2')), findsOneWidget);
    await tester.tap(find.text(l10n.confirmDiscard));
    await tester.pump();
    expect(find.text(l10n.confirmTitle), findsNothing);
    expect(eventCommands(window), [
      {'type': 'remove_event', 'id': 'e2', 'keep_picks': true},
    ]);

    window.scope.events.run(remove);
    await tester.pump();
    await tester.tap(find.text(l10n.confirmSaveContinue));
    await tester.pump();
    expect(eventCommands(window).skip(1), [
      {'type': 'select_event', 'id': 'e2'},
      {'type': 'save_event'},
      {'type': 'select_event', 'id': 'e1'},
    ]);
    await tester.tap(find.text(l10n.confirmCancel));
    await tester.pump();
    await say(tester, window, deskNotice([deskEvent(1, dirty: true)]));
    expect(eventCommands(window), hasLength(4));
  });

  testOnScreens('asks before manual picks are cleared', (
    tester,
    size,
    language,
  ) async {
    final window = FakeWindow(mode: WindowMode.desk);
    final l10n = await pumpInWindow(
      tester,
      window,
      _Slot(window.scope.workspace),
      size: size,
      language: language,
    );
    window.scope.workspace.openModal(
      const WorkspaceModal.confirmAutopick(
        manualCount: 7,
        command: EventCommand.undo(),
      ),
    );
    await tester.pump();
    expect(find.text(l10n.confirmAutopickBody(n: '7')), findsOneWidget);
    await tester.tap(find.text(l10n.confirmAutopickConfirm));
    await tester.pump();
    await tester.pump();
    expect(window.scope.workspace.state.modal, isNull);
    expect(eventCommands(window), [
      {'type': 'clear_workspace'},
      {'type': 'undo'},
    ]);
  });

  testOnScreens('asks before an automatic event is deleted', (
    tester,
    size,
    language,
  ) async {
    final window = FakeWindow();
    final l10n = await pumpInWindow(
      tester,
      window,
      _Slot(window.scope.workspace),
      size: size,
      language: language,
    );
    await say(
      tester,
      window,
      EngineNotice(
        type: 'auto_events',
        data: {
          'items': [autoItem('qn-a')],
        },
      ),
    );
    window.scope.workspace.openModal(const WorkspaceModal.deleteAuto('qn-a'));
    await tester.pump();
    expect(find.text(l10n.monitorDeleteBody), findsOneWidget);
    expect(find.text('ML 3.4'), findsOneWidget);
    expect(find.text('r1'), findsOneWidget);
    await tester.tap(find.text(l10n.monitorDeleteConfirm));
    await tester.pump();
    expect(window.engine.lastArgs('monitor_command'), {
      'cmd': {'type': 'monitor_delete', 'id': 'qn-a'},
    });
    expect(window.scope.workspace.state.modal, isNull);
  });

  test('leaves the other dialogs to the other features', () {
    expect(reviewModal(const WorkspaceModal.responseImport([])), isNull);
  });
}
