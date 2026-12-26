/// The rules of `tool/release/version.sh`, against a scratch repository: what
/// makes a build a release, how the weekly letter advances, and which release a
/// snapshot precedes. Every one of them fails late, at a store.
library;

import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  late Directory repo;
  final script = '${Directory.current.path}/tool/release/version.sh';

  void git(List<String> args, {String? at}) {
    final result = Process.runSync(
      'git',
      args,
      workingDirectory: repo.path,
      environment: at == null
          ? null
          : {'GIT_AUTHOR_DATE': at, 'GIT_COMMITTER_DATE': at},
    );
    expect(result.exitCode, 0, reason: '${args.join(' ')}: ${result.stderr}');
  }

  void commit(String at) =>
      git(['commit', '-q', '--allow-empty', '-m', at], at: at);

  Map<String, Object?> version() {
    final result = Process.runSync('bash', [
      script,
      '--json',
    ], workingDirectory: repo.path);
    expect(result.exitCode, 0, reason: result.stderr.toString());
    return jsonDecode(result.stdout.toString()) as Map<String, Object?>;
  }

  setUp(() {
    repo = Directory.systemTemp.createTempSync('qnp-version');
    git(['init', '-q', '.']);
    git(['config', 'user.email', 'test@example.com']);
    git(['config', 'user.name', 'test']);
    git(['config', 'commit.gpgsign', 'false']);
    // Monday of ISO week 33, 2026.
    commit('2026-08-10T10:00:00Z');
  });

  tearDown(() => repo.deleteSync(recursive: true));

  test('a snapshot is named for its week, and lettered in order', () {
    expect(version()['label'], '26w33a');
    git(['tag', '26w33a']);
    commit('2026-08-11T10:00:00Z');
    expect(version()['label'], '26w33b');
  });

  test('a week begins when it begins in Taipei', () {
    // 07:47 on Monday there, still Sunday in UTC.
    commit('2026-08-16T23:47:23Z');
    expect(version()['label'], '26w34a');
  });

  test('only a `v` tag makes a build a release; its train has no patch', () {
    git(['tag', '26w33a']);
    expect(version()['label'], '26w33b');
    git(['tag', 'v26.1.1']);
    expect(version()['label'], '26.1.1');
    expect(version()['train'], '26.1');
  });

  test('a snapshot has the train of the release it precedes', () {
    expect(version()['train'], '26.1', reason: 'nothing was released yet');
    git(['tag', 'v26.2']);
    commit('2026-08-11T10:00:00Z');
    expect(version()['train'], '26.3');
    git(['tag', 'v26.3.1']);
    commit('2026-08-12T10:00:00Z');
    expect(version()['train'], '26.4', reason: 'the patch is not the release');
    commit('2027-01-06T10:00:00Z');
    expect(version()['train'], '27.1', reason: 'a new year restarts at .1');
  });

  test('the code rises with every commit, and over a year', () {
    final first = version()['code']! as int;
    commit('2026-08-11T10:00:00Z');
    final second = version()['code']! as int;
    commit('2027-01-06T10:00:00Z');
    expect(second, first + 1);
    expect(version()['code']! as int, greaterThan(second));
  });
}
