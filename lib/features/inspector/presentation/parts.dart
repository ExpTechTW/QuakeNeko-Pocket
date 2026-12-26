/// Small parts the steps of the inspector share.
library;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/engine/model/pick.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// How dim a result is while newer picks make it out of date.
const double staleOpacity = 0.6;

/// [child], dimmed while [stale].
class StaleDim extends StatelessWidget {
  /// Dims [child].
  const StaleDim({required this.stale, required this.child, super.key});

  /// Whether the result is out of date.
  final bool stale;

  /// The result.
  final Widget child;

  @override
  Widget build(BuildContext context) =>
      stale ? Opacity(opacity: staleOpacity, child: child) : child;
}

/// A card of a step, with a small title.
class TitledCard extends StatelessWidget {
  /// The card of [children].
  const TitledCard({
    required this.title,
    required this.children,
    this.trailing,
    super.key,
  });

  /// What it shows.
  final String title;

  /// At the end of the title's line.
  final Widget? trailing;

  /// The content, one under another.
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => QnCard(
    padding: const EdgeInsets.all(10),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      spacing: 8,
      children: [
        Row(
          spacing: 8,
          children: [
            Expanded(child: CardTitle(title)),
            ?trailing,
          ],
        ),
        ...children,
      ],
    ),
  );
}

/// The small title of a card.
class CardTitle extends StatelessWidget {
  /// Reads [text].
  const CardTitle(this.text, {super.key});

  /// The title.
  final String text;

  @override
  Widget build(BuildContext context) => Semantics(
    header: true,
    child: Text(
      text,
      style: context.qnText.microMuted.copyWith(fontWeight: FontWeight.w500),
    ),
  );
}

/// A line that wants to be seen: an accent bar, and what goes with it at the
/// end.
class NoticeBar extends StatelessWidget {
  /// The bar of [child].
  const NoticeBar({required this.child, this.trailing, super.key});

  /// What it says.
  final Widget child;

  /// At the end, on a line of its own when there is no room.
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.fromLTRB(8, 4, 6, 4),
    decoration: BoxDecoration(
      color: context.qnColors.raised,
      border: BorderDirectional(
        start: BorderSide(color: context.qnColors.accent, width: 2),
      ),
    ),
    child: Wrap(
      spacing: 8,
      runSpacing: 2,
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [child, ?trailing],
    ),
  );
}

/// Something that runs: a spinner, and what.
class RunningLine extends StatelessWidget {
  /// Says [text].
  const RunningLine(this.text, {this.color, super.key});

  /// What runs.
  final String text;

  /// The label colour by default.
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final color = this.color ?? context.qnColors.mutedForeground;
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 6,
      children: [
        QnSpinner(color: color),
        Flexible(
          child: Text(text, style: context.qnText.sm.copyWith(color: color)),
        ),
      ],
    );
  }
}

/// A station and the component of its channel: `NACB Z`.
class StationCell extends StatelessWidget {
  /// The station of the dotted channel [nslc].
  const StationCell(this.nslc, {super.key});

  /// The channel.
  final String nslc;

  @override
  Widget build(BuildContext context) => Text.rich(
    TextSpan(
      text: stationCode(nslc),
      children: [
        TextSpan(
          text: ' ${componentLetter(nslc)}',
          style: TextStyle(color: context.qnColors.mutedForeground),
        ),
      ],
    ),
  );
}

/// A phase in its colour; muted when [used] is false.
class PhaseCell extends StatelessWidget {
  /// The letter [phase].
  const PhaseCell(this.phase, {this.used = true, super.key});

  /// `P`, `S`, or what else the engine names.
  final String phase;

  /// Whether the location used it.
  final bool used;

  @override
  Widget build(BuildContext context) {
    final colors = context.qnColors;
    return Text(
      phase,
      style: TextStyle(
        fontWeight: FontWeight.w600,
        color: switch (PickPhase.tryParse(phase)) {
          PickPhase.p when used => colors.phaseP,
          PickPhase.s when used => colors.phaseS,
          _ when used => null,
          _ => colors.mutedForeground,
        },
      ),
    );
  }
}
