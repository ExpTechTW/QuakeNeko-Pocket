/// The history query's window: when it starts and how long it is.
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/display/monitor_format.dart';
import 'package:quakeneko_pocket/core/display/row_format.dart';
import 'package:quakeneko_pocket/features/review/domain/history_window.dart';
import 'package:quakeneko_pocket/features/review/presentation/history_query.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

String _agoText(AppLocalizations l10n, int seconds) => switch (seconds) {
  900 => l10n.historyAgo15m,
  1800 => l10n.historyAgo30m,
  3600 => l10n.historyAgo1h,
  10800 => l10n.historyAgo3h,
  43200 => l10n.historyAgo12h,
  _ => l10n.historyAgo24h,
};

/// The name of a listed span; another one, as a hand-off's scope has, as it is.
String _spanText(AppLocalizations l10n, double seconds) => switch (seconds) {
  300 => l10n.historySpan5m,
  600 => l10n.historySpan10m,
  1800 => l10n.historySpan30m,
  3600 => l10n.historySpan1h,
  7200 => l10n.historySpan2h,
  21600 => l10n.historySpan6h,
  _ => formatSpan(seconds, l10n),
};

String _nudgeText(int seconds) {
  final size = seconds.abs();
  final text = size >= 3600 ? '${size ~/ 3600}h' : '${size ~/ 60}m';
  return '${seconds < 0 ? '-' : '+'}$text';
}

/// `‹` `start · span` `›`: the arrows move the window by half its length, and
/// the middle opens the presets, the start as text, its nudges and the spans.
class HistoryTimeRange extends StatelessWidget {
  /// The window of [query], shown at [offsetSeconds] from UTC.
  const HistoryTimeRange({
    required this.query,
    required this.offsetSeconds,
    super.key,
  });

  /// The query.
  final HistoryQuery query;

  /// The display zone.
  final int offsetSeconds;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final now = query.now;
    final start = query.start < now - 10 ? query.start : now - 10;
    final end = start + query.span < now ? start + query.span : now;
    final colors = context.qnColors;
    final text = context.qnText;
    return Row(
      children: [
        QnButton.icon(
          icon: Icons.chevron_left,
          tooltip: l10n.historyTimeStepPrev,
          onPressed: () => query.step(forward: false),
        ),
        Expanded(
          child: QnPopover(
            width: 352,
            semanticLabel: l10n.historyStartTime,
            anchor: (context, controller) => QnPressable(
              fill: true,
              expanded: controller.isOpen,
              tooltip:
                  '${localStamp(start, offsetSeconds)} → '
                  '${localStamp(end, offsetSeconds)} '
                  '(${zoneLabel(offsetSeconds)})',
              onPressed: () =>
                  controller.isOpen ? controller.close() : controller.open(),
              builder: (context, state) => Container(
                height: context.qnDensity.control,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  color: state.lit ? colors.raised : colors.panel,
                  borderRadius: QnRadius.all,
                  border: Border.all(color: colors.input),
                ),
                // A narrow panel spends its width on the figures.
                child: LayoutBuilder(
                  builder: (context, room) => Row(
                    spacing: 6,
                    children: [
                      if (room.maxWidth >= 224)
                        Icon(
                          Icons.schedule,
                          size: context.qnDensity.fontSm,
                          color: colors.accent,
                        ),
                      Expanded(
                        child: Text.rich(
                          TextSpan(
                            text: originStamp(start, offsetSeconds),
                            style: text.monoSm,
                            children: [
                              TextSpan(
                                text: ' · ${_spanText(l10n, query.span)}',
                                style: text.smMuted,
                              ),
                            ],
                          ),
                          maxLines: 1,
                          softWrap: false,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (room.maxWidth >= 180)
                        Icon(
                          Icons.expand_more,
                          size: context.qnDensity.fontSm + 1,
                          color: colors.mutedForeground,
                        ),
                    ],
                  ),
                ),
              ),
            ),
            // Not rebuilt with the anchor: the overlay has its own turn.
            content: (context, _) => ListenableBuilder(
              listenable: query,
              builder: (context, _) =>
                  _Editor(query: query, offsetSeconds: offsetSeconds),
            ),
          ),
        ),
        QnButton.icon(
          icon: Icons.chevron_right,
          tooltip: l10n.historyTimeStepNext,
          reason: l10n.reviewDeskWindowAtNow,
          onPressed: query.canStepForward
              ? () => query.step(forward: true)
              : null,
        ),
      ],
    );
  }
}

class _Editor extends StatefulWidget {
  const _Editor({required this.query, required this.offsetSeconds});

  final HistoryQuery query;
  final int offsetSeconds;

  @override
  State<_Editor> createState() => _EditorState();
}

class _EditorState extends State<_Editor> {
  /// Follows the start until the user types. A start that moves meanwhile,
  /// with a fetch, does not overwrite the typing.
  late final TimeFieldController _field = TimeFieldController(
    now: () => widget.query.now,
    value: widget.query.start,
    offsetSeconds: widget.offsetSeconds.toDouble(),
    onCommit: (epoch, {required via, required now}) =>
        widget.query.setStart(epoch),
  );

  @override
  void didUpdateWidget(_Editor oldWidget) {
    super.didUpdateWidget(oldWidget);
    _field.follow(
      value: widget.query.start,
      offsetSeconds: widget.offsetSeconds.toDouble(),
    );
  }

  @override
  void dispose() {
    _field.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final text = context.qnText;
    final query = widget.query;
    final range = query.range;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 6,
      children: [
        Text(l10n.historyTimeQuick, style: text.sm),
        _Grid(
          columns: 3,
          children: [
            for (final ago in historyAgo)
              QnButton(
                label: _agoText(l10n, ago),
                fill: true,
                onPressed: () => query.setStart(tenSeconds(query.now - ago)),
              ),
          ],
        ),
        const SizedBox(height: 2),
        TimeField(controller: _field, label: l10n.historyStartTime),
        _Grid(
          columns: 6,
          children: [
            for (final by in historyNudges)
              QnButton(
                label: _nudgeText(by),
                variant: QnButtonVariant.ghost,
                fill: true,
                onPressed: () => query.setStart(query.start + by),
              ),
          ],
        ),
        const SizedBox(height: 2),
        Text(l10n.historyDuration, style: text.sm),
        _Grid(
          columns: 3,
          children: [
            for (final span in historySpans)
              QnButton(
                label: _spanText(l10n, span.toDouble()),
                fill: true,
                selected: query.span == span,
                variant: query.span == span
                    ? QnButtonVariant.secondary
                    : QnButtonVariant.outline,
                onPressed: () => query.setSpan(span.toDouble()),
              ),
          ],
        ),
        if (range != null)
          Text(
            '${originStamp(range.t0, widget.offsetSeconds)} → '
            '${originStamp(range.t1, widget.offsetSeconds)}',
            style: text.monoMicroMuted,
          ),
      ],
    );
  }
}

/// Equal cells, [columns] a row.
class _Grid extends StatelessWidget {
  const _Grid({required this.columns, required this.children});

  final int columns;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      for (var at = 0; at < children.length; at += columns)
        Row(
          spacing: 4,
          children: [
            for (final child in children.skip(at).take(columns))
              Expanded(child: child),
          ],
        ),
    ],
  );
}
