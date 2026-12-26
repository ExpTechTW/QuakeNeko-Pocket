/// Pieces the event lists and the summary card share.
library;

import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/core/display/monitor_format.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/message.dart';
import 'package:quakeneko_pocket/core/engine/model/monitor.dart';
import 'package:quakeneko_pocket/core/engine/session/config_mirror.dart';
import 'package:quakeneko_pocket/core/engine/session/engine_session.dart';
import 'package:quakeneko_pocket/features/events/domain/event_summary.dart';
import 'package:quakeneko_pocket/l10n/gen/app_localizations.dart';
import 'package:quakeneko_pocket/l10n/gen/desktop_text.dart';
import 'package:quakeneko_pocket/shared/event/magnitude_warning.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Hands an event to the review desk.
typedef OnReviewEvent = void Function(EventView event);

/// How far the display zone is from UTC, seconds. The caller listens to
/// [ConfigMirror.general].
int zoneOffsetOf(BuildContext context) =>
    context.read<ConfigMirror>().general.value.timezone.offsetSeconds;

/// Hands the event the workspace has open to the review desk, read when it
/// runs.
void reviewOpenEvent(BuildContext context, OnReviewEvent onReview) {
  if (context.read<EngineSession>().event.value case final event?) {
    onReview(event);
  }
}

/// The name of a group.
String groupLabel(AppLocalizations l10n, EventGroup group) => switch (group) {
  EventGroup.auto => l10n.eventsAuto,
  EventGroup.catalog => l10n.eventsCatalog,
  EventGroup.saved => l10n.liveEventsGroupSaved,
};

/// Why a group failed, in words.
String groupErrorText(AppLocalizations l10n, GroupError error) {
  if (error.message case MessageView(:final key, :final args)) {
    return desktopText(l10n, key, args) ?? key;
  }
  return error.text ?? l10n.monitorStateError;
}

/// A magnitude on a list row: figures in a box.
class MagnitudeTag extends StatelessWidget {
  /// The magnitude written as [text].
  const MagnitudeTag(this.text, {this.lowerBound = false, super.key});

  /// `ML 3.4`, or a dash.
  final String text;

  /// Whether the true value may be larger, which is said aloud too.
  final bool lowerBound;

  @override
  Widget build(BuildContext context) => Container(
    constraints: BoxConstraints(minWidth: context.qnDensity.fontSm * 3.2),
    padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
    decoration: BoxDecoration(
      color: context.qnColors.raised,
      borderRadius: QnRadius.allSmall,
      border: Border.all(color: context.qnColors.border),
    ),
    child: Center(
      widthFactor: 1,
      heightFactor: 1,
      child: Text(
        text,
        maxLines: 1,
        softWrap: false,
        semanticsLabel: lowerBound
            ? '$text. ${AppLocalizations.of(context).eventMagLowerBound}'
            : null,
        style: context.qnText.monoSm.copyWith(fontWeight: FontWeight.w600),
      ),
    ),
  );
}

/// Where an automatic event stands: still changing, settled, or withdrawn.
class AutoStatusTag extends StatelessWidget {
  /// The status of [item].
  const AutoStatusTag(this.item, {super.key});

  /// The event.
  final AutoEventItem item;

  @override
  Widget build(BuildContext context) => QnChip(
    label: autoStatusText(AppLocalizations.of(context), item),
    // The words tell the three apart; the tint only marks the live one.
    color: item.status == AutoEventStatus.open ? context.qnColors.accent : null,
  );
}

/// The colour of the monitor's light.
Color monitorColor(QnColors colors, MonitorState? state) =>
    switch (monitorTone(state)) {
      MonitorTone.ok => colors.ok,
      MonitorTone.off => colors.dim,
      MonitorTone.warn => colors.warn,
      MonitorTone.danger => colors.danger,
    };

/// A light beside a state in words. It says nothing aloud: the words do.
class StatusLight extends StatelessWidget {
  /// A light of [color].
  const StatusLight(this.color, {this.pulse = false, super.key});

  /// Its colour.
  final Color color;

  /// Whether it is on its way to another state.
  final bool pulse;

  @override
  Widget build(BuildContext context) {
    final light = Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(shape: BoxShape.circle, color: color),
    );
    return ExcludeSemantics(
      child: pulse && !MediaQuery.disableAnimationsOf(context)
          ? _Pulse(child: light)
          : light,
    );
  }
}

class _Pulse extends StatefulWidget {
  const _Pulse({required this.child});

  final Widget child;

  @override
  State<_Pulse> createState() => _PulseState();
}

class _PulseState extends State<_Pulse> with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 1),
    lowerBound: 0.4,
  )..repeat(reverse: true);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) =>
      FadeTransition(opacity: _controller, child: widget.child);
}

/// A row that opens an event.
///
/// Enter on the row of the event that is already open hands it to the review
/// desk; on any other row it does what a tap does.
class EventRow extends StatelessWidget {
  /// A row holding [child].
  const EventRow({
    required this.child,
    required this.selected,
    required this.onOpen,
    this.onReview,
    this.onLongPress,
    this.reason,
    super.key,
  });

  /// The content.
  final Widget child;

  /// Whether its event is the open one.
  final bool selected;

  /// Opens the event; null disables the row.
  final VoidCallback? onOpen;

  /// Reviews it.
  final VoidCallback? onReview;

  /// The row's menu.
  final VoidCallback? onLongPress;

  /// Why the row is disabled.
  final String? reason;

  @override
  Widget build(BuildContext context) {
    final row = QnListRow.custom(
      selected: selected,
      onTap: onOpen,
      onLongPress: onLongPress,
      reason: reason,
      child: child,
    );
    final onReview = this.onReview;
    if (!selected || onReview == null) return row;
    return CallbackShortcuts(
      bindings: {
        const SingleActivator(LogicalKeyboardKey.enter, includeRepeats: false):
            onReview,
      },
      child: row,
    );
  }
}

/// The first line of an event row: magnitude, time, and what stands after.
class EventRowLine extends StatelessWidget {
  /// The line of a [magnitude] at [time].
  const EventRowLine({
    required this.magnitude,
    required this.time,
    this.lowerBound = false,
    this.warnings = const [],
    this.leading,
    this.trailing = const [],
    super.key,
  });

  /// See [MagnitudeTag.text].
  final String magnitude;

  /// See [MagnitudeTag.lowerBound].
  final bool lowerBound;

  /// Why the magnitude may be inaccurate.
  final List<MessageView> warnings;

  /// The time, in the display zone.
  final String time;

  /// Before the magnitude.
  final Widget? leading;

  /// At the end.
  final List<Widget> trailing;

  @override
  Widget build(BuildContext context) => Row(
    spacing: 6,
    children: [
      ?leading,
      MagnitudeTag(magnitude, lowerBound: lowerBound),
      if (warnings.isNotEmpty) MagnitudeWarning(warnings, inControl: true),
      Expanded(
        child: Text(
          time,
          maxLines: 1,
          softWrap: false,
          overflow: TextOverflow.ellipsis,
          style: context.qnText.monoSmMuted,
        ),
      ),
      ...trailing,
    ],
  );
}

/// The bar over a list: what it lists, and its controls.
class ListHeader extends StatelessWidget {
  /// A bar of [children].
  const ListHeader({required this.children, this.line = true, super.key});

  /// What is in it.
  final List<Widget> children;

  /// Whether a line parts it from the rows.
  final bool line;

  @override
  Widget build(BuildContext context) => Container(
    constraints: BoxConstraints(minHeight: context.qnDensity.listRow),
    padding: const EdgeInsetsDirectional.only(start: 10, end: 4),
    decoration: BoxDecoration(
      color: context.qnColors.panel,
      border: line
          ? Border(bottom: BorderSide(color: context.qnColors.border))
          : null,
    ),
    child: Row(spacing: 6, children: children),
  );
}
