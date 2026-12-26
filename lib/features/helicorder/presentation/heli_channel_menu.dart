/// The helicorder's channel, chosen from the stations of the window.
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';
import 'package:quakeneko_pocket/features/helicorder/domain/helicorder.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Shows [channel], and a list of the others under it.
///
/// The list is grouped by station. A server can have hundreds of them, so only
/// what is in view is built, and it opens at the channel shown.
class HeliChannelMenu extends StatelessWidget {
  /// A choice over [stations], or over [rows] while there are none.
  const HeliChannelMenu({
    required this.channel,
    required this.stations,
    required this.rows,
    required this.onPick,
    super.key,
  });

  /// The channel shown.
  final String? channel;

  /// The stations of the window.
  final List<Station> stations;

  /// The channels of the wave rows.
  final List<String> rows;

  /// Called with the choice.
  final ValueChanged<String> onPick;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final channel = this.channel;
    return QnPopover(
      width: 264,
      padding: const EdgeInsets.all(4),
      semanticLabel: l10n.heliChannel,
      content: (context, _) =>
          _List(channel: channel, entries: _entries(), onPick: onPick),
      anchor: (context, controller) => QnButton(
        label: channel == null ? l10n.heliChannelNone : channelText(channel),
        tooltip: l10n.heliChannel,
        trailingIcon: Icons.arrow_drop_down,
        expanded: controller.isOpen,
        onPressed: controller.isOpen ? controller.close : controller.open,
      ),
    );
  }

  List<_Entry> _entries() => stations.isEmpty
      ? [for (final nslc in rows) (nslc: nslc, station: null)]
      : [
          for (final station in stations) ...[
            (nslc: null, station: station),
            for (final nslc in station.nslcKeys) (nslc: nslc, station: null),
          ],
        ];
}

/// A channel, or the station over its channels.
typedef _Entry = ({String? nslc, Station? station});

class _List extends StatefulWidget {
  const _List({
    required this.channel,
    required this.entries,
    required this.onPick,
  });

  final String? channel;
  final List<_Entry> entries;
  final ValueChanged<String> onPick;

  @override
  State<_List> createState() => _ListState();
}

class _ListState extends State<_List> {
  ScrollController? _scroll;

  @override
  void dispose() {
    _scroll?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final text = context.qnText;
    final height =
        MediaQuery.textScalerOf(context).scale(1).clamp(1.0, 2.0) *
        QnDensity.minTouch;
    final at = widget.entries.indexWhere(
      (entry) => entry.nslc != null && entry.nslc == widget.channel,
    );
    // Its station stays in sight above it.
    final scroll = _scroll ??= ScrollController(
      initialScrollOffset: at < 2 ? 0 : (at - 2) * height,
    );
    return SizedBox(
      height: (widget.entries.length * height).clamp(height, 320),
      child: ListView.builder(
        controller: scroll,
        padding: EdgeInsets.zero,
        itemExtent: height,
        itemCount: widget.entries.length,
        itemBuilder: (context, index) {
          final (:nslc, :station) = widget.entries[index];
          if (station != null) {
            final name = station.name == station.sta ? '' : station.name;
            return Container(
              alignment: AlignmentDirectional.bottomStart,
              padding: const EdgeInsets.fromLTRB(8, 0, 8, 4),
              child: Text.rich(
                TextSpan(
                  text: station.code,
                  style: text.monoSmMuted,
                  children: [
                    if (name.isNotEmpty)
                      TextSpan(text: '  $name', style: text.smMuted),
                  ],
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            );
          }
          if (nslc == null) return const SizedBox.shrink();
          return QnListRow.custom(
            divider: false,
            selected: nslc == widget.channel,
            onTap: () {
              MenuController.maybeOf(context)?.close();
              widget.onPick(nslc);
            },
            child: Text(
              channelText(nslc),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: text.monoSm,
            ),
          );
        },
      ),
    );
  }
}
