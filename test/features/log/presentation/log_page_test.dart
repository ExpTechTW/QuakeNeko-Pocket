import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/features/log/domain/log_share.dart';
import 'package:quakeneko_pocket/features/log/presentation/log_page.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

import '../../../support/window_harness.dart';

const _tick = Duration(milliseconds: 750);

Map<String, Object?> _entry(int seq, {String level = 'info', String? text}) => {
  'seq': seq,
  'time': '12:00:00.${'$seq'.padLeft(3, '0')}',
  'level': level,
  'target': 'qn_engine::service::live',
  'message': text ?? 'line $seq',
};

/// The engine's ring of lines.
final class _Ring {
  _Ring(this.window) {
    window.engine.answers['log_entries'] = (Map<String, Object?> args) =>
        failure ??
        [
          for (final entry in entries)
            if ((entry['seq']! as int) > (args['after'] as int? ?? 0)) entry,
        ];
    window.engine.answers['log_dir'] = '/logs';
  }

  final FakeWindow window;
  List<Map<String, Object?>> entries = [];
  Exception? failure;

  void add(int seq) => entries.add(_entry(seq));

  int get asked => [
    for (final (name, _) in window.engine.calls)
      if (name == 'log_entries') name,
  ].length;
}

final class _FakeShare implements LogShare {
  bool found = true;
  Exception? failure;
  final List<String> shared = [];

  @override
  Future<bool> newest(String folder, {LogShareOrigin? origin}) async {
    if (failure case final failure?) throw failure;
    shared.add(folder);
    return found;
  }
}

void main() {
  late FakeWindow window;
  late _Ring ring;
  late _FakeShare share;

  setUp(() {
    window = FakeWindow();
    ring = _Ring(window);
    share = _FakeShare();
  });

  Future<AppLocalizations> show(
    WidgetTester tester, {
    Size size = const Size(844, 390),
    AppLanguage language = AppLanguage.en,
  }) async {
    final l10n = await pumpInWindow(
      tester,
      window,
      const LogPage(),
      size: size,
      language: language,
      providers: [Provider<LogShare>.value(value: share)],
    );
    await tester.pump();
    return l10n;
  }

  for (final (name, size) in testSizes) {
    for (final language in [AppLanguage.en, AppLanguage.zhTW]) {
      testWidgets('fits $name in ${language.tag}', (tester) async {
        if (language == AppLanguage.en) {
          tester.platformDispatcher.textScaleFactorTestValue = 1.3;
          addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
        }
        ring.entries = [
          for (var i = 1; i <= 40; i++)
            _entry(
              i,
              level: const ['error', 'warn', 'info', 'debug', 'trace'][i % 5],
              text: 'line $i with a text that goes on and on ' * 4,
            ),
        ];
        await show(tester, size: size, language: language);
        // With the keyboard up a phone has a third of its height left.
        tester.view.viewInsets = FakeViewPadding(bottom: size.height * 0.55);
        addTearDown(tester.view.resetViewInsets);
        await tester.pumpAndSettle();
        expect(tester.takeException(), isNull);
      });
    }
  }

  testWidgets('new lines come at the end, and only new ones are asked for', (
    tester,
  ) async {
    ring
      ..add(1)
      ..add(2);
    await show(tester);
    expect(find.text('line 2'), findsOneWidget);
    expect(find.text('2/2'), findsOneWidget);
    ring.add(3);
    await tester.pump(_tick);
    await tester.pump();
    expect(find.text('line 3'), findsOneWidget);
    expect(window.engine.lastArgs('log_entries'), {'after': 2});
    expect(
      tester.getTopLeft(find.text('line 3')).dy,
      greaterThan(tester.getTopLeft(find.text('line 2')).dy),
    );
  });

  testWidgets('scrolling up holds the lines still; the end lets go', (
    tester,
  ) async {
    ring.entries = [for (var i = 1; i <= 60; i++) _entry(i)];
    await show(tester);
    await tester.pumpAndSettle();
    expect(find.text('line 60'), findsOneWidget);
    await tester.drag(find.byType(ListView), const Offset(0, 300));
    await tester.pumpAndSettle();
    expect(find.text('line 60'), findsNothing);
    final held = tester.getTopLeft(find.text('line 50')).dy;
    for (var i = 61; i <= 70; i++) {
      ring.add(i);
    }
    await tester.pump(_tick);
    await tester.pumpAndSettle();
    expect(tester.getTopLeft(find.text('line 50')).dy, held);
    expect(find.text('60/70'), findsOneWidget);
    await tester.drag(find.byType(ListView), const Offset(0, -400));
    await tester.pumpAndSettle();
    expect(find.text('line 70'), findsOneWidget);
    expect(find.text('70/70'), findsOneWidget);
  });

  testWidgets('filters by level and by text', (tester) async {
    ring.entries = [
      _entry(1, level: 'error'),
      _entry(2),
      _entry(3, level: 'trace'),
    ];
    final l10n = await show(tester);
    await tester.tap(find.text('DEBUG 1'));
    await tester.pumpAndSettle();
    expect(find.text('line 3'), findsOneWidget);
    expect(find.text('line 1'), findsNothing);
    await tester.tap(find.text('${l10n.logAll} 3'));
    await tester.enterText(find.byType(TextField), 'LINE 2');
    await tester.pumpAndSettle();
    expect(find.text('1/3'), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'nowhere');
    await tester.pumpAndSettle();
    expect(find.text(l10n.logEmpty), findsOneWidget);
    await tester.tap(find.widgetWithIcon(QnButton, Icons.close));
    await tester.pumpAndSettle();
    expect(find.text('3/3'), findsOneWidget);
  });

  testWidgets('copies the shown lines, or one of them', (tester) async {
    final copied = <String>[];
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (call) async {
        if (call.method == 'Clipboard.setData') {
          copied.add((call.arguments as Map)['text'] as String);
        }
        return null;
      },
    );
    ring.entries = [_entry(1, level: 'error'), _entry(2)];
    final l10n = await show(tester);
    await tester.tap(find.byIcon(Icons.copy));
    await tester.pump();
    expect(copied.single, contains('[ERROR]'));
    expect(copied.single.split('\n'), hasLength(2));
    await tester.longPress(find.text('line 2'));
    await tester.pump();
    expect(
      copied.last,
      '12:00:00.002 [INFO] [qn_engine::service::live] line 2',
    );
    expect(find.text(l10n.logCopied), findsOneWidget);
    await tester.pump(const Duration(seconds: 2));
    expect(find.text(l10n.logCopied), findsNothing);
  });

  testWidgets('clearing empties the ring too, and later lines still come', (
    tester,
  ) async {
    ring.add(1);
    final l10n = await show(tester);
    await tester.tap(find.byIcon(Icons.delete_outline));
    ring.entries = [];
    await tester.pumpAndSettle();
    expect(find.text(l10n.logEmpty), findsOneWidget);
    expect(window.engine.lastArgs('log_clear'), isNotNull);
    ring.add(2);
    await tester.pump(_tick);
    await tester.pump();
    expect(find.text('line 2'), findsOneWidget);
    expect(find.text('line 1'), findsNothing);
  });

  testWidgets('a secret in a line is never on the page', (tester) async {
    ring.entries = [
      _entry(1, text: 'GET https://someone:not-a-secret@example.org/q'),
    ];
    await show(tester);
    expect(find.textContaining('example.org'), findsOneWidget);
    expect(find.textContaining('not-a-secret'), findsNothing);
  });

  testWidgets('an engine that does not answer says so, and comes back', (
    tester,
  ) async {
    ring.failure = const EngineCommandException('closed');
    final l10n = await show(tester);
    expect(find.textContaining('closed'), findsOneWidget);
    expect(find.text(l10n.catalogRetry), findsOneWidget);
    ring
      ..failure = null
      ..add(1);
    await tester.tap(find.text(l10n.catalogRetry));
    await tester.pumpAndSettle();
    expect(find.text('line 1'), findsOneWidget);
    // Lines that are there stay, with a word that they are not current.
    ring.failure = const EngineCommandException('closed');
    await tester.pump(_tick);
    await tester.pump();
    expect(find.text('line 1'), findsOneWidget);
    expect(find.textContaining('closed'), findsOneWidget);
  });

  testWidgets('shares the log file', (tester) async {
    ring.add(1);
    final l10n = await show(tester);
    await tester.tap(find.byIcon(Icons.ios_share));
    await tester.pumpAndSettle();
    expect(share.shared, ['/logs']);
    expect(find.byType(QnFieldNote), findsNothing);
    share.found = false;
    await tester.tap(find.byIcon(Icons.ios_share));
    await tester.pumpAndSettle();
    expect(find.text(l10n.logShareNone), findsOneWidget);
    share.failure = Exception('no sheet');
    await tester.tap(find.byIcon(Icons.ios_share));
    await tester.pumpAndSettle();
    expect(find.textContaining('no sheet'), findsOneWidget);
  });

  testWidgets('asks nothing while the app is hidden', (tester) async {
    await show(tester);
    for (final state in [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
    final before = ring.asked;
    await tester.pump(_tick * 4);
    expect(ring.asked, before);
    for (final state in [
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
    await tester.pump(_tick);
    expect(ring.asked, greaterThan(before));
  });
}
