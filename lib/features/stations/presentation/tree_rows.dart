/// The rows of the station tree.
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/display/channels.dart';
import 'package:quakeneko_pocket/core/display/station_health.dart';
import 'package:quakeneko_pocket/core/engine/model/sources.dart';
import 'package:quakeneko_pocket/features/stations/domain/station_tree.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/l10n/gen/desktop_text.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// The health of a station in words: `OK: Ready`.
String healthText(AppLocalizations l10n, StationHealth health) =>
    l10n.waveStatusLine(
      status: healthWord(l10n, health.level),
      detail:
          desktopText(l10n, 'wave.status_${health.status.wire}') ??
          health.status.wire,
    );

/// The word of a health level.
String healthWord(AppLocalizations l10n, StatusLevel level) => switch (level) {
  StatusLevel.ok => l10n.liveHealthOk,
  StatusLevel.warn => l10n.liveHealthWarn,
  StatusLevel.danger => l10n.liveHealthDanger,
  StatusLevel.none => l10n.liveHealthNone,
};

/// A row that folds what is under it.
class _FoldRow extends StatelessWidget {
  const _FoldRow({
    required this.open,
    required this.onTap,
    required this.semanticLabel,
    required this.indent,
    required this.children,
    this.fill = false,
  });

  final bool open;
  final VoidCallback onTap;
  final String semanticLabel;
  final double indent;
  final List<Widget> children;

  /// Whether it stands out from the rows under it.
  final bool fill;

  @override
  Widget build(BuildContext context) {
    final colors = context.qnColors;
    return QnPressable(
      role: QnControlRole.row,
      expanded: open,
      onPressed: onTap,
      semanticLabel: semanticLabel,
      fill: true,
      minTouch: context.qnDensity.listRow,
      focusRadius: BorderRadius.zero,
      builder: (context, state) => Container(
        constraints: BoxConstraints(minHeight: context.qnDensity.listRow),
        padding: EdgeInsetsDirectional.only(start: indent, end: 8),
        decoration: BoxDecoration(
          color: state.lit || fill ? colors.raised : null,
          border: fill
              ? Border(bottom: BorderSide(color: colors.border))
              : null,
        ),
        child: Row(
          spacing: 4,
          children: [
            Icon(
              open ? Icons.expand_more : Icons.chevron_right,
              size: context.qnDensity.icon,
              color: colors.mutedForeground,
            ),
            ...children,
          ],
        ),
      ),
    );
  }
}

/// A source: its name, its link and how many stations it has.
class SourceTile extends StatelessWidget {
  /// The tile of [row].
  const SourceTile({required this.row, required this.onTap, super.key});

  /// The source.
  final SourceHeading row;

  /// Folds it.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.qnColors;
    final count = l10n.channelsStationCount(n: '${row.count}');
    return _FoldRow(
      open: row.open,
      onTap: onTap,
      semanticLabel: '${row.name}, $count',
      indent: 4,
      fill: true,
      children: [
        Container(
          width: 6,
          height: 6,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: switch (row.phase) {
              LinkPhase.connected => colors.live,
              LinkPhase.error => colors.danger,
              LinkPhase.connecting || LinkPhase.reconnecting => colors.accent,
              LinkPhase.starting || LinkPhase.disconnected => colors.dim,
            },
          ),
        ),
        Expanded(
          child: Text(
            row.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.qnText.uiStrong,
          ),
        ),
        Text(count, style: context.qnText.monoMicroMuted),
      ],
    );
  }
}

/// A network and how many stations it has.
class NetworkTile extends StatelessWidget {
  /// The tile of [row].
  const NetworkTile({required this.row, required this.onTap, super.key});

  /// The network.
  final NetworkHeading row;

  /// Folds it.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final count = AppLocalizations.of(context)
        .channelsStationCount(n: '${row.count}');
    return _FoldRow(
      open: row.open,
      onTap: onTap,
      semanticLabel: '${row.net}, $count',
      indent: row.nested ? 14 : 4,
      children: [
        Text(
          row.net,
          style: context.qnText.mono.copyWith(fontWeight: FontWeight.w500),
        ),
        Expanded(
          child: Text(
            count,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: context.qnText.smMuted,
          ),
        ),
      ],
    );
  }
}

/// A station: its code, name, health and distance, and whether it has a row.
class StationTile extends StatelessWidget {
  /// The tile of [row].
  const StationTile({
    required this.row,
    required this.inWaves,
    required this.onTap,
    super.key,
  });

  /// The station.
  final StationRow row;

  /// Whether one of its channels is a wave row.
  final bool inWaves;

  /// Unfolds its instruments.
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = context.qnText;
    final StationRow(:station, :health, :km) = row;
    return _FoldRow(
      open: row.open,
      onTap: onTap,
      semanticLabel: [
        station.sta,
        if (station.name.isNotEmpty) station.name,
        if (health != null) healthText(l10n, health),
        if (km != null) distanceText(km),
        if (inWaves) l10n.mapLegendStationShown,
      ].join(', '),
      indent: row.nested ? 24 : 14,
      children: [
        Text(station.sta, style: text.mono),
        Expanded(
          child: Text(
            station.name,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: text.ui.copyWith(color: context.qnColors.mutedForeground),
          ),
        ),
        if (health != null) StatusIcon(health.level),
        if (km != null) Text(distanceText(km), style: text.monoSmMuted),
        if (inWaves) QnDot(semanticLabel: l10n.mapLegendStationShown),
      ],
    );
  }
}

/// One instrument of an open station, with a chip per component.
class InstrumentTile extends StatelessWidget {
  /// The tile of [row].
  const InstrumentTile({
    required this.row,
    required this.shown,
    required this.onChip,
    required this.onChipMenu,
    super.key,
  });

  /// The instrument.
  final InstrumentRow row;

  /// The channels that are wave rows.
  final Set<String> shown;

  /// A chip was tapped.
  final ValueChanged<String> onChip;

  /// A chip was held or clicked with the second button, at a global position.
  final void Function(String nslc, Offset at) onChipMenu;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final density = context.qnDensity;
    return Padding(
      padding: EdgeInsetsDirectional.only(start: row.nested ? 46 : 36, end: 8),
      child: Row(
        spacing: 4,
        children: [
          ConstrainedBox(
            constraints: BoxConstraints(minWidth: density.fontSm * 3.4),
            child: Text(
              row.instrument.label,
              style: context.qnText.monoSmMuted,
            ),
          ),
          Expanded(
            child: Wrap(
              children: [
                for (final item in row.instrument.components)
                  GestureDetector(
                    onLongPressStart: (details) =>
                        onChipMenu(item.nslc, details.globalPosition),
                    onSecondaryTapUp: (details) =>
                        onChipMenu(item.nslc, details.globalPosition),
                    child: _ComponentChip(
                      code: item.code,
                      on: shown.contains(item.nslc),
                      semanticLabel: '${l10n.sourcesShowChannel} ${item.nslc}',
                      onTap: () => onChip(item.nslc),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ComponentChip extends StatelessWidget {
  const _ComponentChip({
    required this.code,
    required this.on,
    required this.semanticLabel,
    required this.onTap,
  });

  final String code;
  final bool on;
  final String semanticLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.qnColors;
    final density = context.qnDensity;
    final side = density.listRow - 6;
    return QnPressable(
      selected: on,
      semanticLabel: semanticLabel,
      onPressed: onTap,
      builder: (context, state) => AnimatedContainer(
        duration: QnMotion.of(context, QnMotion.quick),
        constraints: BoxConstraints(minWidth: side, minHeight: side),
        padding: const EdgeInsets.symmetric(horizontal: 4),
        decoration: BoxDecoration(
          color: on
              ? colors.accent
              : state.lit
              ? colors.raised
              : colors.accent.withValues(alpha: 0),
          borderRadius: QnRadius.allSmall,
          border: Border.all(color: on ? colors.accent : colors.border),
        ),
        child: Center(
          widthFactor: 1,
          heightFactor: 1,
          child: Text(
            code,
            style: context.qnText.monoSm.copyWith(
              height: 1.1,
              color: on ? colors.accentForeground : colors.mutedForeground,
            ),
          ),
        ),
      ),
    );
  }
}

/// A line of small words over a group of rows.
class TreeHeadingTile extends StatelessWidget {
  /// A heading that reads [text], with a [count] at its end.
  const TreeHeadingTile({
    required this.text,
    this.count,
    this.divided = false,
    super.key,
  });

  /// The words.
  final String text;

  /// How many rows follow.
  final int? count;

  /// Whether a line parts it from the rows above.
  final bool divided;

  @override
  Widget build(BuildContext context) => Container(
    constraints: BoxConstraints(minHeight: context.qnDensity.listRow),
    padding: const EdgeInsets.symmetric(horizontal: 8),
    decoration: divided
        ? BoxDecoration(
            border: Border(top: BorderSide(color: context.qnColors.border)),
          )
        : null,
    child: Row(
      spacing: 8,
      children: [
        Expanded(child: Text(text, style: context.qnText.microMuted)),
        if (count case final count?)
          Text('$count', style: context.qnText.monoMicroMuted),
      ],
    ),
  );
}

/// A station a server offers, with what can be subscribed.
class ServerStationTile extends StatelessWidget {
  /// The tile of [group].
  const ServerStationTile({
    required this.group,
    required this.onSubscribe,
    super.key,
  });

  /// The station and its streams.
  final ServerStreams group;

  /// Subscribes [ServerStreams.streams] or one of them, and draws `shown`.
  final void Function(List<String> nslcs, List<String> shown) onSubscribe;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.qnColors;
    final text = context.qnText;
    return Padding(
      padding: const EdgeInsetsDirectional.only(start: 8, end: 4, bottom: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  group.code,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: text.monoSm.copyWith(fontWeight: FontWeight.w500),
                ),
              ),
              QnButton(
                label: l10n.sourcesSubscribeStation,
                semanticLabel: '${l10n.sourcesSubscribeStation} ${group.code}',
                icon: Icons.add,
                variant: QnButtonVariant.link,
                onPressed: () => onSubscribe(group.streams, group.shown),
              ),
            ],
          ),
          Wrap(
            spacing: 4,
            children: [
              for (final nslc in group.streams)
                QnPressable(
                  semanticLabel: '${l10n.sourcesSubscribeStation} $nslc',
                  onPressed: () => onSubscribe([nslc], [nslc]),
                  builder: (context, state) => Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 6,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: state.lit
                          ? colors.accent.withValues(alpha: 0.15)
                          : null,
                      borderRadius: QnRadius.allSmall,
                      border: Border.all(
                        color: state.lit ? colors.accent : colors.border,
                      ),
                    ),
                    child: Text(
                      ServerStreams.labelOf(nslc),
                      style: text.monoMicroMuted.copyWith(height: 1.1),
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
