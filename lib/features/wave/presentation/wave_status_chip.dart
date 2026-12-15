/// Connection summary for the home status row.
library;

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/features/wave/domain/connection_state.dart';
import 'package:quakeneko_pocket/features/wave/presentation/wave_controller.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

/// Phase dot, phase name, and, when they exist, delay and clock status.
///
/// Subscribes to the phase and the stats fields it draws. A new frame does
/// not rebuild this chip.
class WaveStatusChip extends StatelessWidget {
  /// Reads [WaveController] from the context.
  const WaveStatusChip({super.key});

  @override
  Widget build(BuildContext context) {
    final phase = context.select<WaveController, ConnectionPhase>(
      (controller) => controller.connection.phase,
    );
    final median = context.select<WaveController, double?>(
      (controller) => controller.stats?.medianLatencyS,
    );
    final ntpSynced = context.select<WaveController, bool?>(
      (controller) => controller.stats?.ntpSynced,
    );
    final l10n = AppLocalizations.of(context);
    final scheme = Theme.of(context).colorScheme;
    final style = Theme.of(context).textTheme.labelLarge;
    final showLatency =
        phase == ConnectionPhase.connected && median != null && median.isFinite;
    final showClock = ntpSynced == false;
    return Row(
      children: [
        _PhaseDot(color: _phaseColor(scheme, phase)),
        const SizedBox(width: 6),
        Expanded(
          child: Text.rich(
            TextSpan(
              children: [
                TextSpan(text: _phaseLabel(l10n, phase)),
                if (showLatency)
                  TextSpan(
                    text:
                        '  ${l10n.waveLinkLatency(median.toStringAsFixed(1))}',
                  ),
                if (showClock) TextSpan(text: '  ${l10n.waveClockNotSet}'),
              ],
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: style,
          ),
        ),
      ],
    );
  }
}

class _PhaseDot extends StatelessWidget {
  const _PhaseDot({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 8,
      height: 8,
      child: DecoratedBox(
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),
    );
  }
}

String _phaseLabel(AppLocalizations l10n, ConnectionPhase phase) {
  return switch (phase) {
    ConnectionPhase.connecting => l10n.wavePhaseConnecting,
    ConnectionPhase.connected => l10n.wavePhaseConnected,
    ConnectionPhase.reconnecting => l10n.wavePhaseReconnecting,
    ConnectionPhase.error => l10n.wavePhaseError,
    ConnectionPhase.disconnected => l10n.wavePhaseDisconnected,
    ConnectionPhase.unknown => l10n.wavePhaseUnknown,
  };
}

/// Connected is green, a handshake in progress is amber, an error is red.
Color _phaseColor(ColorScheme scheme, ConnectionPhase phase) {
  return switch (phase) {
    ConnectionPhase.connected => const Color(0xFF2E7D32),
    ConnectionPhase.connecting ||
    ConnectionPhase.reconnecting => const Color(0xFFF9A825),
    ConnectionPhase.error => scheme.error,
    ConnectionPhase.disconnected || ConnectionPhase.unknown => scheme.outline,
  };
}
