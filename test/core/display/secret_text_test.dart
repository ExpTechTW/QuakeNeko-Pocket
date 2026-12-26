import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/display/secret_text.dart';

void main() {
  test('an address loses its user and password', () {
    for (final (text, shown) in [
      (
        'https://user:example@host.test/fdsnws',
        'https://****@host.test/fdsnws',
      ),
      ('user:example@host.test:18000', '****@host.test:18000'),
      ('seedlink://user@host.test', 'seedlink://****@host.test'),
      // A password typed raw.
      ('https://user:ex@m/ple@host.test', 'https://****@host.test'),
      (
        'GET https://user:example@host.test/a failed: timed out',
        'GET https://****@host.test/a failed: timed out',
      ),
      (
        'connect "user:example@host.test:18000": refused',
        'connect "****@host.test:18000": refused',
      ),
    ]) {
      expect(maskSecrets(text), shown, reason: text);
      expect(hasSecret(text), isTrue, reason: text);
    }
  });

  test('a webhook keeps its id and loses its token', () {
    expect(
      maskSecrets(
        'POST https://discord.com/api/webhooks/123/example-token: 404',
      ),
      'POST https://discord.com/api/webhooks/123/****: 404',
    );
    expect(
      maskSecrets('https://discordapp.com/api/v10/webhooks/123/example?wait=1'),
      'https://discordapp.com/api/v10/webhooks/123/****?wait=1',
    );
  });

  test('a webhook of a mistyped host loses its token too', () {
    expect(
      maskSecrets('https://discrod.test/api/webhooks/123/example-token'),
      'https://discrod.test/api/webhooks/123/****',
    );
    // The engine masks its own texts; they stay as they are.
    const masked = 'webhook \u2026/webhooks/123/**** is listed twice';
    expect(maskSecrets(masked), masked);
  });

  test('other text stays as it is', () {
    for (final text in [
      '',
      'rtserve.example.test:18000',
      'https://service.example.test/fdsnws/station/1/query?net=TW',
      '12:30:01 TW.NACB..HHZ: 3 gaps',
      'mail to someone@example.test',
    ]) {
      expect(maskSecrets(text), text);
      expect(hasSecret(text), isFalse);
    }
  });
}
