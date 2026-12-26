/// Settings › About.
library;

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/build_info.g.dart';
import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/engine/engine_info.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/features/settings/domain/attributions.dart';
import 'package:quakeneko_pocket/features/settings/domain/engine_text.dart';
import 'package:quakeneko_pocket/features/settings/domain/settings_files.dart';
import 'package:quakeneko_pocket/features/settings/presentation/widgets/setting_parts.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Where the app's source is. The licence asks that whoever has the app can
/// get it.
const String _source = 'https://github.com/ExpTechTW/QuakeNeko-Pocket';

/// The app's version, its licence, and whose work it is built on.
class AboutSection extends StatefulWidget {
  /// The section.
  const AboutSection({super.key});

  @override
  State<AboutSection> createState() => _AboutSectionState();
}

class _AboutSectionState extends State<AboutSection> {
  String? _error;

  Future<void> _open(String link) async {
    final files = context.read<SettingsFiles>();
    setState(() => _error = null);
    try {
      await files.openLink(Uri.parse(link));
    } on Object catch (error) {
      final text = engineText(error);
      Log.warning('about: $text');
      if (mounted) setState(() => _error = text);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = context.qnText;
    final engine = context.watch<EngineInfo?>()?.engineVersion ?? '';
    final version = kBuildLabel.isEmpty ? dash : kBuildLabel;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        QnCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 2,
            children: [
              Text('QuakeNeko Pocket \u2022 $version', style: text.uiStrong),
              for (final (label, value) in [
                (l10n.aboutVersion, '$version $kBuildDate'.trimRight()),
                (l10n.settingsAboutCommit, kGitCommit),
                (l10n.settingsAboutEngine, engine.isEmpty ? dash : engine),
              ])
                Text('$label $value', style: text.monoSm),
            ],
          ),
        ),
        SettingBlock(
          children: [
            SettingLabel(l10n.settingsAboutLicenseTitle),
            SettingHint(l10n.settingsAboutLicense),
            Wrap(
              spacing: 4,
              children: [
                QnButton(
                  label: l10n.settingsAboutLicenseText,
                  icon: Icons.open_in_new,
                  onPressed: () =>
                      unawaited(_open('$_source/blob/main/LICENSE')),
                ),
                QnButton(
                  label: l10n.settingsAboutSource,
                  icon: Icons.code,
                  onPressed: () => unawaited(_open(_source)),
                ),
                QnButton(
                  label: l10n.settingsAboutPackages,
                  icon: Icons.article_outlined,
                  onPressed: () => showLicensePage(
                    context: context,
                    applicationName: 'QuakeNeko Pocket',
                    applicationVersion: version,
                  ),
                ),
              ],
            ),
            if (_error case final error?)
              QnFieldNote(message: l10n.settingsAboutLinkFailed(error: error)),
          ],
        ),
        SettingLabel(l10n.settingsAboutData),
        SettingHint(l10n.settingsAboutDataHint),
        for (final group in AttributionGroup.values) ...[
          Text(switch (group) {
            AttributionGroup.maps => l10n.settingsAboutMaps,
            AttributionGroup.velocity => l10n.settingsAboutVelocity,
            AttributionGroup.picking => l10n.settingsAboutPicking,
            AttributionGroup.fonts => l10n.settingsAboutFonts,
          }, style: text.uiStrong),
          for (final work in attributions)
            if (work.group == group) _WorkRow(work: work, onOpen: _open),
        ],
      ],
    );
  }
}

/// One work: its name, its terms and who made it.
class _WorkRow extends StatelessWidget {
  const _WorkRow({required this.work, required this.onOpen});

  final Attribution work;
  final Future<void> Function(String link) onOpen;

  @override
  Widget build(BuildContext context) {
    final text = context.qnText;
    final link = work.link;
    return QnListRow.custom(
      onTap: link == null ? null : () => unawaited(onOpen(link)),
      child: Row(
        spacing: 8,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(work.name, style: text.ui),
                if (work.terms case final terms?)
                  Text(terms, style: text.smMuted),
                Text(work.citation, style: text.microMuted),
              ],
            ),
          ),
          if (link != null)
            Icon(
              Icons.open_in_new,
              size: context.qnDensity.icon,
              color: context.qnColors.mutedForeground,
            ),
        ],
      ),
    );
  }
}
