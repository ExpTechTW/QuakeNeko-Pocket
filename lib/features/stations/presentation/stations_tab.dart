/// The stations of the window: which there are, how they are, and which of
/// their channels are drawn.
library;

import 'dart:async';

import 'package:flutter/gestures.dart' show kDoubleTapTimeout;
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/channels.dart';
import 'package:quakeneko_pocket/core/display/station_health.dart';
import 'package:quakeneko_pocket/core/engine/engine_commands.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';
import 'package:quakeneko_pocket/core/logging/log.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/stations/domain/station_tree.dart';
import 'package:quakeneko_pocket/features/stations/presentation/health_summary.dart';
import 'package:quakeneko_pocket/features/stations/presentation/server_stations_modal.dart';
import 'package:quakeneko_pocket/features/stations/presentation/tree_rows.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/stations/station_menu.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// The tree of source, network, station and instrument, with a search.
///
/// A chip draws its channel or takes it away. A tap opens a station, a double
/// tap adds its vertical and a long press opens its menu. The monitor wall
/// also marks each station's health and offers the streams of its servers;
/// the desk shows a loaded dataset and has no server, and lists its stations
/// by distance once the event has an epicentre.
class StationsTab extends StatefulWidget {
  /// The tab. [visible] is false while another tab covers it.
  const StationsTab({
    required this.onOpenAnalysis,
    required this.onOpenHelicorder,
    this.visible = true,
    this.presets,
    super.key,
  });

  /// Opens the analysis of a channel.
  final ValueChanged<String> onOpenAnalysis;

  /// Opens the helicorder of a channel.
  final ValueChanged<String> onOpenHelicorder;

  /// Whether the user sees it.
  final bool visible;

  /// The channel presets, at the end of the search field.
  final Widget? presets;

  @override
  State<StationsTab> createState() => _StationsTabState();
}

class _StationsTabState extends State<StationsTab> {
  static const Duration _searchDelay = Duration(milliseconds: 120);
  static const int _searchLimit = 60;

  late final WindowScope _scope = context.read<WindowScope>();
  late final bool _live = _scope.mode == WindowMode.live;
  late final _rows = _scope.workspace.slice((state) => state.rows);
  late final Listenable _sources = Listenable.merge([
    _scope.session.stations,
    if (_live) ...[
      _scope.session.liveChannels,
      _scope.session.qc,
      _scope.session.sources,
    ] else ...[
      _scope.session.event,
      _scope.desk,
    ],
  ]);

  final TextEditingController _query = TextEditingController();
  final ScrollController _scroll = ScrollController();
  final MenuController _menu = MenuController();
  final GlobalKey _list = GlobalKey();

  TreeFolds _folds = const TreeFolds();
  bool _seeded = false;
  StatusLevel? _level;
  List<String> _streams = const [];
  Timer? _search;
  int _searches = 0;
  int _stationCount = 0;
  String _searched = '';

  /// The station tapped last, while a second tap still makes a double tap.
  String? _tapped;
  Timer? _tapEnd;

  StationMenuTarget? _target;

  List<Station> get _stations => _scope.session.state.stations;

  @override
  void initState() {
    super.initState();
    _sources.addListener(_onChange);
    _rows.addListener(_onChange);
    _seed();
    _stationCount = _stations.length;
  }

  @override
  void dispose() {
    _sources.removeListener(_onChange);
    _rows.removeListener(_onChange);
    _search?.cancel();
    _tapEnd?.cancel();
    _query.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _onChange() {
    _seed();
    if (_stations.length != _stationCount) {
      _stationCount = _stations.length;
      // What was subscribed is no longer offered.
      _searchServers(again: true);
    }
    // Behind another tab nobody sees it; it is built again when it shows.
    if (widget.visible) setState(() {});
  }

  /// The stations that have wave rows when the list first arrives start open.
  void _seed() {
    if (_seeded || _stations.isEmpty) return;
    _seeded = true;
    _folds = TreeFolds(openStations: stationsWithRows(_stations, _shown));
  }

  Set<String> get _shown => {for (final row in _rows.value) row.nslc};

  void _searchServers({bool again = false}) {
    final query = _query.text.trim();
    if (!_live || (query == _searched && !again)) return;
    _searched = query;
    _search?.cancel();
    final search = ++_searches;
    if (query.length < 2) {
      _streams = const [];
      return;
    }
    _search = Timer(_searchDelay, () async {
      var found = const <String>[];
      try {
        found = await _scope.window.searchAvailableStreams(
          query,
          limit: _searchLimit,
        );
      } catch (error, stackTrace) {
        Log.handle(error, stackTrace, 'server streams were not searched');
      }
      if (mounted && search == _searches) setState(() => _streams = found);
    });
  }

  void _onQuery(String _) => setState(_searchServers);

  Future<void> _subscribe(List<String> nslcs, List<String> shown) async {
    setState(() {
      _streams = [
        for (final nslc in _streams)
          if (!nslcs.contains(nslc)) nslc,
      ];
    });
    try {
      await _scope.window.subscribeChannels(nslcs);
      _scope.workspace.addRows(shown);
    } catch (error, stackTrace) {
      Log.handle(error, stackTrace, 'channels were not subscribed');
    }
  }

  /// The first tap folds at once. The second of a double tap folds back, so a
  /// double tap adds the vertical and leaves the tree as it was, without
  /// every single tap having to wait for a second one.
  void _onStation(StationRow row) {
    final twice = _tapped == row.treeKey;
    _tapEnd?.cancel();
    _tapped = twice ? null : row.treeKey;
    if (twice) {
      _scope.workspace.addRows(verticalsOf(row.station));
    } else {
      _tapEnd = Timer(kDoubleTapTimeout, () => _tapped = null);
    }
    setState(
      () => _folds = _folds.toggleStation(row.treeKey, row.station.code),
    );
  }

  /// Opens the menu of [cut], [instrument] or [channel] at a global position.
  ///
  /// Under a source [cut] has only the channels that source streams; the menu
  /// is about the whole station.
  void _openMenu(
    Station cut,
    Offset at, {
    Instrument? instrument,
    String? channel,
  }) {
    final box = _list.currentContext?.findRenderObject();
    if (box is! RenderBox) return;
    final station = _stations.firstWhere(
      (item) => item.code == cut.code,
      orElse: () => cut,
    );
    _target = StationMenuTarget(
      station,
      instrument: instrument == null
          ? null
          : instrumentsOf(station).firstWhere(
              (item) =>
                  item.loc == instrument.loc && item.band == instrument.band,
              orElse: () => instrument,
            ),
      channel: channel,
    );
    unawaited(Feedback.forLongPress(context));
    _menu.open(position: box.globalToLocal(at));
  }

  HealthContext get _healthContext {
    final state = _scope.session.state;
    return HealthContext(
      liveChannels: state.liveChannels,
      stationQc: state.qc.stations,
      channelQc: state.qc.channels,
    );
  }

  /// The current event's epicentre on the desk, else the one of the catalogue
  /// earthquake that was handed to it.
  LatLon? get _epicentre {
    if (_live) return null;
    final origin = _scope.session.state.event?.origin;
    final reference = _scope.desk?.reference?.origin;
    return placeOf(origin?.lat, origin?.lon) ??
        placeOf(reference?.lat, reference?.lon);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final state = _scope.session.state;
    final health = _live
        ? healthByStation(state.stations, _healthContext)
        : null;
    final input = TreeInput(
      stations: state.stations,
      sources: _live ? state.sources : const [],
      query: _query.text,
      health: health,
      level: _level,
      epicentre: _epicentre,
      streams: _streams,
      folds: _folds,
    );
    final rows = stationTree(input);
    final shown = _shown;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.all(6),
          child: Row(
            spacing: 4,
            children: [
              Expanded(
                child: QnTextField(
                  controller: _query,
                  placeholder: l10n.sourcesSearchHint,
                  semanticLabel: l10n.sourcesSearchHint,
                  textInputAction: TextInputAction.search,
                  onChanged: _onQuery,
                  trailing: _query.text.isEmpty
                      ? null
                      : QnButton.icon(
                          icon: Icons.close,
                          tooltip: MaterialLocalizations.of(context)
                              .clearButtonTooltip,
                          onPressed: () {
                            _query.clear();
                            _onQuery('');
                          },
                        ),
                ),
              ),
              ?widget.presets,
            ],
          ),
        ),
        Expanded(
          child: QnMenu(
            controller: _menu,
            entries: (context, _) => switch (_target) {
              null => const [],
              final target => stationMenuEntries(
                context,
                target,
                onOpenAnalysis: widget.onOpenAnalysis,
                onOpenHelicorder: widget.onOpenHelicorder,
                note: _live
                    ? healthText(
                        l10n,
                        stationHealth(target.station, _healthContext),
                      )
                    : null,
              ),
            },
            anchor: (context, _) => QnKeepScroll(
              id: 'stations',
              child: CustomScrollView(
                key: _list,
                controller: _scroll,
                keyboardDismissBehavior:
                    ScrollViewKeyboardDismissBehavior.onDrag,
                slivers: [
                  if (health != null)
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6),
                        child: HealthSummary(
                          counts: healthCounts(health),
                          filter: _level,
                          onLevel: (level) => setState(
                            () => _level = toggleHealthFilter(_level, level),
                          ),
                        ),
                      ),
                    ),
                  if (_live)
                    if (availableStationCount(state.sources) case final count
                        when count > 0)
                      SliverToBoxAdapter(
                        child: _BrowseButton(
                          count: count,
                          onPressed: () => unawaited(
                            showServerStations(
                              context,
                              engine: _scope.window,
                              workspace: _scope.workspace,
                            ),
                          ),
                        ),
                      ),
                  if (rows.isEmpty)
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: QnEmptyState(
                        message: input.narrowing
                            ? l10n.sourcesNoMatch
                            : l10n.sourcesNoStations,
                      ),
                    )
                  else
                    SliverList.builder(
                      itemCount: rows.length,
                      itemBuilder: (context, index) => KeyedSubtree(
                        key: ValueKey(rows[index].key),
                        child: _tile(l10n, rows[index], shown),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _tile(AppLocalizations l10n, TreeRow row, Set<String> shown) =>
      switch (row) {
        DistanceHeading() => TreeHeadingTile(text: l10n.reviewShellByDistance),
        SourceHeading() => SourceTile(
          row: row,
          onTap: () => setState(() => _folds = _folds.toggleSource(row.id)),
        ),
        NetworkHeading() => NetworkTile(
          row: row,
          onTap: () => setState(() => _folds = _folds.toggleNet(row.netKey)),
        ),
        StationRow() => GestureDetector(
          onLongPressStart: (details) =>
              _openMenu(row.station, details.globalPosition),
          onSecondaryTapUp: (details) =>
              _openMenu(row.station, details.globalPosition),
          child: StationTile(
            row: row,
            inWaves: row.station.nslcKeys.any(shown.contains),
            onTap: () => _onStation(row),
          ),
        ),
        InstrumentRow() => GestureDetector(
          behavior: HitTestBehavior.opaque,
          onLongPressStart: (details) => _openMenu(
            row.station,
            details.globalPosition,
            instrument: row.instrument,
          ),
          onSecondaryTapUp: (details) => _openMenu(
            row.station,
            details.globalPosition,
            instrument: row.instrument,
          ),
          child: InstrumentTile(
            row: row,
            shown: shown,
            onChip: _scope.workspace.toggleRow,
            onChipMenu: (nslc, at) => _openMenu(
              row.station,
              at,
              instrument: row.instrument,
              channel: nslc,
            ),
          ),
        ),
        ServerHeading() => TreeHeadingTile(
          text: l10n.sourcesServerMatches,
          count: row.count,
          divided: row.divided,
        ),
        ServerStationRow() => ServerStationTile(
          group: row.group,
          onSubscribe: (nslcs, shown) => unawaited(_subscribe(nslcs, shown)),
        ),
      };
}

/// Opens the server station browser, and says how many stations it has.
class _BrowseButton extends StatelessWidget {
  const _BrowseButton({required this.count, required this.onPressed});

  final int count;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.qnColors;
    final stations = l10n.channelsStationCount(n: '$count');
    return Padding(
      padding: const EdgeInsets.fromLTRB(6, 2, 6, 6),
      child: QnPressable(
        semanticLabel: '${l10n.sourcesBrowseGlobal}, $stations',
        onPressed: onPressed,
        fill: true,
        builder: (context, state) => Container(
          constraints: BoxConstraints(minHeight: context.qnDensity.control),
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            color: state.lit ? colors.raised : null,
            borderRadius: QnRadius.all,
            border: Border.all(color: colors.border),
          ),
          child: Row(
            spacing: 6,
            children: [
              Icon(
                Icons.public,
                size: context.qnDensity.icon,
                color: colors.accent,
              ),
              Expanded(
                child: Text(
                  l10n.sourcesBrowseGlobal,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: context.qnText.sm,
                ),
              ),
              Text(stations, style: context.qnText.monoMicroMuted),
            ],
          ),
        ),
      ),
    );
  }
}
