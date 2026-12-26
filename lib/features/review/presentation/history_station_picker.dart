/// Which stations the history query asks for: a list, or a map.
library;

import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/sources.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/features/review/domain/history_targets.dart';
import 'package:quakeneko_pocket/features/review/presentation/history_query.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Draws the picker's map for a query. It fills the room it is given, asks the
/// archives with [HistoryQuery.probe] and selects with the query's own methods.
typedef HistoryMapBuilder = Widget Function(
  BuildContext context,
  HistoryQuery query,
);

/// `測站 · 8 站`: opens the picker, and says how many stations are chosen.
///
/// The picker opens by itself when a query has no station to ask for.
class HistoryStationsButton extends StatefulWidget {
  /// The button of [query]. Without a [map] the picker only has its list.
  const HistoryStationsButton({required this.query, this.map, super.key});

  /// The query.
  final HistoryQuery query;

  /// The picker's map.
  final HistoryMapBuilder? map;

  @override
  State<HistoryStationsButton> createState() => _HistoryStationsButtonState();
}

class _HistoryStationsButtonState extends State<HistoryStationsButton> {
  /// Whether the dialog is on the screen. The query says whether it should be:
  /// it asks for the picker while the tab may not be there.
  bool _shown = false;
  void Function()? _close;

  @override
  void initState() {
    super.initState();
    widget.query.addListener(_follow);
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Asked for while another page was in front: it opens once this one is.
    ModalRoute.isCurrentOf(context);
    WidgetsBinding.instance.addPostFrameCallback((_) => _follow());
  }

  @override
  void dispose() {
    widget.query.removeListener(_follow);
    // The panel was folded or left while the picker stood over it.
    final close = _close;
    if (close != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) => close());
    }
    super.dispose();
  }

  void _follow() {
    if (!mounted) return;
    if (!widget.query.pickerOpen) {
      _close?.call();
    } else if (!_shown && (ModalRoute.of(context)?.isCurrent ?? true)) {
      unawaited(_show());
    }
  }

  Future<void> _show() async {
    _shown = true;
    final query = widget.query;
    final map = widget.map;
    // The dialog is a route of its own, over the page and its providers.
    final scope = context.read<WindowScope>();
    await showQnModal<void>(
      context,
      builder: (context, close) {
        _close = close;
        return MultiProvider(
          providers: windowProviders(scope),
          child: HistoryStationPicker(query: query, map: map, onClose: close),
        );
      },
    );
    _close = null;
    _shown = false;
    if (mounted) query.pickerOpen = false;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final colors = context.qnColors;
    final n = widget.query.stationCount;
    return QnPressable(
      fill: true,
      onPressed: () => widget.query.pickerOpen = true,
      builder: (context, state) => Container(
        height: context.qnDensity.control,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: state.lit ? colors.raised : colors.panel,
          borderRadius: QnRadius.all,
          border: Border.all(
            color: n > 0 ? colors.input : colors.accent.withValues(alpha: 0.6),
          ),
        ),
        child: Row(
          spacing: 6,
          children: [
            if (widget.query.listProbing)
              QnSpinner(color: colors.mutedForeground)
            else
              Icon(
                Icons.sensors,
                size: context.qnDensity.fontSm + 1,
                color: colors.mutedForeground,
              ),
            Expanded(
              child: Text(
                n > 0
                    ? l10n.historyStationsBtn(n: '$n')
                    : l10n.historyStationsNone,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: context.qnText.monoSm.copyWith(
                  color: n > 0 ? null : colors.accent,
                ),
              ),
            ),
            Icon(
              Icons.expand_more,
              size: context.qnDensity.fontSm + 1,
              color: colors.mutedForeground,
            ),
          ],
        ),
      ),
    );
  }
}

/// The picker: the stations the archives have in the query's window.
class HistoryStationPicker extends StatefulWidget {
  /// The picker of [query]; [onClose] closes it.
  const HistoryStationPicker({
    required this.query,
    required this.onClose,
    this.map,
    super.key,
  });

  /// The query it chooses for.
  final HistoryQuery query;

  /// Closes it.
  final VoidCallback onClose;

  /// Its map; without one there is only the list.
  final HistoryMapBuilder? map;

  @override
  State<HistoryStationPicker> createState() => _HistoryStationPickerState();
}

class _HistoryStationPickerState extends State<HistoryStationPicker> {
  late final TextEditingController _search = TextEditingController(
    text: widget.query.search,
  );

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: widget.query,
    builder: (context, _) => _frame(context),
  );

  Widget _frame(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final query = widget.query;
    final map = widget.map;
    final asMap = map != null && query.pickerMode == PickerMode.map;
    // On a phone in landscape the keyboard leaves room for a few lines. What
    // is searched for is worth more than the summary, until the keyboard goes.
    final typing = MediaQuery.viewInsetsOf(context).bottom > 0;
    return QnModalFrame(
      title: l10n.historyStationsNone,
      size: QnModalSize.lg,
      scrollable: false,
      padding: const EdgeInsets.all(8),
      onClose: widget.onClose,
      actions: [
        if (!typing) ...[
          Text(
            l10n.historyStationsSelectedSummary(
              stations: '${query.stationCount}',
              sources: '${query.targets.length}',
            ),
            style: context.qnText.microMuted,
          ),
          QnButton(
            label: l10n.actionClose,
            variant: QnButtonVariant.primary,
            onPressed: widget.onClose,
          ),
        ],
      ],
      child: Column(
        children: [
          _toolbar(context, asMap: asMap),
          const SizedBox(height: 4),
          Expanded(
            child: asMap
                ? map(context, query)
                : _StationList(query: query, search: query.search),
          ),
        ],
      ),
    );
  }

  Widget _toolbar(BuildContext context, {required bool asMap}) {
    final l10n = AppLocalizations.of(context);
    final query = widget.query;
    final narrow = MediaQuery.sizeOf(context).width < 600;
    final modes = QnSegmented<PickerMode>(
      semanticLabel: l10n.historyPickerMode,
      value: query.pickerMode,
      onSelected: (mode) => query.pickerMode = mode,
      segments: [
        QnSegment(
          value: PickerMode.map,
          label: l10n.historyPickerMap,
          icon: Icons.map_outlined,
          iconOnly: narrow,
        ),
        QnSegment(
          value: PickerMode.list,
          label: l10n.historyPickerList,
          icon: Icons.list,
          iconOnly: narrow,
        ),
      ],
    );
    final search = QnTextField(
      controller: _search,
      placeholder: l10n.historyStationsSearch,
      textInputAction: TextInputAction.search,
      onChanged: (text) => query.search = text,
    );
    final actions = [
      QnButton.icon(
        icon: Icons.refresh,
        tooltip: l10n.historyStationsRefresh,
        busy: query.listProbing,
        reason: l10n.historyMapScanning,
        onPressed: query.listProbing ? null : query.refresh,
      ),
      if (!asMap)
        QnButton.icon(
          icon: Icons.select_all,
          tooltip: l10n.historyStationsSelectAll,
          onPressed: query.selectAvailable,
        ),
      QnButton.icon(
        icon: Icons.deselect,
        tooltip: l10n.historyStationsClear,
        onPressed: query.clearStations,
      ),
    ];
    return Row(
      spacing: 4,
      children: [
        if (widget.map != null) modes,
        Expanded(child: search),
        ...actions,
      ],
    );
  }
}

/// The stations by source, drawn as they scroll in: an archive answers with
/// hundreds.
class _StationList extends StatelessWidget {
  const _StationList({required this.query, required this.search});

  final HistoryQuery query;
  final String search;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (query.listProbing && query.catalogs.isEmpty) {
      return QnEmptyState(message: l10n.historyMapScanning, busy: true);
    }
    if (query.listFailed) {
      return QnEmptyState(
        level: StatusLevel.danger,
        message: l10n.reviewDeskProbeFailed,
        actionLabel: l10n.catalogRetry,
        onAction: query.refresh,
      );
    }
    final keys = query.keys;
    final needle = search.trim().toLowerCase();
    return LayoutBuilder(
      builder: (context, constraints) => CustomScrollView(
        slivers: [
          for (final source in query.sources)
            ..._group(
              context,
              source,
              keys: keys,
              needle: needle,
              columns: constraints.maxWidth >= 520 ? 2 : 1,
            ),
        ],
      ),
    );
  }

  List<Widget> _group(
    BuildContext context,
    HistorySourceOption source, {
    required Set<String> keys,
    required String needle,
    required int columns,
  }) {
    final l10n = AppLocalizations.of(context);
    final text = context.qnText;
    final all = query.catalogs[source.id]?.stations ?? const <Station>[];
    final shown = [
      for (final station in all)
        if (stationMatches(needle, source.name, station)) station,
    ];
    final chosen = all
        .where(
          (station) =>
              keys.contains(historyStationKey(source.id, station.code)),
        )
        .length;
    return [
      SliverToBoxAdapter(
        child: Container(
          constraints: BoxConstraints(minHeight: context.qnDensity.listRow),
          decoration: BoxDecoration(
            border: Border(bottom: BorderSide(color: context.qnColors.border)),
          ),
          child: Row(
            spacing: 6,
            children: [
              Expanded(
                child: Row(
                  spacing: 6,
                  children: [
                    Flexible(
                      child: Text(
                        source.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: text.sm.copyWith(fontWeight: FontWeight.w500),
                      ),
                    ),
                    Text('$chosen/${all.length}', style: text.monoMicroMuted),
                  ],
                ),
              ),
              if (all.isNotEmpty)
                QnButton(
                  label: chosen == all.length
                      ? l10n.historyStationsClear
                      : l10n.historyStationsSelectAll,
                  variant: QnButtonVariant.link,
                  onPressed: () => query.toggleSource(source.id),
                ),
            ],
          ),
        ),
      ),
      if (shown.isEmpty)
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8),
            child: Text(l10n.historyStationsEmpty, style: text.smMuted),
          ),
        )
      else
        SliverPadding(
          padding: const EdgeInsets.only(top: 4, bottom: 10),
          sliver: SliverGrid.builder(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: columns,
              crossAxisSpacing: 4,
              mainAxisExtent: QnDensity.minTouch,
            ),
            itemCount: shown.length,
            itemBuilder: (context, index) {
              final key = historyStationKey(source.id, shown[index].code);
              return _StationCell(
                key: ValueKey(key),
                station: shown[index],
                chosen: keys.contains(key),
                onTap: () => query.toggleStation(key),
              );
            },
          ),
        ),
    ];
  }
}

class _StationCell extends StatelessWidget {
  const _StationCell({
    required this.station,
    required this.chosen,
    required this.onTap,
    super.key,
  });

  final Station station;
  final bool chosen;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = context.qnColors;
    final text = context.qnText;
    return QnPressable(
      role: QnControlRole.row,
      selected: chosen,
      fill: true,
      onPressed: onTap,
      builder: (context, state) => Container(
        height: context.qnDensity.listRow + 4,
        padding: const EdgeInsets.symmetric(horizontal: 6),
        decoration: BoxDecoration(
          color: chosen
              ? colors.accent.withValues(alpha: 0.1)
              : colors.raised.withValues(alpha: state.lit ? 0.6 : 0.3),
          borderRadius: QnRadius.allSmall,
          border: Border.all(
            color: chosen
                ? colors.accent.withValues(alpha: 0.5)
                : colors.border.withValues(alpha: 0.5),
          ),
        ),
        child: Row(
          spacing: 6,
          children: [
            Icon(
              chosen ? Icons.check_box : Icons.check_box_outline_blank,
              size: context.qnDensity.font,
              color: chosen ? colors.accent : colors.mutedForeground,
            ),
            Expanded(
              child: Text.rich(
                TextSpan(
                  text: station.code,
                  style: text.monoSm,
                  children: [
                    if (station.name.isNotEmpty)
                      TextSpan(
                        text: '  ${station.name}',
                        style: text.microMuted,
                      ),
                  ],
                ),
                maxLines: 1,
                softWrap: false,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Text('${station.channels.length}', style: text.monoMicroMuted),
          ],
        ),
      ),
    );
  }
}
