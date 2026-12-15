/// Landscape shell: a thin status bar, a channel list, and a waveform pane.
///
/// The three panes are slots. Home does not import the waveform feature;
/// the router is what fills them. When the window is taller than it is wide
/// (Android 16 can ignore the landscape lock on large screens), the two
/// panes stack so nothing overflows.
library;

import 'dart:math' show min;

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/engine/engine_info.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/navigation/app_routes.dart';

/// Preferred width of the channel list on a landscape window.
const double _channelPanelWidth = 280;

/// Home: status, channels, waveform.
class HomePage extends StatelessWidget {
  /// [statusTrailing] sits at the end of the status row, before settings.
  /// [sidePanel] is the channel list. [mainPanel] is the waveform.
  const HomePage({
    super.key,
    required this.statusTrailing,
    required this.sidePanel,
    required this.mainPanel,
  });

  /// Connection summary, supplied by the router.
  final Widget statusTrailing;

  /// Channel list, supplied by the router.
  final Widget sidePanel;

  /// Waveform, supplied by the router.
  final Widget mainPanel;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final status = _StatusBar(
              label: l10n,
              engineVersion: context.watch<EngineInfo>().engineVersion,
              trailing: statusTrailing,
            );
            if (constraints.maxWidth < constraints.maxHeight) {
              return Column(
                children: [
                  status,
                  Expanded(child: sidePanel),
                  Expanded(flex: 2, child: mainPanel),
                ],
              );
            }
            final panelWidth = min(_channelPanelWidth, constraints.maxWidth);
            return Column(
              children: [
                status,
                Expanded(
                  child: Row(
                    children: [
                      SizedBox(width: panelWidth, child: sidePanel),
                      Expanded(child: mainPanel),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _StatusBar extends StatelessWidget {
  const _StatusBar({
    required this.label,
    required this.engineVersion,
    required this.trailing,
  });

  final AppLocalizations label;
  final String engineVersion;
  final Widget trailing;

  @override
  Widget build(BuildContext context) {
    final style = Theme.of(context).textTheme.labelLarge;
    return Row(
      children: [
        const SizedBox(width: 12),
        Flexible(
          child: Text(
            label.appName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: style,
          ),
        ),
        const SizedBox(width: 12),
        Flexible(
          child: Text(
            label.engineVersion(engineVersion),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: style,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(child: trailing),
        IconButton(
          tooltip: label.settingsLabel,
          onPressed: () => context.pushNamed(AppRoutes.settings),
          icon: const Icon(Icons.settings_outlined),
        ),
      ],
    );
  }
}
