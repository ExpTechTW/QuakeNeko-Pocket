/// Channel list for the home side pane.
library;

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/features/wave/domain/nslc.dart';
import 'package:quakeneko_pocket/features/wave/presentation/wave_controller.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';

/// One row, short enough that eight fit under the status bar on a phone.
const double _rowExtent = 36;

/// The default rows, each with a visibility checkbox and its own delay.
///
/// Subscribes to the visible set and the latency map. A new frame does not
/// rebuild the list. Each row is one line and at most [_rowExtent] high.
class WaveChannelPanel extends StatelessWidget {
  /// Reads [WaveController] from the context.
  const WaveChannelPanel({super.key});

  @override
  Widget build(BuildContext context) {
    final channels = context.select<WaveController, List<Nslc>>(
      (controller) => controller.channels,
    );
    final visible = context.select<WaveController, Set<Nslc>>(
      (controller) => controller.visible,
    );
    final latencies = context.select<WaveController, Map<String, double?>?>(
      (controller) => controller.stats?.latencies,
    );
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final stationStyle = theme.textTheme.titleSmall?.copyWith(
      fontWeight: FontWeight.w700,
    );
    final metaStyle = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    return ListView.builder(
      padding: EdgeInsets.zero,
      itemExtent: _rowExtent,
      itemCount: channels.length,
      itemBuilder: (context, index) {
        final nslc = channels[index];
        final selected = visible.contains(nslc);
        final enabled = !selected || visible.length > 1;
        final delay = latencies?[nslc.code];
        final delayText = delay == null || !delay.isFinite
            ? l10n.waveLatencyUnknown
            : l10n.waveSeconds(delay.toStringAsFixed(1));
        return InkWell(
          onTap: enabled
              ? () => context.read<WaveController>().toggleChannel(nslc)
              : null,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              children: [
                IgnorePointer(
                  child: Checkbox(
                    value: selected,
                    onChanged: enabled ? (_) {} : null,
                    visualDensity: VisualDensity.compact,
                    materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                  ),
                ),
                const SizedBox(width: 4),
                Text(
                  nslc.sta,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: stationStyle,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    '${nslc.cha} · ${nslc.net}',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: metaStyle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(delayText, maxLines: 1),
              ],
            ),
          ),
        );
      },
    );
  }
}
