/// The settings, all of them the engine's.
library;

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/engine/engine_commands.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/settings/domain/notification_access.dart';
import 'package:quakeneko_pocket/features/settings/domain/settings_section.dart';
import 'package:quakeneko_pocket/features/settings/presentation/sections/about_section.dart';
import 'package:quakeneko_pocket/features/settings/presentation/sections/backup_section.dart';
import 'package:quakeneko_pocket/features/settings/presentation/sections/discord_section.dart';
import 'package:quakeneko_pocket/features/settings/presentation/sections/display_section.dart';
import 'package:quakeneko_pocket/features/settings/presentation/sections/general_section.dart';
import 'package:quakeneko_pocket/features/settings/presentation/sections/monitor_section.dart';
import 'package:quakeneko_pocket/features/settings/presentation/sections/responses_section.dart';
import 'package:quakeneko_pocket/features/settings/presentation/sections/shortcuts_section.dart';
import 'package:quakeneko_pocket/features/settings/presentation/sections/sources_section.dart';
import 'package:quakeneko_pocket/features/settings/presentation/sections/time_section.dart';
import 'package:quakeneko_pocket/features/settings/presentation/widgets/background_setting.dart';
import 'package:quakeneko_pocket/features/settings/presentation/widgets/setting_parts.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/files/drop_region.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// From this width on the list stays beside the section.
const double _besideWidth = 560;

/// How wide the list is then.
const double _listWidth = 172;

/// The widest a form gets.
const double _formWidth = 640;

/// The settings page: a list of sections beside the one that is open, or on a
/// narrow screen the list and then the section.
class SettingsPage extends StatefulWidget {
  /// The page, at [initialSection] when it is opened for one.
  const SettingsPage({
    this.initialSection,
    this.onOpenLog,
    this.notifications,
    this.onTestSound,
    this.background,
    super.key,
  });

  /// The section to show first; null is the list, or General beside it.
  final SettingsSection? initialSection;

  /// Opens the runtime log.
  final VoidCallback? onOpenLog;

  /// The system's permission to post notifications: asked for when the user
  /// turns them on, and its refusal shown beside the setting.
  final NotificationAccess? notifications;

  /// Plays the alert sound once.
  final VoidCallback? onTestSound;

  /// Whether the monitor goes on while the app is out of sight. Without it the
  /// page says that it stops.
  final BackgroundAccess? background;

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late SettingsSection? _section = widget.initialSection;
  late final EngineWindow _engine = context.read<WindowScope>().window;
  final SectionBack _inner = SectionBack(null);

  @override
  void didUpdateWidget(SettingsPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialSection != widget.initialSection) {
      _section = widget.initialSection;
    }
  }

  @override
  void dispose() {
    _inner.dispose();
    super.dispose();
  }

  void _show(SettingsSection? section) {
    if (section == _section) return;
    // What the old section had open goes with it.
    _inner.value = null;
    setState(() => _section = section);
  }

  /// Response files dropped anywhere on the page go into the library while its
  /// section is open. The section hears of them as of any other import.
  Future<void> _importResponses(List<String> paths) =>
      _engine.importResponseFiles(paths);

  @override
  Widget build(BuildContext context) => DropRegion(
    hint: AppLocalizations.of(context).responsesDropHint,
    onFiles: _section == SettingsSection.responses ? _importResponses : null,
    child: _page(context),
  );

  Widget _page(BuildContext context) => Scaffold(
    backgroundColor: context.qnColors.panel,
    body: SafeArea(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final beside = constraints.maxWidth >= _besideWidth;
          return ListenableBuilder(
            listenable: _inner,
            builder: (context, child) {
              final close = _inner.value;
              // Opened for one section, going back returns to what opened it.
              final atStart =
                  beside ||
                  _section == null ||
                  _section == widget.initialSection;
              return PopScope(
                canPop: close == null && atStart,
                onPopInvokedWithResult: (popped, _) {
                  if (popped) return;
                  close == null ? _show(null) : close();
                },
                child: child!,
              );
            },
            child: beside ? _beside() : _paged(),
          );
        },
      ),
    ),
  );

  Widget _beside() {
    final l10n = AppLocalizations.of(context);
    final section = _section ?? SettingsSection.general;
    return QnPanelFrame(
      bar: _Bar(title: l10n.actionSettings),
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            width: _listWidth,
            decoration: BoxDecoration(
              border: BorderDirectional(
                end: BorderSide(color: context.qnColors.border),
              ),
            ),
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(6),
              child: QnTabs<SettingsSection>(
                look: QnTabLook.nav,
                value: section,
                onSelected: _show,
                tabs: [
                  for (final section in SettingsSection.values)
                    QnTab(
                      value: section,
                      label: section.title(l10n),
                      icon: section.icon,
                    ),
                ],
              ),
            ),
          ),
          Expanded(child: _body(section)),
        ],
      ),
    );
  }

  Widget _paged() {
    final l10n = AppLocalizations.of(context);
    final section = _section;
    return QnPanelFrame(
      bar: _Bar(title: section?.title(l10n) ?? l10n.actionSettings),
      body: section == null
          ? ListView(
              children: [
                for (final section in SettingsSection.values)
                  QnListRow(
                    title: section.title(l10n),
                    leading: Icon(
                      section.icon,
                      size: context.qnDensity.icon,
                      color: context.qnColors.mutedForeground,
                    ),
                    trailing: Icon(
                      Icons.chevron_right,
                      size: context.qnDensity.icon,
                      color: context.qnColors.mutedForeground,
                    ),
                    onTap: () => _show(section),
                  ),
              ],
            )
          : _body(section),
    );
  }

  Widget _body(SettingsSection section) => SingleChildScrollView(
    // A new section starts at its top.
    key: ValueKey(section),
    padding: const EdgeInsets.fromLTRB(12, 10, 12, 16),
    child: Align(
      alignment: AlignmentDirectional.topStart,
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: section.wide ? double.infinity : _formWidth,
        ),
        child: switch (section) {
          SettingsSection.general => GeneralSection(
            onOpenLog: widget.onOpenLog,
          ),
          SettingsSection.sources => SourcesSection(back: _inner),
          SettingsSection.responses => const ResponsesSection(),
          SettingsSection.display => const DisplaySection(),
          SettingsSection.monitor => MonitorSection(
            notifications: widget.notifications,
            onTestSound: widget.onTestSound,
            background: widget.background,
          ),
          SettingsSection.discord => DiscordSection(
            background: widget.background,
          ),
          SettingsSection.time => const TimeSection(),
          SettingsSection.shortcuts => const ShortcutsSection(),
          SettingsSection.backup => BackupSection(back: _inner),
          SettingsSection.about => const AboutSection(),
        },
      ),
    ),
  );
}

class _Bar extends StatelessWidget {
  const _Bar({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) => QnBar(
    children: [
      QnButton.icon(
        icon: Icons.arrow_back,
        tooltip: AppLocalizations.of(context).a11yBack,
        onPressed: () => unawaited(Navigator.of(context).maybePop()),
      ),
      Expanded(
        child: Semantics(
          header: true,
          child: Text(
            title,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.qnText.uiStrong,
          ),
        ),
      ),
    ],
  );
}

/// How a section is listed.
extension on SettingsSection {
  String title(AppLocalizations l10n) => switch (this) {
    SettingsSection.general => l10n.settingsCatGeneral,
    SettingsSection.sources => l10n.settingsCatSources,
    SettingsSection.responses => l10n.settingsResponsesTab,
    SettingsSection.display => l10n.settingsCatDisplay,
    SettingsSection.monitor => l10n.settingsCatMonitor,
    SettingsSection.discord => l10n.settingsCatDiscord,
    SettingsSection.time => l10n.settingsCatTime,
    SettingsSection.shortcuts => l10n.topShortcuts,
    SettingsSection.backup => l10n.settingsCatBackup,
    SettingsSection.about => l10n.settingsCatAbout,
  };

  IconData get icon => switch (this) {
    SettingsSection.general => Icons.tune,
    SettingsSection.sources => Icons.dns_outlined,
    SettingsSection.responses => Icons.storage,
    SettingsSection.display => Icons.palette_outlined,
    SettingsSection.monitor => Icons.monitor_heart_outlined,
    SettingsSection.discord => Icons.webhook,
    SettingsSection.time => Icons.schedule,
    SettingsSection.shortcuts => Icons.keyboard_outlined,
    SettingsSection.backup => Icons.archive_outlined,
    SettingsSection.about => Icons.info_outline,
  };
}
