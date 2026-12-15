/// Landscape shell: a thin status bar, a channel list, and a waveform pane.
///
/// When the window is taller than it is wide (Android 16 can ignore the
/// landscape lock on large screens), the two panes stack so nothing overflows.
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
  /// Creates the home shell.
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    return Scaffold(
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final status = _StatusBar(
              label: l10n,
              bridgeVersion: context.watch<EngineInfo>().bridgeVersion,
            );
            final channels = _Placeholder(
              label: l10n.channelListPlaceholder,
              color: scheme.surfaceContainerHigh,
            );
            final waveform = _Placeholder(
              label: l10n.waveformPlaceholder,
              color: scheme.surface,
            );
            if (constraints.maxWidth < constraints.maxHeight) {
              return Column(
                children: [
                  status,
                  Expanded(child: channels),
                  Expanded(flex: 2, child: waveform),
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
                      SizedBox(width: panelWidth, child: channels),
                      Expanded(child: waveform),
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
  const _StatusBar({required this.label, required this.bridgeVersion});

  final AppLocalizations label;
  final String bridgeVersion;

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
            label.engineBridgeVersion(bridgeVersion),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: style,
          ),
        ),
        const SizedBox(width: 12),
        Flexible(
          child: Text(
            label.connectionOffline,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            textAlign: TextAlign.end,
            style: style,
          ),
        ),
        IconButton(
          tooltip: label.settingsLabel,
          onPressed: () => context.pushNamed(AppRoutes.settings),
          icon: const Icon(Icons.settings_outlined),
        ),
      ],
    );
  }
}

class _Placeholder extends StatelessWidget {
  const _Placeholder({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: color,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            label,
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ),
    );
  }
}
