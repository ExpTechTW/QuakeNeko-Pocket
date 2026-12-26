import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/model/discord.dart';
import 'package:quakeneko_pocket/features/settings/domain/webhook_draft.dart';

String _url(int id, [String token = 'example-token']) =>
    'https://discord.com/api/webhooks/$id/$token';

WebhookConfig _hook(int id) => WebhookConfig(label: 'hook $id', url: _url(id));

/// Row keys `r0`, `r1`, … in order.
String Function() _keys() {
  var n = 0;
  return () => 'r${n++}';
}

WebhookDraft _new(String id, {String url = '', String magnitude = '3.0'}) =>
    WebhookDraft(id: id, url: url, magnitude: magnitude);

void main() {
  test('a threshold has a decimal, and only a number is read back', () {
    expect(magnitudeText(3), '3.0');
    expect(magnitudeText(-1), '-1.0');
    expect(magnitudeText(2.75), '2.75');
    expect(parseMagnitude(' 4.5 '), 4.5);
    expect(parseMagnitude('-2'), -2);
    for (final text in ['', 'abc', 'Infinity']) {
      expect(parseMagnitude(text), isNull);
    }
  });

  test('a new row has the engine\'s defaults, a stored one its values', () {
    final row = WebhookDraft.fresh('x');
    expect((row.label, row.url, row.enabled), ('', '', true));
    expect((row.magnitude, row.saved), ('3.0', null));
    expect(row.isUnstarted, isTrue);
    final rows = rowsOf([
      _hook(1),
      _hook(2).copyWith(minMagnitude: 4.25),
    ], makeId: _keys());
    expect(
      [for (final row in rows) (row.id, row.magnitude, row.saved?.url)],
      [('r0', '3.0', _url(1)), ('r1', '4.25', _url(2))],
    );
  });

  test('a draft never writes its URL into a text', () {
    expect('${WebhookDraft.of(_hook(1), 'a')}', isNot(contains('example')));
  });

  test('the list: trimmed, without unstarted rows, held ones as stored', () {
    final rows = [
      WebhookDraft.of(
        _hook(1),
        'a',
      ).copyWith(label: '  main ', url: ' ${_url(1)} ', magnitude: '4'),
      _new('b').copyWith(label: 'only a name'),
      _new('c', url: _url(3), magnitude: '2.5').copyWith(enabled: false),
      WebhookDraft.of(_hook(4), 'd').copyWith(url: 'typo', magnitude: '5'),
      WebhookDraft.of(_hook(5), 'e').copyWith(magnitude: 'nope'),
      _new('f', url: _url(6), magnitude: ''),
    ];
    final all = webhooksPatch(rows);
    expect(all.ids, ['a', 'c', 'd', 'e']);
    expect(all.webhooks, [
      WebhookConfig(label: 'main', url: _url(1), minMagnitude: 4),
      WebhookConfig(url: _url(3), enabled: false, minMagnitude: 2.5),
      const WebhookConfig(label: 'hook 4', url: 'typo', minMagnitude: 5),
      // No number: what the store holds.
      _hook(5),
    ]);
    final held = webhooksPatch(rows, {'c', 'd'});
    expect(held.ids, ['a', 'd', 'e']);
    expect(held.webhooks, [all.webhooks.first, _hook(4), _hook(5)]);
  });

  test('the problems of a refusal are parted by path', () {
    const text =
        'invalid settings: discord.webhooks[1].url: must be a Discord webhook '
        'URL, https://discord.com/api/webhooks/{id}/{token} (discordapp.com '
        'and the ptb. and canary. hosts too); '
        'discord.webhooks[2].url: webhook …/webhooks/7/**** is listed twice; '
        'discord.webhooks: at most 5 webhooks, got 6; '
        'discord: data must be an object';
    expect(settingsProblems(text, 'discord'), [
      (
        path: 'webhooks[1].url',
        message:
            'must be a Discord webhook URL, '
            'https://discord.com/api/webhooks/{id}/{token} (discordapp.com '
            'and the ptb. and canary. hosts too)',
      ),
      (
        path: 'webhooks[2].url',
        message: 'webhook …/webhooks/7/**** is listed twice',
      ),
      (path: 'webhooks', message: 'at most 5 webhooks, got 6'),
      (path: null, message: 'data must be an object'),
    ]);
    expect(settingsProblems('the store is busy', 'discord'), [
      (path: null, message: 'the store is busy'),
    ]);
  });

  test('each problem is at the row and field its path names', () {
    final sent = (
      webhooks: [
        _hook(1),
        _hook(2),
        _hook(2).copyWith(url: _url(2, 'other')),
        _hook(9),
      ],
      ids: ['a', 'b', 'c', 'd'],
    );
    final errors = discordErrors([
      (path: 'webhooks[0].label', message: 'must be at most 100 characters'),
      (path: 'webhooks[1].min_magnitude', message: 'must be between'),
      // A duplicate by the engine's wording, and by an earlier entry.
      (path: 'webhooks[1].url', message: 'webhook … is listed twice'),
      (path: 'webhooks[2].url', message: 'something new'),
      (path: 'webhooks[3].url', message: 'must be a Discord webhook URL'),
      (path: 'webhooks[7].url', message: 'no such row'),
      (path: 'webhooks', message: 'at most 5 webhooks, got 6'),
      (path: null, message: 'the store is busy'),
    ], sent);
    expect(errors.rows, {
      'a': {WebhookField.label: WebhookProblem.label},
      'b': {
        WebhookField.minMagnitude: WebhookProblem.magnitude,
        WebhookField.url: WebhookProblem.duplicate,
      },
      'c': {WebhookField.url: WebhookProblem.duplicate},
      'd': {WebhookField.url: WebhookProblem.url},
    });
    expect(errors.other, [
      'webhooks[7].url: no such row',
      'webhooks: at most 5 webhooks, got 6',
      'the store is busy',
    ]);
    // Two equal URLs that are no webhook URLs are not duplicates.
    const twice = WebhookConfig(url: 'https://x.test/a');
    expect(
      discordErrors(
        [(path: 'webhooks[1].url', message: 'must be a Discord webhook URL')],
        (webhooks: [twice, twice], ids: ['a', 'b']),
      ).rows['b'],
      {WebhookField.url: WebhookProblem.url},
    );
  });

  test('the page checks a threshold first, and its word stays', () {
    final local = localDiscordErrors([
      _new('a', url: _url(1), magnitude: 'x'),
      // Not started: not judged.
      _new('b', magnitude: 'x'),
    ]);
    expect(local.rows, {
      'a': {WebhookField.minMagnitude: WebhookProblem.magnitude},
    });
    final both = local.and(
      const DiscordErrors(
        rows: {
          'a': {WebhookField.url: WebhookProblem.url},
        },
        other: ['x'],
      ),
    );
    expect(both.rows['a'], {
      WebhookField.minMagnitude: WebhookProblem.magnitude,
      WebhookField.url: WebhookProblem.url,
    });
    expect(both.other, ['x']);
  });

  test('its own save keeps the drafts, another change replaces them', () {
    final rows = [
      WebhookDraft.of(_hook(1), 'a'),
      _new('b', url: ' ${_url(2)}').copyWith(label: ' new '),
      _new('c'),
    ];
    expect(syncRows(rows, [_hook(1)], null), same(rows));

    final sent = webhooksPatch(rows);
    final own = syncRows(rows, sent.webhooks, sent);
    expect([for (final row in own) row.id], ['a', 'b', 'c']);
    expect(own.first, same(rows.first));
    expect((own[1].url, own[1].label), (' ${_url(2)}', ' new '));
    expect(own[1].saved, WebhookConfig(label: 'new', url: _url(2)));
    expect(own[2].saved, isNull);

    final other = syncRows(
      own,
      [_hook(5), _hook(6), _hook(7)],
      sent,
      makeId: _keys(),
    );
    expect(
      [for (final row in other) (row.id, row.url, row.saved?.url)],
      [
        ('a', _url(5), _url(5)),
        ('b', _url(6), _url(6)),
        ('r0', _url(7), _url(7)),
        ('c', '', null),
      ],
    );
  });

  group('saving', () {
    late List<WebhookConfig> stored;
    late List<List<String>> sent;
    late int sends;

    setUp(() {
      stored = [_hook(1)];
      sent = [];
      sends = 0;
    });

    /// Refuses what the engine refuses, in its words.
    Future<void> send(List<WebhookConfig> webhooks) async {
      sends++;
      final issues = checkDiscordSettings(
        DiscordSettings(webhooks: webhooks),
        const DiscordLimits(),
      );
      if (issues.isNotEmpty) {
        throw EngineCommandException(
          'invalid settings: ${issues.map((issue) => 'discord.${issue.path}: '
              '${issue.rule == DiscordRule.listedTwice ? 'is listed twice' : 'no'}').join('; ')}',
        );
      }
      stored = webhooks;
    }

    Future<DiscordErrors> save(List<WebhookDraft> rows) => saveWebhooks(
      rows,
      stored: () => stored,
      send: send,
      onSend: (patch) => sent.add(patch.ids),
    );

    test('nothing changed: nothing is sent', () async {
      final errors = await save(rowsOf(stored));
      expect(errors.rows, isEmpty);
      expect(errors.other, isEmpty);
      expect(sent, isEmpty);
    });

    test('a refused row keeps its draft while the rest saves', () async {
      final errors = await save([
        rowsOf(stored, makeId: _keys()).single.copyWith(enabled: false),
        _new('bad', url: 'https://example.test/hook'),
        _new('good', url: _url(2), magnitude: '4.5'),
      ]);
      expect(errors.rows, {
        'bad': {WebhookField.url: WebhookProblem.url},
      });
      expect(sent, [
        ['r0', 'bad', 'good'],
        ['r0', 'good'],
      ]);
      expect(stored, [
        _hook(1).copyWith(enabled: false),
        WebhookConfig(url: _url(2), minMagnitude: 4.5),
      ]);
    });

    test('a threshold that is no number is never sent', () async {
      final errors = await save([
        WebhookDraft.of(stored.single, 'a').copyWith(magnitude: '?'),
      ]);
      expect(errors.rows.keys, ['a']);
      expect(sends, 0);
    });

    test('a duplicate is told at the later row', () async {
      final errors = await save([
        ...rowsOf(stored),
        _new('again', url: _url(1, 'other')),
      ]);
      expect(errors.rows, {
        'again': {WebhookField.url: WebhookProblem.duplicate},
      });
    });

    test('a store that answers nothing useful is told once', () async {
      final errors = await saveWebhooks(
        [_new('a', url: _url(2))],
        stored: () => stored,
        send: (_) async => throw const EngineCommandException('busy'),
      );
      expect(errors.other, ['busy']);
    });
  });

  test('a saved webhook is tested by its place, a typed one by its URL', () {
    final stored = [_hook(1), _hook(2)];
    expect(testTarget(' ${_url(2)} ', stored), (index: 1, url: _url(2)));
    expect(testTarget(_url(3), stored), (index: null, url: _url(3)));
    expect(testTarget('  ', stored), isNull);
  });
}
