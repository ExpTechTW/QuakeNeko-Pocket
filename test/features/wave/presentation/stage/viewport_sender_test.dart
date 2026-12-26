import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/model/viewport.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/features/wave/presentation/stage/viewport_sender.dart';

import '../../../../support/window_harness.dart';

void main() {
  List<Map<String, Object?>> sent(FakeWindow window) => [
    for (final (command, args) in window.engine.calls)
      if (command == 'set_viewport') args['spec']! as Map<String, Object?>,
  ];

  testWidgets('changes made together are one request', (tester) async {
    final window = FakeWindow();
    final sender = ViewportSender(window.scope);
    window.scope.workspace
      ..applyPreset(['TW.NACB..BHZ', 'TW.SSLB..BHZ'])
      ..setKind(['TW.SSLB..BHZ'], RowKind.spectrogram)
      ..setWindow(const FixedWindow(100, 160));
    await tester.pump(const Duration(milliseconds: 200));
    expect(sent(window), isEmpty, reason: 'the width is not known yet');
    sender.resize(device: 1500, logical: 500);
    await tester.pump(const Duration(milliseconds: 50));
    final spec = sent(window).single;
    expect(spec['id'], 'main');
    expect(spec['px_width'], 1500);
    final rows = spec['rows']! as List<Object?>;
    expect(rows, hasLength(2));
    expect((rows.last! as Map)['kind'], 'spectrogram');
    expect((rows.last! as Map)['spectro_window_s'], isNotNull);
    expect((rows.first! as Map)['spectro_window_s'], isNull);
    sender.dispose();
    await tester.pump(const Duration(seconds: 1));
  });

  testWidgets('a drag is followed while it lasts', (tester) async {
    final window = FakeWindow();
    final sender = ViewportSender(window.scope)
      ..resize(device: 500, logical: 500);
    for (var i = 0; i < 30; i++) {
      window.scope.workspace.setWindow(FixedWindow(100.0 + i, 160.0 + i));
      await tester.pump(const Duration(milliseconds: 16));
    }
    final during = sent(window).length;
    expect(during, inInclusiveRange(3, 5));
    await tester.pump(const Duration(milliseconds: 50));
    final last = sent(window).last['window']! as Map<String, Object?>;
    expect(last['t0'], 129);
    // The same page again is not a request.
    final all = sent(window).length;
    window.scope.workspace.setWindow(const FixedWindow(0, 60));
    window.scope.workspace.setWindow(const FixedWindow(129, 189));
    await tester.pump(const Duration(milliseconds: 200));
    expect(sent(window), hasLength(all));
    sender.dispose();
  });

  testWidgets('closing the page takes the viewport away', (tester) async {
    final window = FakeWindow();
    ViewportSender(window.scope)
      ..resize(device: 500, logical: 500)
      ..dispose();
    await tester.pump(const Duration(seconds: 1));
    expect(sent(window), isEmpty);
    expect(window.engine.lastArgs('remove_viewport'), {'id': 'main'});
  });

  testWidgets('a desk that closed before its page is no error', (tester) async {
    Future<int> logged(Exception answer) async {
      Log.talker.cleanHistory();
      final window = FakeWindow();
      window.engine.answers['remove_viewport'] = answer;
      ViewportSender(window.scope).dispose();
      await tester.pump(const Duration(seconds: 1));
      return Log.talker.history.length;
    }

    expect(
      await logged(const WindowClosedException('remove_viewport', 'manual-1')),
      0,
    );
    expect(await logged(const EngineCommandException('failed')), 1);
  });
}
