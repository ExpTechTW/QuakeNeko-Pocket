/// The Discord section's draft of the webhook list.
///
/// The engine owns `discord.webhooks` and checks the list as one. The page
/// edits rows and saves them all; a row the engine refuses keeps its draft and
/// shows why, while the rest still saves: the refused one is sent again as the
/// store holds it, or left out when it was never saved.
library;

import 'package:quakeneko_pocket/core/engine/model/discord.dart';
import 'package:quakeneko_pocket/features/settings/domain/engine_text.dart';

/// The fields of a webhook the engine checks.
enum WebhookField {
  /// Its name.
  label('label'),

  /// Its address.
  url('url'),

  /// Its threshold.
  minMagnitude('min_magnitude');

  const WebhookField(this.wire);

  /// The engine's name for it, in the path of a problem.
  final String wire;
}

/// What is wrong with a field. The page words it.
enum WebhookProblem {
  /// Not a webhook URL.
  url,

  /// The webhook is in the list already.
  duplicate,

  /// The name is too long.
  label,

  /// The threshold is no number, or outside the range.
  magnitude,
}

/// One webhook as the page edits it.
///
/// It has no text form on purpose: [url] is a secret.
final class WebhookDraft {
  /// A row as it is typed.
  const WebhookDraft({
    required this.id,
    this.label = '',
    this.url = '',
    this.enabled = true,
    this.magnitude = '',
    this.saved,
  });

  /// A row for a webhook that is not saved yet, with the engine's threshold.
  WebhookDraft.fresh(this.id)
    : label = '',
      url = '',
      enabled = true,
      magnitude = magnitudeText(defaultWebhookMinMagnitude),
      saved = null;

  /// The row of a stored webhook.
  WebhookDraft.of(WebhookConfig hook, this.id)
    : label = hook.label,
      url = hook.url,
      enabled = hook.enabled,
      magnitude = magnitudeText(hook.minMagnitude),
      saved = hook;

  /// The page's key for the row. Never sent.
  final String id;

  /// Its name.
  final String label;

  /// Its address.
  final String url;

  /// Whether reports go to it.
  final bool enabled;

  /// The threshold as typed.
  final String magnitude;

  /// What the store holds for the row; null until it is first saved.
  final WebhookConfig? saved;

  /// Never saved, and still without a URL: there is nothing to send.
  bool get isUnstarted => saved == null && url.trim().isEmpty;

  /// The row with other text.
  WebhookDraft copyWith({
    String? label,
    String? url,
    bool? enabled,
    String? magnitude,
  }) => WebhookDraft(
    id: id,
    label: label ?? this.label,
    url: url ?? this.url,
    enabled: enabled ?? this.enabled,
    magnitude: magnitude ?? this.magnitude,
    saved: saved,
  );

  /// The row once the store holds [hook] for it.
  WebhookDraft withSaved(WebhookConfig? hook) => WebhookDraft(
    id: id,
    label: label,
    url: url,
    enabled: enabled,
    magnitude: magnitude,
    saved: hook,
  );
}

int _sequence = 0;

/// A key for a new row.
String newRowId() => 'webhook-${++_sequence}';

/// A threshold as the field shows it, with a decimal: `3.0`, `2.75`.
String magnitudeText(double magnitude) => magnitude == magnitude.roundToDouble()
    ? magnitude.toStringAsFixed(1)
    : '$magnitude';

/// The typed threshold; null when it is no number.
double? parseMagnitude(String text) {
  final value = double.tryParse(text.trim());
  return value != null && value.isFinite ? value : null;
}

/// The rows of the stored list.
List<WebhookDraft> rowsOf(
  List<WebhookConfig> stored, {
  String Function() makeId = newRowId,
}) => [for (final hook in stored) WebhookDraft.of(hook, makeId())];

/// Whether two lists hold the same webhooks in the same order.
bool sameWebhooks(List<WebhookConfig> a, List<WebhookConfig> b) {
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}

/// A list to send. `ids[i]` is the row of `webhooks[i]`, so a problem at one
/// is the other's.
typedef WebhooksPatch = ({List<WebhookConfig> webhooks, List<String> ids});

/// The list [rows] make, trimmed as the engine stores it. A row that is not
/// started is left out. One in [hold], whose draft the engine refused, or
/// whose threshold is no number, goes as the store has it.
WebhooksPatch webhooksPatch(
  List<WebhookDraft> rows, [
  Set<String> hold = const {},
]) {
  final webhooks = <WebhookConfig>[];
  final ids = <String>[];
  for (final row in rows) {
    final magnitude = parseMagnitude(row.magnitude);
    final hook = hold.contains(row.id) || magnitude == null || row.isUnstarted
        ? row.saved
        : WebhookConfig(
            label: row.label.trim(),
            url: row.url.trim(),
            enabled: row.enabled,
            minMagnitude: magnitude,
          );
    if (hook == null) continue;
    webhooks.add(hook);
    ids.add(row.id);
  }
  return (webhooks: webhooks, ids: ids);
}

/// The rows once the store's list is [stored].
///
/// The same list object when nothing changed. When [stored] is what was
/// [sent], the page's own save came back: the drafts stay as typed. Otherwise
/// somebody else changed the list, and the rows become it, keeping their keys
/// in order so that no field loses the focus, with the unsaved ones after it.
List<WebhookDraft> syncRows(
  List<WebhookDraft> rows,
  List<WebhookConfig> stored,
  WebhooksPatch? sent, {
  String Function() makeId = newRowId,
}) {
  final believed = [for (final row in rows) ?row.saved];
  if (sameWebhooks(believed, stored)) return rows;
  if (sent != null && sameWebhooks(sent.webhooks, stored)) {
    return [
      for (final row in rows)
        if (sent.ids.indexOf(row.id) case final at when at >= 0)
          stored[at] == row.saved ? row : row.withSaved(stored[at])
        else
          row.saved == null ? row : row.withSaved(null),
    ];
  }
  final savedIds = [
    for (final row in rows)
      if (row.saved != null) row.id,
  ];
  return [
    for (final (i, hook) in stored.indexed)
      WebhookDraft.of(hook, savedIds.elementAtOrNull(i) ?? makeId()),
    for (final row in rows)
      if (row.saved == null) row,
  ];
}

/// One problem of a refused `set`: the path in the section, null for the
/// section as a whole, and the engine's words.
typedef SettingsProblem = ({String? path, String message});

const String _invalid = 'invalid settings: ';

/// The problems in [text], the engine's refusal of a `set` of [section]:
/// `invalid settings: <section>.<path>: <message>; …`. Any other text is one
/// problem without a path.
List<SettingsProblem> settingsProblems(String text, String section) {
  if (!text.startsWith(_invalid)) return [(path: null, message: text)];
  final body = text.substring(_invalid.length);
  final starts = RegExp('(?:^|; )$section(?:\\.([^\\s:;]+))?: ')
      .allMatches(body)
      .toList();
  if (starts.isEmpty) return [(path: null, message: body)];
  return [
    for (final (i, start) in starts.indexed)
      (
        path: start.group(1),
        message: body.substring(
          start.end,
          starts.elementAtOrNull(i + 1)?.start ?? body.length,
        ),
      ),
  ];
}

/// The errors the section shows, each where its path points.
final class DiscordErrors {
  /// The errors of one save.
  const DiscordErrors({this.rows = const {}, this.other = const []});

  /// By row key, then by field.
  final Map<String, Map<WebhookField, WebhookProblem>> rows;

  /// What belongs to no field, in the engine's words.
  final List<String> other;

  /// These with [more]; for a field in both, these.
  DiscordErrors and(DiscordErrors more) => DiscordErrors(
    rows: {
      for (final id in {...rows.keys, ...more.rows.keys})
        id: {...?more.rows[id], ...?rows[id]},
    },
    other: {...other, ...more.other}.toList(),
  );
}

final RegExp _rowPath = RegExp(
  r'^webhooks\[(\d+)\]\.(label|url|min_magnitude)$',
);
final RegExp _webhookId = RegExp(r'/api/webhooks/(\d+)/');

/// The problems of a refused list at the rows they name.
DiscordErrors discordErrors(
  List<SettingsProblem> problems,
  WebhooksPatch sent,
) {
  final rows = <String, Map<WebhookField, WebhookProblem>>{};
  final other = <String>[];
  for (final (:path, :message) in problems) {
    final match = path == null ? null : _rowPath.firstMatch(path);
    final index = match == null ? -1 : int.parse(match.group(1)!);
    if (match == null || index >= sent.ids.length) {
      other.add(path == null ? message : '$path: $message');
      continue;
    }
    final field = WebhookField.values.firstWhere(
      (field) => field.wire == match.group(2),
    );
    rows
        .putIfAbsent(sent.ids[index], () => {})
        .putIfAbsent(field, () => _problemOf(field, message, sent, index));
  }
  return DiscordErrors(rows: rows, other: other);
}

/// The engine sends no code with its words, so a duplicate is told by them, or
/// by an earlier entry with the same webhook id.
WebhookProblem _problemOf(
  WebhookField field,
  String message,
  WebhooksPatch sent,
  int index,
) {
  switch (field) {
    case WebhookField.label:
      return WebhookProblem.label;
    case WebhookField.minMagnitude:
      return WebhookProblem.magnitude;
    case WebhookField.url:
      String? idOf(WebhookConfig hook) =>
          _webhookId.firstMatch(hook.url)?.group(1);
      final id = idOf(sent.webhooks[index]);
      final listed =
          id != null &&
          sent.webhooks.take(index).any((hook) => idOf(hook) == id);
      return listed || message.contains('listed twice')
          ? WebhookProblem.duplicate
          : WebhookProblem.url;
  }
}

/// The page's own check: a threshold that is no number is never sent. A row
/// that is not started is not judged.
DiscordErrors localDiscordErrors(List<WebhookDraft> rows) => DiscordErrors(
  rows: {
    for (final row in rows)
      if (!row.isUnstarted && parseMagnitude(row.magnitude) == null)
        row.id: {WebhookField.minMagnitude: WebhookProblem.magnitude},
  },
);

/// Saves [rows] through [send], unless the store already holds what they make;
/// [stored] is read before each try.
///
/// When the engine refuses rows, the list goes again with those held as
/// stored, so every other change still saves. [onSend] sees each list just
/// before it goes. Answers the errors to show, and never throws.
Future<DiscordErrors> saveWebhooks(
  List<WebhookDraft> rows, {
  required List<WebhookConfig> Function() stored,
  required Future<void> Function(List<WebhookConfig> webhooks) send,
  void Function(WebhooksPatch patch)? onSend,
}) async {
  var errors = localDiscordErrors(rows);
  final hold = errors.rows.keys.toSet();
  for (var attempt = 0; attempt < 2; attempt++) {
    final patch = webhooksPatch(rows, hold);
    if (sameWebhooks(patch.webhooks, stored())) break;
    onSend?.call(patch);
    try {
      await send(patch.webhooks);
      break;
    } on Object catch (error) {
      final found = discordErrors(
        settingsProblems(engineText(error), 'discord'),
        patch,
      );
      errors = errors.and(found);
      final refused = found.rows.keys.toSet().difference(hold);
      if (refused.isEmpty) break;
      hold.addAll(refused);
    }
  }
  return errors;
}

/// Where a test for a row with [url] goes: the stored webhook that has it, by
/// its place, else the typed URL. Null when there is none.
({int? index, String url})? testTarget(String url, List<WebhookConfig> stored) {
  final typed = url.trim();
  if (typed.isEmpty) return null;
  final index = stored.indexWhere((hook) => hook.url == typed);
  return (index: index < 0 ? null : index, url: typed);
}
