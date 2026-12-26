/// The located events of a desk that holds more than one.
library;

import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/display/event_list.dart';
import 'package:quakeneko_pocket/core/engine/model/commands.dart';
import 'package:quakeneko_pocket/core/window/window_scope.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';
import 'package:quakeneko_pocket/features/wave/domain/loaded_range.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// One button for each event: it makes the event the current one and moves the
/// waves to it. Nothing while there is no choice.
class MultiEventStrip extends StatefulWidget {
  /// The strip of the window around it.
  const MultiEventStrip({super.key});

  @override
  State<MultiEventStrip> createState() => _MultiEventStripState();
}

class _MultiEventStripState extends State<MultiEventStrip> {
  late final WindowScope _scope = context.read<WindowScope>();
  late final Listenable _changes = Listenable.merge([
    _scope.session.event,
    _scope.session.history,
    _scope.session.mseed,
    _scope.config.general,
  ]);

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: _changes,
    builder: (context, _) => _build(context),
  );

  Widget _build(BuildContext context) {
    final event = _scope.session.event.value;
    final rows = event == null
        ? const <EventListRow>[]
        : locatedEventRows(event);
    if (rows.length < 2) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context);
    final offset = _scope.config.general.value.timezone.offsetSeconds;
    final range = loadedRange(
      _scope.session.history.value,
      _scope.session.mseed.value,
    );
    final locked = event?.pending != null;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: context.qnColors.panel,
        border: Border(bottom: BorderSide(color: context.qnColors.border)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6),
        child: Row(
          spacing: 6,
          children: [
            QnChip(
              label: l10n.eventsMultiCount(n: rows.length),
              color: context.qnColors.accent,
            ),
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  spacing: 4,
                  children: [
                    for (final row in rows)
                      QnButton(
                        label: _name(row, offset),
                        selected: row.current,
                        tooltip: row.magnitudeTitle(l10n),
                        reason: locked ? l10n.eventsBusy : null,
                        onPressed: locked ? null : () => _open(row, range),
                      ),
                  ],
                ),
              ),
            ),
            if (range != null)
              QnButton.icon(
                icon: Icons.zoom_out_map,
                tooltip: '${l10n.eventsFitAll}\n${l10n.historyFitRangeTip}',
                onPressed: () => _scope.workspace.setWindow(
                  FixedWindow(range.t0, range.t1),
                  push: true,
                ),
              ),
          ],
        ),
      ),
    );
  }

  /// `#3 12:34:56.7 ML 4.6`.
  static String _name(EventListRow row, int offset) => [
    row.label,
    if (row.time case final time?)
      // The date is what the desk is about; the time tells its events apart.
      localStamp(time, offset).split(' ').last
    else
      dash,
    if (row.magnitude != dash) row.magnitude,
  ].join(' ');

  void _open(EventListRow row, ({double t0, double t1})? range) {
    if (!row.current) {
      _scope.events.command(EventCommand.selectEvent(row.id));
    }
    if (eventFocusWindow(row.time, range) case final focus?) {
      _scope.workspace.enterEventWindow(FixedWindow(focus.t0, focus.t1));
    }
  }
}
