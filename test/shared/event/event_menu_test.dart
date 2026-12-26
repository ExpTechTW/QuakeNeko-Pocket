import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/message.dart';
import 'package:quakeneko_pocket/core/engine/session/engine_session.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/event/event_menu.dart';
import 'package:quakeneko_pocket/shared/event/event_message_line.dart';
import 'package:quakeneko_pocket/shared/event/event_state_chip.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

import '../../core/engine/notices.dart';
import '../../support/window_harness.dart';

void main() {
  late FakeWindow window;
  late List<String> shared;
  late AppLocalizations l10n;
  Object? refusal;
  var manual = 0;

  Future<void> show(
    WidgetTester tester, [
    Map<String, Object?> over = const {},
  ]) async {
    window.engine.addNotice(notice('event', {'event': eventView(over)}));
    await tester.pumpAndSettle();
  }

  Future<void> open(
    WidgetTester tester, {
    WindowMode mode = WindowMode.desk,
    Map<String, Object?> event = const {},
  }) async {
    window = FakeWindow(mode: mode);
    shared = [];
    refusal = null;
    manual = 0;
    l10n = await pumpInWindow(
      tester,
      window,
      Material(
        child: Align(
          alignment: Alignment.topRight,
          child: Builder(
            builder: (context) => EventMenu(
              event: context.select<EngineSession, EventView?>(
                (session) => session.state.event,
              ),
              onOpenSaved: () {},
              onOpenManual: mode == WindowMode.live ? () => manual++ : null,
              share: (path, {origin}) async {
                if (refusal case final refusal?) throw refusal;
                shared.add(path);
              },
            ),
          ),
        ),
      ),
    );
    await show(tester, event);
    await tester.tap(find.byType(EventMenu));
    await tester.pumpAndSettle();
  }

  Object? sent() => window.engine.lastArgs('event_command')?['cmd'];

  Map<String, Object?> exported(String format) => {
    'message': {
      'key': 'event.exported',
      'args': {'format': format, 'path': '/events/a.xml'},
    },
  };

  testWidgets('an exported file goes to the share sheet, once', (tester) async {
    await open(tester);
    await tester.tap(find.text(l10n.eventpanelExport));
    await tester.pumpAndSettle();
    await tester.tap(find.text('QuakeML'));
    await tester.pumpAndSettle();
    expect(sent(), {'type': 'export_event', 'format': 'quakeml'});
    // The event had to be saved first; and a message of an older export.
    await show(tester, {
      'message': {'key': 'event.saved', 'args': <String, Object?>{}},
    });
    await show(tester, exported('hypo71'));
    expect(shared, isEmpty);
    await show(tester, exported('quakeml'));
    await show(tester, exported('quakeml'));
    expect(shared, ['/events/a.xml']);
  });

  testWidgets('an export that failed shares nothing', (tester) async {
    await open(tester);
    await tester.tap(find.text(l10n.eventpanelExport));
    await tester.pumpAndSettle();
    await tester.tap(find.text('JSON'));
    await show(tester, {
      'message': {'key': 'event.export_failed', 'args': <String, Object?>{}},
    });
    await show(tester, exported('json'));
    expect(shared, isEmpty);
  });

  testWidgets('a share sheet that fails says so', (tester) async {
    await open(tester);
    refusal = 'no sheet';
    await tester.tap(find.text(l10n.eventpanelExport));
    await tester.pumpAndSettle();
    await tester.tap(find.text('JSON'));
    await show(tester, exported('json'));
    expect(find.text(l10n.filesShareFailed(error: 'no sheet')), findsOneWidget);
  });

  testWidgets('the desk makes, saves and removes events', (tester) async {
    await open(tester);
    expect(find.text(l10n.modeAnalyzeInManual), findsNothing);
    await tester.tap(find.text(l10n.eventpanelSave));
    await tester.pumpAndSettle();
    expect(sent(), {'type': 'save_event'});
    await tester.tap(find.byType(EventMenu));
    await tester.pumpAndSettle();
    // The event has edits, so the desk asks first.
    await tester.ensureVisible(find.text(l10n.eventsRemoveAll));
    await tester.tap(find.text(l10n.eventsRemoveAll));
    await tester.pumpAndSettle();
    expect(
      window.scope.workspace.state.modal,
      const WorkspaceModal.confirm(
        ConfirmAction.removeEvent(id: 'e1', keepPicks: false),
      ),
    );
  });

  testWidgets('a running job blocks it, with the reason', (tester) async {
    await open(tester, event: {'pending': 'locating', 'origin': null});
    window.engine.calls.clear();
    await tester.tap(find.text(l10n.eventpanelSave));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text(l10n.eventBusy), findsOneWidget);
    expect(sent(), isNull);
    await tester.pumpAndSettle();
    await tester.tap(find.text(l10n.shareButton));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text(l10n.shareLocateFirst), findsOneWidget);
    expect(window.scope.workspace.state.modal, isNull);
    await tester.pumpAndSettle();
  });

  testWidgets('the monitor wall hands its event to the desk', (tester) async {
    await open(tester, mode: WindowMode.live);
    expect(find.text(l10n.eventpanelNew), findsNothing);
    expect(find.text(l10n.eventsClear), findsNothing);
    expect(find.text(l10n.eventsRemoveKeep), findsNothing);
    await tester.tap(find.text(l10n.modeAnalyzeInManual));
    expect(manual, 1);
  });

  testWidgets('the chip and the message say how the event is', (tester) async {
    window = FakeWindow(mode: WindowMode.desk);
    final event = EventView.fromJson(eventView({'path': 'a.json'}));
    Future<void> pump(EventView? event, MessageView? message) => pumpInWindow(
      tester,
      window,
      Material(
        child: Column(
          children: [EventStateChip(event), EventMessageLine(message)],
        ),
      ),
      language: AppLanguage.zhTW,
    );
    await pump(event, const MessageView(key: 'event.no_such_event'));
    expect(find.text('未儲存'), findsOneWidget);
    final line = tester.widget<SelectableText>(find.byType(SelectableText));
    expect(line.style!.color, QnColors.of(Brightness.dark).danger);
    await pump(event.copyWith(dirty: false), null);
    expect(find.textContaining('已儲存 a.json'), findsOneWidget);
    expect(find.byType(SelectableText), findsNothing);
    await pump(null, null);
    expect(find.text('空白'), findsOneWidget);
  });
}
