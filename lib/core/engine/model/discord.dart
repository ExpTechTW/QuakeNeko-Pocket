/// The Discord webhooks the live monitor reports to, and the engine's rules
/// for them.
///
/// A webhook URL carries its token, a secret that can post to the user's
/// channel. The settings view carries the URLs in full because the settings
/// page edits them; nothing else may show one unmasked, a log line included.
library;

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quakeneko_pocket/core/engine/model/wire.dart';

part 'discord.freezed.dart';

/// A new webhook's threshold.
const double defaultWebhookMinMagnitude = 3;

/// How the later reports of an event reach a webhook.
enum DiscordUpdateMode implements WireEnum {
  /// A new message each time.
  newMessage('new'),

  /// The first message, edited.
  edit('edit');

  const DiscordUpdateMode(this.wire);

  @override
  final String wire;
}

/// The report image's look.
enum DiscordImageTheme implements WireEnum {
  /// Dark. The default.
  dark('dark'),

  /// Light.
  light('light');

  const DiscordImageTheme(this.wire);

  @override
  final String wire;
}

/// One webhook.
@Freezed(makeCollectionsUnmodifiable: false, toStringOverride: false)
abstract class WebhookConfig with _$WebhookConfig {
  /// [label] is the user's name for it and may be empty. An automatic event is
  /// posted once its headline magnitude reaches [minMagnitude].
  const factory WebhookConfig({
    @Default('') String label,
    required String url,
    @Default(true) bool enabled,
    @Default(defaultWebhookMinMagnitude) double minMagnitude,
  }) = _WebhookConfig;

  const WebhookConfig._();

  /// Reads one webhook.
  factory WebhookConfig.fromJson(Object? json) {
    final wire = Wire(json);
    return WebhookConfig(
      label: wire.text('label'),
      url: wire.text('url'),
      enabled: wire.flag('enabled', true),
      minMagnitude: wire.number('min_magnitude', defaultWebhookMinMagnitude),
    );
  }

  /// The object the settings take, URL in full.
  JsonMap toJson() => {
    'label': label,
    'url': url,
    'enabled': enabled,
    'min_magnitude': minMagnitude,
  };

  /// Masked: a failed test or a log line prints the object, never the token.
  @override
  String toString() =>
      'WebhookConfig(label: $label, url: ${maskWebhookUrl(url)}, '
      'enabled: $enabled, minMagnitude: $minMagnitude)';
}

/// The `discord` section.
@wireModel
abstract class DiscordSettings with _$DiscordSettings {
  /// An empty section posts nowhere.
  const factory DiscordSettings({
    @Default(<WebhookConfig>[]) List<WebhookConfig> webhooks,
    @Default(DiscordUpdateMode.newMessage) DiscordUpdateMode updateMode,
    @Default(DiscordImageTheme.dark) DiscordImageTheme imageTheme,
  }) = _DiscordSettings;

  const DiscordSettings._();

  /// Reads the section.
  factory DiscordSettings.fromJson(Object? json) {
    final wire = Wire(json);
    return DiscordSettings(
      webhooks: wire.objects('webhooks', WebhookConfig.fromJson),
      updateMode: wire.choice(
        'update_mode',
        DiscordUpdateMode.values,
        DiscordUpdateMode.newMessage,
      ),
      imageTheme: wire.choice(
        'image_theme',
        DiscordImageTheme.values,
        DiscordImageTheme.dark,
      ),
    );
  }

  /// The object the settings take.
  JsonMap toJson() => {
    'webhooks': [for (final hook in webhooks) hook.toJson()],
    'update_mode': updateMode.wire,
    'image_theme': imageTheme.wire,
  };

  /// The section with its text fields trimmed, as the engine stores it.
  DiscordSettings trimmed() => copyWith(
    webhooks: [
      for (final hook in webhooks)
        hook.copyWith(label: hook.label.trim(), url: hook.url.trim()),
    ],
  );
}

/// The engine's limits on the section.
@wireModel
abstract class DiscordLimits with _$DiscordLimits {
  /// [minMagnitude] is the range a webhook's threshold must be in.
  /// [maxLabelChars] counts characters.
  const factory DiscordLimits({
    @Default(5) int maxWebhooks,
    @Default((-5, 10)) (double, double) minMagnitude,
    @Default(100) int maxLabelChars,
  }) = _DiscordLimits;

  /// Reads the limits.
  factory DiscordLimits.fromJson(Object? json) {
    const fallback = DiscordLimits();
    final wire = Wire(json);
    return DiscordLimits(
      maxWebhooks: wire.integer('max_webhooks', fallback.maxWebhooks),
      minMagnitude: rangeOf(wire['min_magnitude'], fallback.minMagnitude),
      maxLabelChars: wire.integer('max_label_chars', fallback.maxLabelChars),
    );
  }
}

/// The hosts a webhook URL may name.
const Set<String> _hosts = {
  'discord.com',
  'ptb.discord.com',
  'canary.discord.com',
  'discordapp.com',
  'ptb.discordapp.com',
  'canary.discordapp.com',
};

final RegExp _webhookPath = RegExp(
  r'^api/webhooks/([0-9]{1,25})/([A-Za-z0-9_-]{1,200})$',
);

/// The id and token of `https://{host}/api/webhooks/{id}/{token}` on one of
/// Discord's hosts, null for anything else.
({String id, String token})? parseWebhookUrl(String url) {
  const scheme = 'https://';
  if (!url.startsWith(scheme)) return null;
  final rest = url.substring(scheme.length);
  final slash = rest.indexOf('/');
  if (slash < 0 || !_hosts.contains(rest.substring(0, slash).toLowerCase())) {
    return null;
  }
  final match = _webhookPath.firstMatch(rest.substring(slash + 1));
  if (match == null) return null;
  return (id: match.group(1)!, token: match.group(2)!);
}

/// The URL as anything but the settings page may show it.
String maskWebhookUrl(String url) {
  final parts = parseWebhookUrl(url.trim());
  return parts == null ? '…/webhooks/****' : '…/webhooks/${parts.id}/****';
}

/// A rule the section breaks.
enum DiscordRule {
  /// More webhooks than the limit.
  tooManyWebhooks,

  /// Not a Discord webhook URL.
  notAWebhookUrl,

  /// The same webhook listed twice.
  listedTwice,

  /// The label is too long.
  labelTooLong,

  /// The threshold is not a number in the range.
  minMagnitudeOutOfRange,
}

/// One broken rule, and where. Never carries the URL.
@wireModel
abstract class DiscordIssue with _$DiscordIssue {
  /// [webhook] is the index in the list, null for a rule about the section.
  const factory DiscordIssue(DiscordRule rule, {int? webhook}) = _DiscordIssue;

  const DiscordIssue._();

  /// The place as the engine writes it, such as `webhooks[1].url`.
  String get path => switch (rule) {
    DiscordRule.tooManyWebhooks => 'webhooks',
    DiscordRule.notAWebhookUrl ||
    DiscordRule.listedTwice => 'webhooks[$webhook].url',
    DiscordRule.labelTooLong => 'webhooks[$webhook].label',
    DiscordRule.minMagnitudeOutOfRange => 'webhooks[$webhook].min_magnitude',
  };
}

/// The rules [settings] breaks, as the engine checks them; empty when it would
/// be accepted. The engine still has the last word: this is for the form.
List<DiscordIssue> checkDiscordSettings(
  DiscordSettings settings,
  DiscordLimits limits,
) {
  final webhooks = settings.trimmed().webhooks;
  final issues = <DiscordIssue>[
    if (webhooks.length > limits.maxWebhooks)
      const DiscordIssue(DiscordRule.tooManyWebhooks),
  ];
  final seen = <String>{};
  final (low, high) = limits.minMagnitude;
  for (var i = 0; i < webhooks.length; i++) {
    final hook = webhooks[i];
    final parts = parseWebhookUrl(hook.url);
    if (parts == null) {
      issues.add(DiscordIssue(DiscordRule.notAWebhookUrl, webhook: i));
    } else if (!seen.add(parts.id)) {
      issues.add(DiscordIssue(DiscordRule.listedTwice, webhook: i));
    }
    if (hook.label.runes.length > limits.maxLabelChars) {
      issues.add(DiscordIssue(DiscordRule.labelTooLong, webhook: i));
    }
    final threshold = hook.minMagnitude;
    // `!(a && b)`, so a NaN breaks the rule too.
    if (!(threshold >= low && threshold <= high)) {
      issues.add(DiscordIssue(DiscordRule.minMagnitudeOutOfRange, webhook: i));
    }
  }
  return issues;
}
