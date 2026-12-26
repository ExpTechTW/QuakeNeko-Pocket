/// Every station the servers offer, to subscribe to or to drop.
library;

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/engine/engine_commands.dart';
import 'package:quakeneko_pocket/core/engine/engine_hub.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';
import 'package:quakeneko_pocket/core/engine/model/wire.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_controller.dart';
import 'package:quakeneko_pocket/features/stations/domain/server_browser.dart';
import 'package:quakeneko_pocket/features/stations/presentation/server_stations_map.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/map/map_view.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Opens the browser of [engine]'s servers, whose stations are drawn in
/// [workspace].
Future<void> showServerStations(
  BuildContext context, {
  required EngineWindow engine,
  required WorkspaceController workspace,
}) => showQnModal<void>(
  context,
  builder: (_, close) =>
      ServerStationsModal(engine: engine, workspace: workspace, onClose: close),
);

/// The browser: a list by network or a map, with a search. Nothing is sent
/// before the user applies the choice.
class ServerStationsModal extends StatefulWidget {
  /// The browser.
  const ServerStationsModal({
    required this.engine,
    required this.workspace,
    required this.onClose,
    super.key,
  });

  /// The live window.
  final EngineWindow engine;

  /// Its page.
  final WorkspaceController workspace;

  /// Closes the browser.
  final VoidCallback onClose;

  @override
  State<ServerStationsModal> createState() => _ServerStationsModalState();
}

enum _View { list, map }

class _ServerStationsModalState extends State<ServerStationsModal> {
  final TextEditingController _query = TextEditingController();
  final QnMapController _camera = QnMapController(serverMapStart);

  /// Null while the servers have not answered.
  List<AvailableServerStation>? _stations;
  String? _error;
  bool _applying = false;

  Set<String> _before = const {};
  Set<String> _chosen = const {};
  _View _view = _View.list;
  ServerFilter _filter = ServerFilter.all;
  Set<String> _openNets = const {};

  /// The last list, kept as the same object for as long as it says the same.
  List<AvailableServerStation>? _listed;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  @override
  void dispose() {
    _query.dispose();
    _camera.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    List<AvailableServerStation> stations;
    try {
      stations = objectsOf(
        await widget.engine.listAvailableStations(),
        AvailableServerStation.fromJson,
      );
    } catch (error, stackTrace) {
      Log.handle(error, stackTrace, 'server stations were not listed');
      if (mounted) setState(() => _error = _textOf(error));
      return;
    }
    if (!mounted) return;
    setState(() {
      _stations = stations;
      _before = {
        for (final station in stations)
          if (station.subscribed) station.code,
      };
      _chosen = _before;
    });
  }

  void _choose(Set<String> chosen) => setState(() {
    _chosen = chosen;
    if (_filter != ServerFilter.all) _listed = null;
  });

  void _toggle(String code) => _choose(
    _chosen.contains(code) ? _chosen.difference({code}) : {..._chosen, code},
  );

  void _toggleNet(String net) => setState(
    () => _openNets = _openNets.contains(net)
        ? _openNets.difference({net})
        : {..._openNets, net},
  );

  Future<void> _apply(SubscriptionChange change) async {
    if (_applying) return;
    setState(() {
      _applying = true;
      _error = null;
    });
    try {
      // The engine keeps both: what is dropped stays off after a restart, and
      // what is subscribed stays pinned.
      if (change.unsubscribe.isNotEmpty) {
        await widget.engine.unsubscribeChannels(change.unsubscribe);
        widget.workspace.removeRows(change.unsubscribe);
      }
      if (change.subscribe.isNotEmpty) {
        await widget.engine.subscribeChannels(change.subscribe);
        widget.workspace.addRows(change.draw);
      }
      if (mounted) widget.onClose();
    } catch (error, stackTrace) {
      Log.handle(error, stackTrace, 'subscriptions were not applied');
      if (mounted) {
        setState(() {
          _applying = false;
          _error = _textOf(error);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final stations = _stations;
    return QnModalFrame(
      title: l10n.sourcesBrowserTitle,
      size: QnModalSize.lg,
      scrollable: false,
      padding: const EdgeInsets.all(8),
      onClose: widget.onClose,
      child: stations == null || stations.isEmpty
          ? SizedBox(
              height: 160,
              child: QnEmptyState(
                busy: stations == null && _error == null,
                level: _error == null ? null : StatusLevel.danger,
                message:
                    _error ??
                    (stations == null
                        ? l10n.sourcesBrowserLoading
                        : l10n.sourcesBrowserEmpty),
              ),
            )
          : LayoutBuilder(
              builder: (context, constraints) =>
                  _browser(context, l10n, stations, constraints.biggest),
            ),
    );
  }

  Widget _browser(
    BuildContext context,
    AppLocalizations l10n,
    List<AvailableServerStation> stations,
    Size size,
  ) {
    final wide = size.width >= 560;
    final listed = _listed ??= listServerStations(
      stations,
      chosen: _chosen,
      filter: _filter,
      query: _query.text,
    );
    final search = QnTextField(
      controller: _query,
      placeholder: l10n.sourcesBrowserSearchHint,
      semanticLabel: l10n.sourcesBrowserSearchHint,
      textInputAction: TextInputAction.search,
      leading: Icon(
        Icons.search,
        size: context.qnDensity.icon,
        color: context.qnColors.mutedForeground,
      ),
      onChanged: (_) => setState(() => _listed = null),
    );
    final filter = QnSegmented<ServerFilter>(
      value: _filter,
      onSelected: (filter) => setState(() {
        _filter = filter;
        _listed = null;
      }),
      segments: [
        QnSegment(value: ServerFilter.all, label: l10n.sourcesBrowserFilterAll),
        QnSegment(
          value: ServerFilter.subscribed,
          label: '${l10n.sourcesBrowserSubscribed} (${_chosen.length})',
        ),
        QnSegment(
          value: ServerFilter.unsubscribed,
          label: l10n.sourcesBrowserFilterUnsubscribed,
        ),
      ],
    );
    final view = QnSegmented<_View>(
      value: _view,
      semanticLabel: l10n.historyPickerMode,
      onSelected: (view) => setState(() => _view = view),
      segments: [
        QnSegment(
          value: _View.list,
          label: l10n.historyPickerList,
          icon: Icons.list,
          iconOnly: true,
        ),
        QnSegment(
          value: _View.map,
          label: l10n.historyPickerMap,
          icon: Icons.map_outlined,
          iconOnly: true,
        ),
      ],
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 4,
      children: [
        if (wide)
          Row(
            spacing: 8,
            children: [
              Expanded(child: search),
              filter,
              view,
            ],
          )
        else ...[
          Row(
            spacing: 8,
            children: [
              Expanded(child: search),
              view,
            ],
          ),
          filter,
        ],
        if (_error case final error?) QnFieldNote(message: error),
        Expanded(
          child: _view == _View.map
              ? ServerStationsMap(
                  controller: _camera,
                  stations: listed,
                  chosen: _chosen,
                  onToggle: _toggle,
                  onAdd: (codes) => _choose({..._chosen, ...codes}),
                )
              : _list(context, l10n, listed, columns: wide ? 2 : 1),
        ),
        // A phone's keyboard leaves no room for both the list and this.
        if (size.height >= (wide ? 170 : 230))
          _footer(context, l10n, stations, wide: wide),
      ],
    );
  }

  Widget _list(
    BuildContext context,
    AppLocalizations l10n,
    List<AvailableServerStation> listed, {
    required int columns,
  }) {
    if (listed.isEmpty) return QnEmptyState(message: l10n.sourcesNoMatch);
    final rows = browserRows(
      listed,
      chosen: _chosen,
      openNets: _openNets,
      openAll:
          _query.text.trim().isNotEmpty || _filter == ServerFilter.subscribed,
      columns: columns,
    );
    return ListView.builder(
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      itemCount: rows.length,
      itemBuilder: (context, index) => switch (rows[index]) {
        final BrowserNetwork row => _NetworkTile(
          row: row,
          onTap: () => _toggleNet(row.net),
        ),
        BrowserStations(:final stations) => Row(
          spacing: 1,
          children: [
            for (var i = 0; i < columns; i++)
              Expanded(
                child: i < stations.length
                    ? _StationTile(
                        station: stations[i],
                        chosen: _chosen.contains(stations[i].code),
                        onTap: () => _toggle(stations[i].code),
                      )
                    : const SizedBox.shrink(),
              ),
          ],
        ),
      },
    );
  }

  Widget _footer(
    BuildContext context,
    AppLocalizations l10n,
    List<AvailableServerStation> stations, {
    required bool wide,
  }) {
    final change = SubscriptionChange(
      stations,
      before: _before,
      after: _chosen,
    );
    final text = context.qnText;
    final counts = Wrap(
      spacing: 6,
      runSpacing: 2,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        Text(
          l10n.sourcesBrowserSelectedCount(n: '${_chosen.length}'),
          style: text.smMuted,
        ),
        if (change.added > 0)
          QnChip(
            label: '+${change.added}',
            mono: true,
            color: context.qnColors.ok,
          ),
        if (change.removed > 0)
          QnChip(
            label: '-${change.removed}',
            mono: true,
            color: context.qnColors.danger,
          ),
        Text(
          l10n.sourcesBrowserSummary(
            stations: '${stations.length}',
            nets: '${networkCount(stations)}',
          ),
          style: text.monoMicroMuted,
        ),
      ],
    );
    final apply = QnButton(
      label: l10n.sourcesBrowserApply,
      variant: QnButtonVariant.primary,
      busy: _applying,
      onPressed: change.isEmpty || _applying
          ? null
          : () => unawaited(_apply(change)),
    );
    return wide
        ? Row(
            spacing: 6,
            children: [
              Expanded(child: counts),
              apply,
            ],
          )
        : Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              counts,
              Align(alignment: AlignmentDirectional.centerEnd, child: apply),
            ],
          );
  }
}

/// The engine's own words, as the desktop shows them.
String _textOf(Object error) =>
    error is EngineCommandException ? error.message : '$error';

class _NetworkTile extends StatelessWidget {
  const _NetworkTile({required this.row, required this.onTap});

  final BrowserNetwork row;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.qnColors;
    final text = context.qnText;
    final count = AppLocalizations.of(context)
        .channelsStationCount(n: '${row.count}');
    return QnPressable(
      role: QnControlRole.row,
      expanded: row.open,
      semanticLabel: '${row.net}, $count',
      onPressed: onTap,
      fill: true,
      focusRadius: BorderRadius.zero,
      builder: (context, state) => Container(
        constraints: BoxConstraints(minHeight: context.qnDensity.listRow),
        padding: const EdgeInsets.symmetric(horizontal: 6),
        decoration: BoxDecoration(
          color: state.lit ? colors.raised : null,
          border: Border(bottom: BorderSide(color: colors.border)),
        ),
        child: Row(
          spacing: 6,
          children: [
            Icon(
              row.open ? Icons.expand_more : Icons.chevron_right,
              size: context.qnDensity.icon,
              color: colors.mutedForeground,
            ),
            Text(
              row.net,
              style: text.mono.copyWith(fontWeight: FontWeight.w600),
            ),
            Expanded(child: Text(count, maxLines: 1, style: text.smMuted)),
            if (row.chosen > 0)
              Text(
                '${row.chosen}',
                style: text.monoMicro.copyWith(color: colors.accent),
              ),
          ],
        ),
      ),
    );
  }
}

class _StationTile extends StatelessWidget {
  const _StationTile({
    required this.station,
    required this.chosen,
    required this.onTap,
  });

  final AvailableServerStation station;
  final bool chosen;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.qnColors;
    final text = context.qnText;
    final located = station.lat != null && station.lon != null;
    return QnPressable(
      selected: chosen,
      semanticLabel: '${station.code} ${station.name}',
      onPressed: onTap,
      fill: true,
      focusRadius: BorderRadius.zero,
      builder: (context, state) => Container(
        constraints: BoxConstraints(minHeight: context.qnDensity.listRow),
        padding: const EdgeInsets.symmetric(horizontal: 6),
        color: chosen
            ? colors.accent.withValues(alpha: 0.1)
            : state.lit
            ? colors.raised
            : null,
        child: Row(
          spacing: 6,
          children: [
            Icon(
              chosen ? Icons.check_box : Icons.check_box_outline_blank,
              size: context.qnDensity.icon,
              color: chosen ? colors.accent : colors.mutedForeground,
            ),
            // Whether the map has a dot for it.
            Container(
              width: 2,
              height: 12,
              color: located ? colors.ok : colors.warn,
            ),
            Text(station.code, style: text.monoSm),
            Expanded(
              child: Text(
                station.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: text.smMuted,
              ),
            ),
            Text('${station.channels.length}', style: text.monoMicroMuted),
          ],
        ),
      ),
    );
  }
}
