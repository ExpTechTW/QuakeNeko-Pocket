/// Settings › Discord notifications.
library;

import 'dart:async';

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/discord.dart';
import 'package:quakeneko_pocket/core/engine/model/wire.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/features/settings/domain/engine_text.dart';
import 'package:quakeneko_pocket/features/settings/domain/monitor_form.dart';
import 'package:quakeneko_pocket/features/settings/domain/webhook_draft.dart';
import 'package:quakeneko_pocket/features/settings/presentation/widgets/background_setting.dart';
import 'package:quakeneko_pocket/features/settings/presentation/widgets/secret_field.dart';
import 'package:quakeneko_pocket/features/settings/presentation/widgets/setting_parts.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// A test message on its way, sent, or refused with the engine's words.
typedef _Test = ({bool busy, String? error});

/// The webhooks the automatic reports go to, how later reports reach them, and
/// the theme of the report's image.
///
/// Text fields save on the keyboard's done, on leaving them and when the
/// section goes away; everything else saves at once.
class DiscordSection extends StatefulWidget {
  /// The section. [background] says whether reports still go out while the
  /// app is out of sight.
  const DiscordSection({this.background, super.key});

  /// Whether the monitor goes on while the app is out of sight.
  final BackgroundAccess? background;

  @override
  State<DiscordSection> createState() => _DiscordSectionState();
}

class _DiscordSectionState extends State<DiscordSection> {
  late final ConfigMirror _config;
  late final AppLifecycleListener _lifecycle;
  late List<WebhookDraft> _rows;
  DiscordErrors _errors = const DiscordErrors();
  final Map<_Option, String> _optionErrors = {};
  final Map<String, _Test> _tests = {};

  /// The row just added, whose URL takes the focus.
  String? _added;

  /// The list last sent: when the store comes back with it, it was this
  /// page's own save and not somebody else's change.
  WebhooksPatch? _sent;

  /// Saves run one after another, each from the rows as they are then.
  Future<void> _queue = Future.value();

  List<WebhookConfig> get _stored => _config.discord.value.webhooks;

  @override
  void initState() {
    super.initState();
    _config = context.read<ConfigMirror>();
    _rows = rowsOf(_stored);
    _config.discord.addListener(_follow);
    // The system may end the app once it is hidden, with a field still open.
    _lifecycle = AppLifecycleListener(onHide: () => unawaited(_save()));
  }

  @override
  void dispose() {
    unawaited(_save());
    _lifecycle.dispose();
    _config.discord.removeListener(_follow);
    super.dispose();
  }

  void _follow() => setState(() => _rows = syncRows(_rows, _stored, _sent));

  Future<void> _save() => _queue = _queue.then((_) async {
    final found = await saveWebhooks(
      _rows,
      stored: () => _stored,
      send: (webhooks) => _config.set(SectionName.discord, {
        'webhooks': [for (final hook in webhooks) hook.toJson()],
      }),
      onSend: (patch) => _sent = patch,
    );
    if (mounted) setState(() => _errors = found);
  });

  void _edit(String id, WebhookDraft Function(WebhookDraft row) change) =>
      setState(() {
        _rows = [for (final row in _rows) row.id == id ? change(row) : row];
      });

  void _add() {
    final row = WebhookDraft.fresh(newRowId());
    setState(() {
      _rows = [..._rows, row];
      _added = row.id;
    });
  }

  void _remove(String id) {
    setState(() {
      _rows = [
        for (final row in _rows)
          if (row.id != id) row,
      ];
      _tests.remove(id);
    });
    unawaited(_save());
  }

  Future<void> _test(String id) async {
    setState(() => _tests[id] = (busy: true, error: null));
    await _save();
    final row = _rows.where((row) => row.id == id).firstOrNull;
    final target = row == null ? null : testTarget(row.url, _stored);
    _Test? result;
    if (target != null) {
      try {
        final index = target.index;
        await (index == null
            ? _config.testDiscordUrl(target.url)
            : _config.testDiscord(index));
        result = (busy: false, error: null);
      } on Object catch (error) {
        result = (busy: false, error: engineText(error));
      }
    }
    if (!mounted) return;
    setState(() {
      final still = _rows.any((row) => row.id == id);
      result == null || !still ? _tests.remove(id) : _tests[id] = result;
    });
  }

  Future<void> _setOption(_Option option, WireEnum value) async {
    String? text;
    try {
      await _config.set(SectionName.discord, {option.wire: value.wire});
    } on Object catch (error) {
      final all = engineText(error);
      text =
          settingsProblems(all, 'discord')
              .where((problem) => problem.path == option.wire)
              .firstOrNull
              ?.message ??
          all;
    }
    if (!mounted) return;
    setState(() {
      text == null
          ? _optionErrors.remove(option)
          : _optionErrors[option] = text;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final discord = context.select<ConfigMirror, DiscordSettings>(
      (config) => config.discord.value,
    );
    final limits = context.select<ConfigMirror, DiscordLimits>(
      (config) => config.view.limits.discord,
    );
    final full = _rows.length >= limits.maxWebhooks;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        Row(
          children: [
            Expanded(child: SettingLabel(l10n.discordWebhooks)),
            QnCount('${_rows.length}/${limits.maxWebhooks}'),
          ],
        ),
        SettingHint(l10n.discordIntro),
        BackgroundNote(widget.background),
        for (final text in _errors.other) QnFieldNote(message: text),
        if (_rows.isEmpty) QnEmptyState(message: l10n.discordEmpty),
        for (final row in _rows)
          _WebhookRow(
            key: ValueKey(row.id),
            row: row,
            limits: limits,
            errors: _errors.rows[row.id] ?? const {},
            test: _tests[row.id],
            autofocus: row.id == _added,
            onEdit: (change) => _edit(row.id, change),
            onUrl: () {
              if (_tests[row.id]?.busy ?? false) return;
              setState(() => _tests.remove(row.id));
            },
            onCommit: () => unawaited(_save()),
            onTest: () => unawaited(_test(row.id)),
            onRemove: () => _remove(row.id),
          ),
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 8,
          runSpacing: 4,
          children: [
            SettingHint(l10n.discordSecretHint),
            QnButton(
              label: l10n.discordAdd,
              icon: Icons.add,
              reason: l10n.discordAddMax(max: '${limits.maxWebhooks}'),
              onPressed: full ? null : _add,
            ),
          ],
        ),
        SettingBlock(
          line: true,
          children: [
            SettingLabel(l10n.discordUpdateMode),
            for (final (mode, title, hint) in [
              (
                DiscordUpdateMode.newMessage,
                l10n.discordModeNew,
                l10n.discordModeNewHint,
              ),
              (
                DiscordUpdateMode.edit,
                l10n.discordModeEdit,
                l10n.discordModeEditHint,
              ),
            ])
              SettingOption(
                title: title,
                hint: hint,
                selected: mode == discord.updateMode,
                onSelected: () =>
                    unawaited(_setOption(_Option.updateMode, mode)),
              ),
            if (_optionErrors[_Option.updateMode] case final text?)
              QnFieldNote(message: text),
          ],
        ),
        SettingBlock(
          line: true,
          children: [
            SettingLabel(l10n.discordImageTheme),
            SettingChoices<DiscordImageTheme>(
              semanticLabel: l10n.discordImageTheme,
              value: discord.imageTheme,
              onSelected: (theme) =>
                  unawaited(_setOption(_Option.imageTheme, theme)),
              options: [
                (DiscordImageTheme.dark, l10n.settingsThemeDark),
                (DiscordImageTheme.light, l10n.settingsThemeLight),
              ],
            ),
            if (_optionErrors[_Option.imageTheme] case final text?)
              QnFieldNote(message: text),
          ],
        ),
      ],
    );
  }
}

/// The choices of the section beside its webhooks.
enum _Option {
  updateMode('update_mode'),
  imageTheme('image_theme');

  const _Option(this.wire);

  final String wire;
}

/// One webhook: name, switch and delete, its URL, then threshold and test.
class _WebhookRow extends StatefulWidget {
  const _WebhookRow({
    required this.row,
    required this.limits,
    required this.errors,
    required this.test,
    required this.autofocus,
    required this.onEdit,
    required this.onUrl,
    required this.onCommit,
    required this.onTest,
    required this.onRemove,
    super.key,
  });

  final WebhookDraft row;
  final DiscordLimits limits;
  final Map<WebhookField, WebhookProblem> errors;
  final _Test? test;
  final bool autofocus;
  final void Function(WebhookDraft Function(WebhookDraft row) change) onEdit;
  final VoidCallback onUrl;
  final VoidCallback onCommit;
  final VoidCallback onTest;
  final VoidCallback onRemove;

  @override
  State<_WebhookRow> createState() => _WebhookRowState();
}

class _WebhookRowState extends State<_WebhookRow> {
  late final TextEditingController _label;
  late final TextEditingController _url;
  late final TextEditingController _magnitude;

  @override
  void initState() {
    super.initState();
    _label = TextEditingController(text: widget.row.label);
    _url = TextEditingController(text: widget.row.url);
    _magnitude = TextEditingController(text: widget.row.magnitude);
  }

  @override
  void didUpdateWidget(_WebhookRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Somebody else changed the list; what is typed here is in the row.
    void show(TextEditingController field, String text) {
      if (field.text != text) field.text = text;
    }

    show(_label, widget.row.label);
    show(_url, widget.row.url);
    show(_magnitude, widget.row.magnitude);
  }

  @override
  void dispose() {
    _label.dispose();
    _url.dispose();
    _magnitude.dispose();
    super.dispose();
  }

  String? _error(WebhookField field, AppLocalizations l10n) =>
      switch (widget.errors[field]) {
        null => null,
        WebhookProblem.url => l10n.discordErrorUrl,
        WebhookProblem.duplicate => l10n.discordErrorDuplicate,
        WebhookProblem.label => l10n.discordErrorLabel(
          max: '${widget.limits.maxLabelChars}',
        ),
        WebhookProblem.magnitude => l10n.discordErrorMagnitude(
          min: numberText(widget.limits.minMagnitude.$1),
          max: numberText(widget.limits.minMagnitude.$2),
        ),
      };

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final row = widget.row;
    final test = widget.test;
    final busy = test?.busy ?? false;
    return QnCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 6,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 6,
            children: [
              Expanded(
                child: QnTextField(
                  controller: _label,
                  semanticLabel: l10n.discordLabel,
                  placeholder: l10n.discordLabelPlaceholder,
                  error: _error(WebhookField.label, l10n),
                  inputFormatters: [
                    LengthLimitingTextInputFormatter(
                      widget.limits.maxLabelChars,
                    ),
                  ],
                  onChanged: (text) =>
                      widget.onEdit((row) => row.copyWith(label: text)),
                  onSubmitted: (_) => widget.onCommit(),
                  onBlur: widget.onCommit,
                ),
              ),
              SettingToggle(
                label: l10n.discordEnabled,
                value: row.enabled,
                onChanged: (on) {
                  widget.onEdit((row) => row.copyWith(enabled: on));
                  widget.onCommit();
                },
              ),
              QnButton.icon(
                icon: Icons.delete_outline,
                tooltip: l10n.discordDelete,
                onPressed: widget.onRemove,
              ),
            ],
          ),
          SecretField(
            controller: _url,
            always: true,
            autofocus: widget.autofocus,
            semanticLabel: l10n.discordUrl,
            placeholder: l10n.discordUrlPlaceholder,
            error: _error(WebhookField.url, l10n),
            onChanged: (text) {
              widget.onEdit((row) => row.copyWith(url: text));
              widget.onUrl();
            },
            onSubmitted: (_) => widget.onCommit(),
            onBlur: widget.onCommit,
          ),
          Row(
            spacing: 6,
            children: [
              Expanded(
                child: Tooltip(
                  message: l10n.discordMinMagnitudeTip,
                  child: Text(
                    l10n.discordMinMagnitude,
                    style: context.qnText.smMuted,
                  ),
                ),
              ),
              SizedBox(
                width: 72,
                child: QnTextField(
                  controller: _magnitude,
                  semanticLabel: l10n.discordMinMagnitude,
                  mono: true,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                    signed: true,
                  ),
                  textInputAction: TextInputAction.done,
                  onChanged: (text) =>
                      widget.onEdit((row) => row.copyWith(magnitude: text)),
                  onSubmitted: (_) => widget.onCommit(),
                  onBlur: widget.onCommit,
                ),
              ),
              QnButton(
                label: l10n.discordTest,
                icon: Icons.send_outlined,
                busy: busy,
                tooltip: l10n.discordTestTip,
                reason: busy ? l10n.discordTestingHint : l10n.discordErrorUrl,
                onPressed: busy || row.url.trim().isEmpty
                    ? null
                    : widget.onTest,
              ),
            ],
          ),
          if (_error(WebhookField.minMagnitude, l10n) case final text?)
            QnFieldNote(message: text),
          if (test case (:final busy, :final error))
            if (busy)
              SettingHint(l10n.discordTestingHint)
            else
              QnFieldNote(
                level: error == null ? StatusLevel.ok : StatusLevel.danger,
                message: error ?? l10n.discordTestOk,
              ),
        ],
      ),
    );
  }
}
