import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';

void main() {
  setUp(Log.talker.cleanHistory);

  test('warnings and errors go on, from before it was asked too', () async {
    final sent = <(String, String)>[];
    Log.warning('early');
    final forwarding = Log.forwardTo((level, line) => sent.add((level, line)));
    addTearDown(forwarding.cancel);
    Log.debug('noise');
    Log.info('noise');
    Log.warning('two\n  lines');
    Log.error('failed', StateError('why'));
    Log.handle(const FormatException('bad'), null, 'a file');
    await pumpEventQueue();
    expect(sent, [
      ('warn', 'early'),
      ('warn', 'two lines'),
      ('error', 'failed: Bad state: why'),
      ('error', 'a file: FormatException: bad'),
    ]);
  });

  test('says where in the app it was thrown', () async {
    final sent = <String>[];
    final forwarding = Log.forwardTo((_, line) => sent.add(line));
    addTearDown(forwarding.cancel);
    Log.handle(
      StateError('why'),
      StackTrace.fromString(
        '#0      List.first (dart:core-patch/growable_array.dart:344:5)\n'
        '#1      Thing.run (package:quakeneko_pocket/core/thing.dart:7:3)\n'
        '#2      main (package:quakeneko_pocket/main.dart:3:1)',
      ),
    );
    await pumpEventQueue();
    expect(
      sent.single,
      endsWith(
        'Bad state: why at Thing.run '
        '(package:quakeneko_pocket/core/thing.dart:7:3)',
      ),
    );
  });
}
