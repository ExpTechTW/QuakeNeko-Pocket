/// Whether the monitor goes on while the app is out of sight, and its switch.
library;

import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/features/background/domain/background_state.dart';
import 'package:quakeneko_pocket/features/settings/presentation/widgets/setting_parts.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// What holds, and the way to change it. `choose` asks for the permission to
/// post the notification that goes with it, and answers false when the user
/// turned that down: nothing changed then.
typedef BackgroundAccess = ({
  ValueListenable<BackgroundState> state,
  Future<bool> Function({required bool on}) choose,
});

/// Builds from [access]'s state; without one, from that of a system that has
/// no such thing.
Widget _listen(
  BackgroundAccess? access,
  Widget Function(BuildContext context, BackgroundState state) build,
) => access == null
    ? Builder(builder: (context) => build(context, BackgroundState.unsupported))
    : ValueListenableBuilder(
        valueListenable: access.state,
        builder: (context, state, _) => build(context, state),
      );

/// One sentence: what becomes of the monitor once the user leaves the app.
class BackgroundNote extends StatelessWidget {
  /// The sentence for [access].
  const BackgroundNote(this.access, {super.key});

  /// What holds.
  final BackgroundAccess? access;

  @override
  Widget build(BuildContext context) => _listen(access, (context, state) {
    final l10n = AppLocalizations.of(context);
    return SettingHint(switch (state) {
      BackgroundState.unsupported => l10n.backgroundIosNote,
      BackgroundState.on => l10n.backgroundMonitorNoteKept,
      _ => l10n.backgroundMonitorNote,
    });
  });
}

/// The switch, and why it does not do what it says. Nothing where the system
/// cannot do it.
class BackgroundSwitch extends StatefulWidget {
  /// The switch over [access].
  const BackgroundSwitch(this.access, {super.key});

  /// What holds, and the way to change it.
  final BackgroundAccess access;

  @override
  State<BackgroundSwitch> createState() => _BackgroundSwitchState();
}

class _BackgroundSwitchState extends State<BackgroundSwitch> {
  /// The user just turned the notification down.
  bool _denied = false;

  Future<void> _choose({required bool on}) async {
    final taken = await widget.access.choose(on: on);
    if (mounted) setState(() => _denied = !taken);
  }

  @override
  Widget build(BuildContext context) => _listen(widget.access, (
    context,
    state,
  ) {
    if (state == BackgroundState.unsupported) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final off = state == BackgroundState.off;
    final trouble = switch (state) {
      BackgroundState.off when _denied => l10n.backgroundDenied,
      BackgroundState.blocked => l10n.backgroundBlocked,
      BackgroundState.restricted => l10n.backgroundRestricted,
      BackgroundState.refused => l10n.backgroundRefused,
      _ => null,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 8,
      children: [
        SettingCheck(
          label: l10n.backgroundKeep,
          hint: l10n.backgroundKeepTip,
          value: !off,
          onChanged: (on) => unawaited(_choose(on: on)),
        ),
        if (trouble != null)
          QnFieldNote(
            level: StatusLevel.warn,
            message: trouble,
            action: off || state == BackgroundState.blocked
                ? QnButton(
                    label: l10n.settingsNotificationsAllow,
                    variant: QnButtonVariant.link,
                    onPressed: () => unawaited(_choose(on: true)),
                  )
                : null,
          ),
      ],
    );
  });
}
