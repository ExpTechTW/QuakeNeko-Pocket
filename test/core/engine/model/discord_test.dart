import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/discord.dart';

// The engine's rules (crates/qn-engine/src/discord/settings.rs): the same cases
// as its own tests. The token is made up.
const _token = 's3cr3t-TOKEN_value';
const _id = '123456789012345678';

String _url(String host, [String id = _id]) =>
    'https://$host/api/webhooks/$id/$_token';

void main() {
  test('every Discord host is accepted, and nothing else', () {
    for (final host in [
      'discord.com',
      'ptb.discord.com',
      'canary.discord.com',
      'discordapp.com',
      'ptb.discordapp.com',
      'canary.discordapp.com',
      'Discord.com',
    ]) {
      expect(parseWebhookUrl(_url(host)), (id: _id, token: _token));
    }
    for (final bad in [
      '',
      'http://discord.com/api/webhooks/1/$_token',
      'https://discord.com.evil.example/api/webhooks/1/$_token',
      'https://discord.com:443/api/webhooks/1/$_token',
      'https://user@discord.com/api/webhooks/1/$_token',
      'https://discord.com/api/v10/webhooks/1/$_token',
      'https://discord.com/api/webhooks/1/$_token/',
      'https://discord.com/api/webhooks/1/$_token?wait=true',
      'https://discord.com/api/webhooks/abc/$_token',
      'https://discord.com/api/webhooks/1/',
      ' https://discord.com/api/webhooks/1/$_token',
      'https://discord.com/api/webhooks/1/$_token\n',
    ]) {
      expect(parseWebhookUrl(bad), isNull, reason: bad);
    }
  });

  test('no text form shows the token', () {
    expect(maskWebhookUrl(' ${_url('discord.com')} '), '…/webhooks/$_id/****');
    expect(maskWebhookUrl('https://x.example/$_token'), '…/webhooks/****');
    final hook = WebhookConfig(label: 'main', url: _url('discord.com'));
    final view = ConfigView(discord: DiscordSettings(webhooks: [hook]));
    for (final object in [hook, view.discord, view]) {
      expect('$object', isNot(contains(_token)));
      expect('$object', contains('…/webhooks/$_id/****'));
    }
    // Saving it needs the whole URL.
    expect(hook.toJson()['url'], _url('discord.com'));
  });

  test('a new store has no webhooks, new reports and the dark image', () {
    const settings = DiscordSettings();
    expect(settings.toJson(), {
      'webhooks': <Object?>[],
      'update_mode': 'new',
      'image_theme': 'dark',
    });
    const limits = DiscordLimits();
    expect((limits.maxWebhooks, limits.maxLabelChars), (5, 100));
    expect(limits.minMagnitude, (-5, 10));
  });

  test('defaults are filled and text trimmed, as the engine stores it', () {
    final settings = DiscordSettings.fromJson({
      'webhooks': [
        {'url': ' ${_url('discord.com')} ', 'label': ' 主頻道 '},
      ],
    });
    expect(checkDiscordSettings(settings, const DiscordLimits()), isEmpty);
    expect(settings.trimmed().toJson(), {
      'webhooks': [
        {
          'label': '主頻道',
          'url': _url('discord.com'),
          'enabled': true,
          'min_magnitude': 3.0,
        },
      ],
      'update_mode': 'new',
      'image_theme': 'dark',
    });
  });

  test('each broken rule is named by its place', () {
    final good = WebhookConfig(url: _url('discord.com'));
    final issues = checkDiscordSettings(
      DiscordSettings(
        webhooks: [
          good,
          WebhookConfig(
            label: 'x' * 101,
            url: 'https://example.com/$_token',
            minMagnitude: double.nan,
          ),
          good.copyWith(minMagnitude: 10.5),
        ],
      ),
      const DiscordLimits(),
    );
    expect(issues.map((issue) => (issue.path, issue.rule)), [
      ('webhooks[1].url', DiscordRule.notAWebhookUrl),
      ('webhooks[1].label', DiscordRule.labelTooLong),
      ('webhooks[1].min_magnitude', DiscordRule.minMagnitudeOutOfRange),
      ('webhooks[2].url', DiscordRule.listedTwice),
      ('webhooks[2].min_magnitude', DiscordRule.minMagnitudeOutOfRange),
    ]);
    expect('$issues', isNot(contains(_token)));

    final six = DiscordSettings(
      webhooks: [
        for (var i = 1; i <= 6; i++)
          WebhookConfig(url: _url('discord.com', '$i')),
      ],
    );
    expect(checkDiscordSettings(six, const DiscordLimits()), [
      const DiscordIssue(DiscordRule.tooManyWebhooks),
    ]);
  });
}
