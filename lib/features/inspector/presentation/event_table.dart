import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// Which side of its column a value stands at.
enum ColumnAlign {
  /// Words.
  start,

  /// A mark, or a control.
  center,

  /// Figures, whose digits have to stand under each other.
  end,
}

/// A column of an [EventTable].
@immutable
final class EventColumn {
  /// A column as wide as [sample] in the font of the rows.
  const EventColumn(
    this.label, {
    required String this.sample,
    this.align = ColumnAlign.start,
  }) : width = null,
       fills = false;

  /// The column that takes the room the others leave, at least [sample].
  const EventColumn.fill(
    this.label, {
    required String this.sample,
    this.align = ColumnAlign.start,
  }) : width = null,
       fills = true;

  /// A column of controls, [width] wide.
  const EventColumn.control(this.label, {required double this.width})
    : sample = null,
      align = ColumnAlign.center,
      fills = false;

  /// The heading.
  final String label;

  /// The longest text it has to show whole, beside its heading.
  final String? sample;

  /// The width of a column that is not measured.
  final double? width;

  /// Where its content stands.
  final ColumnAlign align;

  /// Whether it takes the room that is left.
  final bool fills;
}

/// A row of an [EventTable]: a cell for every column, and what a tap does.
typedef EventRow = ({
  List<Widget> cells,
  VoidCallback? onTap,
  bool selected,
  String? hint,
});

/// The tables of an event: a heading that stays, and rows of figures.
///
/// It is as tall as its rows, up to [maxHeight], and then scrolls. At either
/// end the drag goes on in the page around it: on a phone the table fills the
/// column, and a finger would find no other place to scroll from.
///
/// The columns are measured in the font of the rows, so they grow with the text
/// size. In a panel too narrow for them the table scrolls sideways; a figure is
/// never cut.
class EventTable extends StatelessWidget {
  /// A table of [count] rows.
  const EventTable({
    required this.columns,
    required this.count,
    required this.row,
    required this.maxHeight,
    super.key,
  });

  /// The columns.
  final List<EventColumn> columns;

  /// How many rows there are.
  final int count;

  /// A row by its index.
  final EventRow Function(BuildContext context, int index) row;

  /// How tall it may get.
  final double maxHeight;

  /// Beside every cell but a control.
  static const double _pad = 3;

  @override
  Widget build(BuildContext context) {
    final QnText(:monoSm, :microMuted) = context.qnText;
    final needed = [
      for (final column in columns)
        column.width ??
            2 * _pad +
                math.max(
                  textWidth(context, column.sample!, monoSm),
                  textWidth(context, column.label, microMuted),
                ),
    ];
    final least = needed.fold<double>(0, (sum, width) => sum + width);
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = math.max(least, constraints.maxWidth);
        final widths = [
          for (final (index, column) in columns.indexed)
            column.fills ? needed[index] + width - least : needed[index],
        ];
        final table = SizedBox(
          width: width,
          child: ConstrainedBox(
            constraints: BoxConstraints(maxHeight: maxHeight),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                _Heading(columns: columns, widths: widths),
                Flexible(
                  child: _PassOverscroll(
                    outer: Scrollable.maybeOf(context, axis: Axis.vertical),
                    child: ListView.builder(
                      shrinkWrap: true,
                      primary: false,
                      padding: EdgeInsets.zero,
                      physics: const ClampingScrollPhysics(),
                      itemCount: count,
                      itemBuilder: (context, index) => _Row(
                        row: row(context, index),
                        columns: columns,
                        widths: widths,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
        return width > constraints.maxWidth
            ? SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: table,
              )
            : table;
      },
    );
  }
}

/// The width of [text] on one line, at the text size in force.
double textWidth(BuildContext context, String text, TextStyle style) {
  final painter = TextPainter(
    text: TextSpan(text: text, style: style),
    textDirection: TextDirection.ltr,
    textScaler: MediaQuery.textScalerOf(context),
    maxLines: 1,
  )..layout();
  final width = painter.width;
  painter.dispose();
  return width.ceilToDouble();
}

class _PassOverscroll extends StatelessWidget {
  const _PassOverscroll({required this.outer, required this.child});

  final ScrollableState? outer;
  final Widget child;

  @override
  Widget build(BuildContext context) =>
      NotificationListener<OverscrollNotification>(
        onNotification: (notification) {
          final position = outer?.position;
          if (position == null || notification.dragDetails == null) {
            return false;
          }
          position.jumpTo(
            (position.pixels + notification.overscroll).clamp(
              position.minScrollExtent,
              position.maxScrollExtent,
            ),
          );
          return true;
        },
        child: child,
      );
}

class _Heading extends StatelessWidget {
  const _Heading({required this.columns, required this.widths});

  final List<EventColumn> columns;
  final List<double> widths;

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(vertical: 3),
    decoration: BoxDecoration(
      border: Border(bottom: BorderSide(color: context.qnColors.border)),
    ),
    child: Row(
      children: [
        for (final (index, column) in columns.indexed)
          _Cell(
            column: column,
            width: widths[index],
            child: Text(
              column.label,
              maxLines: 1,
              softWrap: false,
              overflow: TextOverflow.ellipsis,
              style: context.qnText.microMuted,
            ),
          ),
      ],
    ),
  );
}

class _Row extends StatelessWidget {
  const _Row({required this.row, required this.columns, required this.widths});

  final EventRow row;
  final List<EventColumn> columns;
  final List<double> widths;

  @override
  Widget build(BuildContext context) {
    final colors = context.qnColors;
    final (:cells, :onTap, :selected, :hint) = row;
    Widget face({required bool lit}) => Container(
      constraints: BoxConstraints(minHeight: context.qnDensity.listRow),
      foregroundDecoration: selected
          ? BoxDecoration(
              border: BorderDirectional(
                start: BorderSide(color: colors.accent, width: 2),
              ),
            )
          : null,
      decoration: BoxDecoration(
        color: selected || lit ? colors.raised : null,
        border: Border(
          bottom: BorderSide(color: colors.border.withValues(alpha: 0.3)),
        ),
      ),
      child: DefaultTextStyle(
        style: context.qnText.monoSm,
        maxLines: 1,
        softWrap: false,
        overflow: TextOverflow.ellipsis,
        child: Row(
          children: [
            for (final (index, column) in columns.indexed)
              _Cell(column: column, width: widths[index], child: cells[index]),
          ],
        ),
      ),
    );
    if (onTap == null && hint == null) return face(lit: false);
    return QnPressable(
      role: QnControlRole.row,
      selected: selected,
      onPressed: onTap,
      tooltip: hint,
      reason: hint,
      fill: true,
      // Rows touch each other: see `QnListRow`.
      minTouch: 0,
      focusRadius: BorderRadius.zero,
      builder: (context, state) => face(lit: state.lit),
    );
  }
}

class _Cell extends StatelessWidget {
  const _Cell({required this.column, required this.width, required this.child});

  final EventColumn column;
  final double width;
  final Widget child;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: width,
    child: Padding(
      padding: EdgeInsets.symmetric(
        horizontal: column.width == null ? EventTable._pad : 0,
      ),
      child: Align(
        alignment: switch (column.align) {
          ColumnAlign.start => AlignmentDirectional.centerStart,
          ColumnAlign.center => Alignment.center,
          ColumnAlign.end => AlignmentDirectional.centerEnd,
        },
        heightFactor: 1,
        child: child,
      ),
    ),
  );
}

/// A control in a cell of an [EventTable], as large as the cell.
class CellButton extends StatelessWidget {
  /// The control drawn by [child].
  const CellButton({
    required this.label,
    required this.onPressed,
    required this.child,
    this.reason,
    super.key,
  });

  /// What it does.
  final String label;

  /// Null disables it.
  final VoidCallback? onPressed;

  /// Why it is disabled.
  final String? reason;

  /// Its value or its icon.
  final Widget child;

  @override
  Widget build(BuildContext context) => QnPressable(
    onPressed: onPressed,
    reason: reason,
    tooltip: label,
    semanticLabel: label,
    minTouch: 0,
    fill: true,
    builder: (context, state) => Opacity(
      opacity: state.enabled ? 1 : 0.5,
      child: Container(
        height: context.qnDensity.listRow,
        padding: const EdgeInsets.all(2),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: state.lit ? context.qnColors.panel : null,
            borderRadius: QnRadius.all,
          ),
          child: Center(child: child),
        ),
      ),
    ),
  );
}
