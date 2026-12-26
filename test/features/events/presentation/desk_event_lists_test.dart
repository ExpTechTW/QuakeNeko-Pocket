import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/review.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/events/presentation/desk_event_lists.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

import '../../../core/engine/notices.dart';
import '../../../support/window_harness.dart';
import '../support.dart';

/// Two events located in the loaded data, the second one current.
Map<String, Object?> _twoEvents([Map<String, Object?> over = const {}]) {
  final located = (eventView()['events']! as List).single as Map;
  return eventView({
    'current_id': 'e2',
    'events': [
      {...located, 'id': 'e1', 'number': 1, 'time': at},
      {...located, 'id': 'e2', 'number': 2, 'time': at + 60},
    ],
    ...over,
  });
}

void main() {
  late List<(double, double)> picked;

  setUp(() => picked = []);

  Future<(FakeWindow, AppLocalizations)> open(
    WidgetTester tester, {
    Size size = const Size(844, 390),
    AppLanguage language = AppLanguage.en,
    Map<String, Object?>? event,
  }) async {
    final window = FakeWindow(mode: WindowMode.desk);
    final l10n = await pumpInWindow(
      tester,
      window,
      size: size,
      language: language,
      Scaffold(
        body: SingleChildScrollView(
          child: DeskEventLists(onPickTime: (t0, t1) => picked.add((t0, t1))),
        ),
      ),
    );
    listNotices().forEach(window.engine.addNotice);
    window.engine.addNotice(notice('event', {'event': event ?? _twoEvents()}));
    await tester.pump();
    await tester.pump();
    return (window, l10n);
  }

  testWidgets('a detected event becomes current and shows its waves', (
    tester,
  ) async {
    final (window, l10n) = await open(tester);
    expect(find.text(l10n.eventsMultiCount(n: 2)), findsOneWidget);
    await tester.tap(find.text('#1'));
    expect(window.engine.lastArgs('event_command'), {
      'cmd': EventCommand.selectEvent('e1').toJson(),
    });
    final page = window.scope.workspace.state;
    expect(page.window, FixedWindow(at - 25, at + 125));
    expect(page.mapFocus, isA<MapFocusPoint>());
  });

  testWidgets('a running job withholds the choice', (tester) async {
    final (window, l10n) = await open(
      tester,
      event: _twoEvents({'pending': 'locate'}),
    );
    await tester.tap(find.text('#1'));
    await tester.pump(const Duration(milliseconds: 300));
    expect(find.text(l10n.eventsBusy), findsOneWidget);
    // Nothing after the list it asked for when it opened.
    expect(window.engine.lastArgs('event_command'), {
      'cmd': const EventCommand.listSavedEvents().toJson(),
    });
    await tester.pump(const Duration(seconds: 5));
  });

  testWidgets('a catalogue row gives the history query its time', (
    tester,
  ) async {
    final (window, l10n) = await open(tester);
    // Folded until the user opens it.
    expect(find.text('mb 4.2'), findsNothing);
    await tester.tap(find.text(l10n.eventsCatalog));
    await tester.pump();
    await tester.ensureVisible(find.text('mb 4.2'));
    await tester.tap(find.text('mb 4.2'));
    final (:t0, :t1) = reviewWindow(at);
    expect(picked, [(t0, t1)]);
    // Nothing after the list it asked for when it opened.
    expect(window.engine.lastArgs('event_command'), {
      'cmd': const EventCommand.listSavedEvents().toJson(),
    });
  });

  testWidgets('says that nothing was found', (tester) async {
    final (_, l10n) = await open(tester, event: {'current_id': 'e1'});
    expect(find.text(l10n.eventsDetectedNone), findsOneWidget);
  });

  for (final (name, size) in testSizes) {
    for (final language in [AppLanguage.en, AppLanguage.zhTW]) {
      testWidgets('fits $name in ${language.name}', (tester) async {
        final (_, l10n) = await open(tester, size: size, language: language);
        for (final title in [l10n.eventsCatalog, l10n.eventsSaved]) {
          await tester.ensureVisible(find.text(title));
          await tester.tap(find.text(title));
          await tester.pump();
          expect(tester.takeException(), isNull);
        }
      });
    }
  }
}
