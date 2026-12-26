/// Settings › Time.
library;

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/engine/session/engine_session.dart';
import 'package:quakeneko_pocket/features/settings/presentation/widgets/setting_parts.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// The time zone and the NTP server.
class TimeSection extends StatelessWidget {
  /// The section.
  const TimeSection({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final config = context.read<ConfigMirror>();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SettingBlock(
          children: [
            SettingLabel(l10n.settingsTimezone),
            SettingChoices<TimezoneSetting>(
              semanticLabel: l10n.settingsTimezone,
              value: context.select<ConfigMirror, TimezoneSetting>(
                (config) => config.general.value.timezone,
              ),
              onSelected: (zone) => unawaited(
                config.updateGeneral((g) => g.copyWith(timezone: zone)),
              ),
              options: [
                (TimezoneSetting.utc, l10n.settingsTimezoneUtc),
                (TimezoneSetting.taipei, l10n.settingsTimezoneTaipei),
              ],
            ),
          ],
        ),
        const _NtpServer(),
      ],
    );
  }
}

/// The host that is stored, empty for the built-in one, and under it the
/// server the engine's clock uses and how it stands.
class _NtpServer extends StatefulWidget {
  const _NtpServer();

  @override
  State<_NtpServer> createState() => _NtpServerState();
}

class _NtpServerState extends State<_NtpServer> {
  late final ConfigMirror _config = context.read<ConfigMirror>();
  late String _followed;
  late final TextEditingController _host = TextEditingController(text: _stored);
  bool _invalid = false;

  String get _stored => _config.ntpServer.value ?? '';

  @override
  void initState() {
    super.initState();
    _followed = _stored;
    _config.ntpServer.addListener(_follow);
  }

  @override
  void dispose() {
    _config.ntpServer.removeListener(_follow);
    _host.dispose();
    super.dispose();
  }

  /// A host nobody is editing here goes along with what is stored.
  void _follow() {
    if (_host.text == _followed) _host.text = _stored;
    setState(() => _followed = _stored);
  }

  Future<void> _set() async {
    final host = _host.text.trim();
    if (host == _stored) return;
    setState(() => _invalid = false);
    try {
      await _config.set(SectionName.time, {
        'ntp_server': host.isEmpty ? null : host,
      });
      if (!mounted) return;
      _host.text = host;
      setState(() => _followed = host);
    } on Object {
      // The engine's words are about its own parser; the page has better ones.
      if (mounted) setState(() => _invalid = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return SettingBlock(
      children: [
        SettingLabel(l10n.settingsNtp),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 6,
          children: [
            Expanded(
              child: QnTextField(
                controller: _host,
                semanticLabel: l10n.settingsNtp,
                placeholder: l10n.settingsNtpBuiltin,
                keyboardType: TextInputType.url,
                error: _invalid ? l10n.settingsNtpInvalid : null,
                onChanged: (_) => setState(() => _invalid = false),
                onSubmitted: (_) => unawaited(_set()),
              ),
            ),
            QnButton(
              label: l10n.settingsNtpSet,
              reason: l10n.backupNoChange,
              onPressed: _host.text.trim() == _stored
                  ? null
                  : () => unawaited(_set()),
            ),
          ],
        ),
        ValueListenableBuilder(
          valueListenable: context.read<EngineSession>().stats,
          builder: (context, stats, _) {
            final ntp = stats.ntp;
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (ntp.server.isNotEmpty)
                  Text(
                    l10n.settingsNtpInUse(server: ntp.server),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.qnText.monoMicroMuted,
                  ),
                SettingHint(
                  ntp.synced
                      ? l10n.settingsNtpSynced(
                          ms: signed(
                            (ntp.offsetS * Duration.millisecondsPerSecond)
                                .roundToDouble(),
                            0,
                          ),
                        )
                      : l10n.settingsNtpUnsynced,
                ),
              ],
            );
          },
        ),
      ],
    );
  }
}
