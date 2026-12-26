import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/engine_notice.dart';
import 'package:quakeneko_pocket/core/engine/session/notice_hub.dart';

import '../notices.dart';
import 'fake_engine.dart';

EngineNotice _status(String phase) =>
    notice('status', {'source': 'EarthScope', 'phase': phase, 'detail': ''});

EngineNotice _stats(double now) => notice('stats', {'now': now});

EngineNotice _config(int revision) => notice('config', {
  'config': {'revision': revision},
});

void main() {
  late FakeEngine engine;
  late NoticeHub hub;

  setUp(() {
    engine = FakeEngine();
    hub = NoticeHub(engine.notices);
  });

  tearDown(() async {
    await hub.dispose();
    await engine.close();
  });

  test('fans every notice out in order, until a listener stops', () async {
    final a = <EngineNotice>[];
    final b = <EngineNotice>[];
    hub.notices.listen(a.add);
    final second = hub.notices.listen(b.add);
    final sent = [_status('connecting'), _stats(10), _status('connected')];
    hub
      ..add(sent[0])
      ..add(sent[1]);
    await settle();
    await second.cancel();
    hub.add(sent[2]);
    await settle();
    expect(a, sent);
    expect(b, sent.sublist(0, 2));
  });

  test('a late listener gets what is retained, in the engine order, then the '
      'last notice', () async {
    final sources = notice('sources', {'sources': <Object?>[]});
    final config = _config(2);
    final status = _status('connected');
    final stats = _stats(11);
    [
      _stats(10),
      _status('connecting'),
      _config(1),
      sources,
      status,
      config,
      stats,
      notice('monitor_alert', {'event': autoItem('auto-1')}),
    ].forEach(hub.add);

    final late = <EngineNotice>[];
    hub.notices.listen(late.add);
    // One that comes before the replay was delivered stays behind it.
    final live = _stats(12);
    hub.add(live);
    await settle();
    expect(late, [config, status, sources, stats, live]);
  });

  test('a hand-off is never replayed: it would load the event again', () async {
    final stats = _stats(10);
    final review = notice('review', {
      'event': {'kind': 'auto', 'id': 'qn-a', 'time': 10},
    });
    final early = <EngineNotice>[];
    hub.notices.listen(early.add);
    hub
      ..add(stats)
      ..add(review);
    await settle();
    expect(early, [stats, review]);
    expect(hub.replay(), [stats]);
  });

  test('the last notice is not replayed twice when it is a retained one', () {
    final status = _status('connected');
    hub
      ..add(_stats(10))
      ..add(status);
    expect(hub.replay(), [status]);
  });

  test('keeps the same kinds as the desktop shell', () {
    expect(retainedNotices, [
      'config',
      'responses',
      'status',
      'sources',
      'stations',
      'catalog',
      'saved_events',
      'monitor',
      'auto_events',
      'monitor_picks',
      'monitor_circles',
      'mseed_loaded',
      'history',
      'station_qc',
      'problem',
      'event',
    ]);
  });

  test('a listener ended by another during a notice is not called', () async {
    final seen = <String>[];
    late final void Function() stop;
    hub.notices.listen((_) {
      seen.add('a');
      stop();
    });
    final second = hub.notices.listen((_) => seen.add('b'));
    stop = () => second.cancel();
    await settle();
    hub.add(_stats(1));
    await settle();
    expect(seen, ['a']);
  });

  test('forwards the source, and ends with it', () async {
    final seen = <String>[];
    var done = false;
    hub.notices.listen((n) => seen.add(n.type), onDone: () => done = true);
    engine.push('problem', {'message': 'p'});
    await settle();
    expect(seen, ['problem']);
    await hub.dispose();
    await settle();
    expect(done, isTrue);
    // Nothing to hand a notice to: dropped without an error.
    hub.add(_stats(1));
  });
}
