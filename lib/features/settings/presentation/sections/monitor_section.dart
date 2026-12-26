/// Settings › Auto monitor.
library;

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/engine/engine_commands.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/engine/model/monitor.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/settings/domain/engine_text.dart';
import 'package:quakeneko_pocket/features/settings/domain/monitor_form.dart';
import 'package:quakeneko_pocket/features/settings/domain/notification_access.dart';
import 'package:quakeneko_pocket/features/settings/presentation/widgets/background_setting.dart';
import 'package:quakeneko_pocket/features/settings/presentation/widgets/followed_text.dart';
import 'package:quakeneko_pocket/features/settings/presentation/widgets/setting_parts.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// When the monitor starts, when it alerts and how, and under Advanced how it
/// looks for earthquakes.
///
/// A text field applies on the keyboard's done, on leaving it, and when the
/// section goes away, and only while every field is right.
class MonitorSection extends StatefulWidget {
  /// The section. Without [notifications] it says nothing about the system's
  /// permission, and without [onTestSound] there is no button to hear the
  /// sound.
  const MonitorSection({
    this.notifications,
    this.onTestSound,
    this.background,
    super.key,
  });

  /// The permission a notification needs.
  final NotificationAccess? notifications;

  /// Plays the alert sound once.
  final VoidCallback? onTestSound;

  /// Whether the monitor goes on while the app is out of sight.
  final BackgroundAccess? background;

  @override
  State<MonitorSection> createState() => _MonitorSectionState();
}

class _MonitorSectionState extends State<MonitorSection> {
  late final ConfigMirror _config;
  late final EngineWindow _engine;
  late final AppLifecycleListener _lifecycle;
  late final FollowedText _threshold;
  late final FollowedText _step;
  late final FollowedText _window;
  late final FollowedText _exclude;

  /// What was sent and has not come back yet. A box ticked right after a
  /// field was left is a change to this, not to what the store last said.
  MonitorSettings? _sent;
  bool _leaving = false;
  bool _advanced = false;
  bool _denied = false;
  String? _error;

  MonitorSettings get _settings => _sent ?? _config.monitor.value;

  MonitorDraft get _draft => monitorDraft(
    (
      threshold: _threshold.text,
      step: _step.text,
      window: _window.text,
      exclude: _exclude.text,
    ),
    _settings,
    _config.view.limits.monitor,
  );

  @override
  void initState() {
    super.initState();
    // Here and not on first use: the last use is while the section goes away.
    _config = context.read<ConfigMirror>();
    _engine = context.read<WindowScope>().window;
    final texts = monitorTexts(_settings);
    _threshold = FollowedText(texts.threshold);
    _step = FollowedText(texts.step);
    _window = FollowedText(texts.window);
    _exclude = FollowedText(texts.exclude);
    _config.monitor.addListener(_follow);
    _lifecycle = AppLifecycleListener(
      // The system may end the app once it is hidden, with a field still open.
      onHide: _commit,
      // The switch above asks for the same permission, and the user may come
      // from the system's settings.
      onResume: () => unawaited(_look()),
    );
    unawaited(_look());
  }

  @override
  void dispose() {
    _leaving = true;
    _commit();
    _lifecycle.dispose();
    _config.monitor.removeListener(_follow);
    for (final text in [_threshold, _step, _window, _exclude]) {
      text.dispose();
    }
    super.dispose();
  }

  void _follow() {
    final texts = monitorTexts(_config.monitor.value);
    setState(() {
      _sent = null;
      _threshold.follow(texts.threshold);
      _step.follow(texts.step);
      _window.follow(texts.window);
      _exclude.follow(texts.exclude);
    });
  }

  void _commit() {
    if (_draft.next case final next?) unawaited(_send(next));
  }

  Future<void> _send(MonitorSettings next) async {
    if (next == _settings) return;
    _sent = next;
    // Nothing to draw any more when the section goes away with a field open.
    if (!_leaving) setState(() => _error = null);
    try {
      await _engine.monitor(MonitorCommand.configure(next).toJson());
    } on Object catch (error) {
      final text = engineText(error);
      Log.warning('monitor settings: $text');
      _sent = null;
      if (mounted) setState(() => _error = text);
    }
  }

  /// Notifications are on in a new store, so nobody turned them on here and
  /// the system was never asked.
  Future<void> _look() async {
    if (!_config.monitor.value.popup) return;
    await _ask(widget.notifications?.granted);
  }

  Future<void> _ask(Future<bool> Function()? question) async {
    if (question == null) return;
    var granted = false;
    try {
      granted = await question();
    } on Object catch (error, stackTrace) {
      Log.handle(error, stackTrace, 'notification permission');
    }
    if (mounted) setState(() => _denied = !granted);
  }

  /// On top of [_settings] as it is when the box is ticked: leaving a field
  /// may just have changed it.
  void _change(MonitorSettings Function(MonitorSettings settings) change) =>
      unawaited(_send(change(_settings)));

  void _notify(bool on) {
    _change((settings) => settings.copyWith(popup: on));
    if (on) unawaited(_ask(widget.notifications?.request));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final settings = _settings;
    final draft = _draft;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        BackgroundNote(widget.background),
        if (_error case final error?)
          QnFieldNote(message: l10n.eventError(text: error)),
        SettingCheck(
          label: l10n.settingsMonitorAutostart,
          value: settings.autostart,
          onChanged: (on) =>
              _change((settings) => settings.copyWith(autostart: on)),
        ),
        if (widget.background case final background?)
          BackgroundSwitch(background),
        _NumberRow(
          label: l10n.settingsMonitorThreshold,
          hint: l10n.settingsMonitorThresholdTip,
          field: _threshold.field,
          problem: draft.threshold,
          // A threshold may be negative, and iOS has no minus on its keypad.
          signed: true,
          onChanged: () => setState(() {}),
          onCommit: _commit,
        ),
        Row(
          spacing: 8,
          children: [
            Expanded(
              child: SettingCheck(
                label: l10n.settingsMonitorSound,
                value: settings.sound,
                onChanged: (on) =>
                    _change((settings) => settings.copyWith(sound: on)),
              ),
            ),
            if (widget.onTestSound case final onTestSound?)
              QnButton(
                label: l10n.settingsMonitorSoundTest,
                icon: Icons.volume_up_outlined,
                variant: QnButtonVariant.ghost,
                onPressed: onTestSound,
              ),
          ],
        ),
        SettingCheck(
          label: l10n.settingsMonitorPopup,
          hint: l10n.settingsMonitorPopupTip,
          value: settings.popup,
          onChanged: _notify,
        ),
        if (_denied && settings.popup)
          QnFieldNote(
            level: StatusLevel.warn,
            message: l10n.settingsNotificationsDenied,
            action: QnButton(
              label: l10n.settingsNotificationsAllow,
              variant: QnButtonVariant.link,
              onPressed: () => unawaited(_ask(widget.notifications?.request)),
            ),
          ),
        QnSectionHeader(
          title: l10n.settingsMonitorAdvanced,
          open: _advanced,
          onToggle: () => setState(() => _advanced = !_advanced),
        ),
        if (_advanced) ...[
          _NumberRow(
            label: l10n.settingsMonitorStep,
            field: _step.field,
            problem: draft.step,
            onChanged: () => setState(() {}),
            onCommit: _commit,
          ),
          _NumberRow(
            label: l10n.settingsMonitorWindow,
            field: _window.field,
            problem: draft.window,
            onChanged: () => setState(() {}),
            onCommit: _commit,
          ),
          QnTextField(
            controller: _exclude.field,
            label: l10n.settingsMonitorExclude,
            placeholder: 'TW.NACB, IU.TATO',
            mono: true,
            error: _problemText(draft.exclude, l10n),
            onChanged: (_) => setState(() {}),
            onSubmitted: (_) => _commit(),
            onBlur: _commit,
          ),
          if (draft.exclude == null)
            SettingHint(l10n.settingsMonitorExcludeHint),
        ],
      ],
    );
  }
}

String? _problemText(MonitorProblem? problem, AppLocalizations l10n) =>
    switch (problem) {
      null => null,
      NotANumber() => l10n.monitorInvalidNumber,
      NotWhole() => l10n.monitorInvalidInteger,
      OutOfRange(:final min, :final max) => l10n.monitorInvalidRange(
        min: min,
        max: max,
      ),
      WindowTooShort(:final min) => l10n.monitorInvalidWindowStep(min: min),
      NotAStation(:final code) => l10n.monitorInvalidStation(code: code),
    };

/// A number beside its name, and under both why it cannot be used.
class _NumberRow extends StatelessWidget {
  const _NumberRow({
    required this.label,
    required this.field,
    required this.problem,
    required this.onChanged,
    required this.onCommit,
    this.hint,
    this.signed = false,
  });

  final String label;
  final String? hint;
  final TextEditingController field;
  final MonitorProblem? problem;
  final bool signed;
  final VoidCallback onChanged;
  final VoidCallback onCommit;

  @override
  Widget build(BuildContext context) {
    final problem = _problemText(this.problem, AppLocalizations.of(context));
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 4,
      children: [
        Row(
          spacing: 8,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: context.qnText.ui),
                  if (hint case final hint?) SettingHint(hint),
                ],
              ),
            ),
            SizedBox(
              width: 96,
              child: QnTextField(
                controller: field,
                semanticLabel: label,
                mono: true,
                keyboardType: signed
                    ? const TextInputType.numberWithOptions(
                        decimal: true,
                        signed: true,
                      )
                    : TextInputType.number,
                textInputAction: TextInputAction.done,
                onChanged: (_) => onChanged(),
                onSubmitted: (_) => onCommit(),
                onBlur: onCommit,
              ),
            ),
          ],
        ),
        if (problem != null) QnFieldNote(message: problem),
      ],
    );
  }
}
