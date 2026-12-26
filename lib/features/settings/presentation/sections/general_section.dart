/// Settings › General.
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/display/shown_path.dart';
import 'package:quakeneko_pocket/core/engine/engine_commands.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/engine/session/engine_session.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/core/window/language_sync.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/settings/presentation/widgets/setting_parts.dart';
import 'package:quakeneko_pocket/l10n/app_language.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/navigation/app_routes.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Theme, language, and where the engine keeps its files.
class GeneralSection extends StatefulWidget {
  /// The section. [onOpenLog] shows the runtime log; without it there is no
  /// button.
  const GeneralSection({this.onOpenLog, super.key});

  /// Opens the log page.
  final VoidCallback? onOpenLog;

  @override
  State<GeneralSection> createState() => _GeneralSectionState();
}

class _GeneralSectionState extends State<GeneralSection> {
  String? _logFolder;

  @override
  void initState() {
    super.initState();
    unawaited(_readLogFolder());
  }

  Future<void> _readLogFolder() async {
    try {
      final folder = await context.read<WindowScope>().window.logDir();
      if (mounted) setState(() => _logFolder = folder);
    } catch (error, stackTrace) {
      Log.handle(error, stackTrace, 'log_dir failed');
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final language = context.watch<LanguageSync>();
    final config = context.read<ConfigMirror>();
    final chosen = language.followsSystem ? null : language.language;
    String name(AppLanguage? language) =>
        language?.label(l10n) ?? l10n.settingsLanguageSystem;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SettingBlock(
          children: [
            SettingLabel(l10n.settingsTheme),
            SettingChoices<ThemeSetting>(
              semanticLabel: l10n.settingsTheme,
              value: context.select<ConfigMirror, ThemeSetting>(
                (config) => config.general.value.theme,
              ),
              onSelected: (theme) => unawaited(
                config.updateGeneral((g) => g.copyWith(theme: theme)),
              ),
              options: [
                (ThemeSetting.dark, l10n.settingsThemeDark),
                (ThemeSetting.light, l10n.settingsThemeLight),
                (ThemeSetting.system, l10n.settingsThemeSystem),
              ],
            ),
          ],
        ),
        SettingBlock(
          children: [
            SettingLabel(l10n.settingsLanguage),
            // A menu: six names do not fit beside each other on a phone.
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: QnMenuButton(
                label: name(chosen),
                semanticLabel: '${l10n.settingsLanguage}: ${name(chosen)}',
                entries: (context) => [
                  for (final option in [null, ...AppLanguage.values])
                    QnMenuItem(
                      label: name(option),
                      checked: option == chosen,
                      onPressed: () => unawaited(language.choose(option)),
                    ),
                ],
              ),
            ),
          ],
        ),
        SettingBlock(
          children: [
            SettingLabel(l10n.settingsEventFolder),
            ValueListenableBuilder(
              valueListenable: context.read<EngineSession>().savedEvents,
              builder: (context, saved, _) => SettingValue(_path(saved?.dir)),
            ),
          ],
        ),
        SettingBlock(
          children: [
            SettingLabel(
              l10n.settingsLogFolder,
              actions: [
                if (widget.onOpenLog case final onOpenLog?)
                  QnButton(
                    label: l10n.logHeader,
                    icon: Icons.article_outlined,
                    onPressed: onOpenLog,
                  ),
              ],
            ),
            SettingValue(_path(_logFolder)),
            SettingHint(l10n.settingsLogRotationHint),
          ],
        ),
        if (kDebugMode)
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: QnButton(
              // For the people who build the app; a release has neither the
              // button nor the page.
              label: 'Component gallery',
              onPressed: () => context.pushNamed(AppRoutes.gallery),
            ),
          ),
      ],
    );
  }
}

String _path(String? path) =>
    path == null || path.isEmpty ? dash : shownPath(path);
