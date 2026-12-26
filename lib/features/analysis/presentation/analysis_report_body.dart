/// The report of an analysis: banner, cards, charts and tables.
///
/// Every value, label, colour and panel is from the [AnalysisView] that the
/// share image draws too.
library;

import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:quakeneko_pocket/features/analysis/domain/analysis_view.dart';
import 'package:quakeneko_pocket/features/analysis/presentation/analysis_charts.dart';
import 'package:quakeneko_pocket/features/analysis/presentation/scale_badge.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

/// The room between two parts.
const double _gap = 8;

/// The report of [view].
class AnalysisReportBody extends StatelessWidget {
  /// [onUi] is told of another spectrum or engineering tab. [bannerExtra] is
  /// the page's own line in the banner, not part of the analysis.
  const AnalysisReportBody({
    required this.view,
    required this.onUi,
    this.bannerExtra,
    super.key,
  });

  /// What it shows.
  final AnalysisView view;

  /// Shows another spectrum or panel.
  final ValueChanged<AnalysisUiState> onUi;

  /// A line in the banner.
  final Widget? bannerExtra;

  AnalysisUiState get _ui => AnalysisUiState(
    spectrum: view.response.mode,
    engineering: view.engineering.tab,
  );

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final width = constraints.maxWidth;
      final waves = _waves();
      final spectra = _spectra(context);
      final peaks = _Section(
        title: view.peaks.title,
        child: _PeaksTable(view: view),
      );
      final measures = _stack([
        _Section(
          title: view.metrics.title,
          child: _Metrics(view: view),
        ),
        _Section(
          title: view.durations.title,
          child: _Durations(view: view),
        ),
      ]);
      return _stack([
        _Banner(view: view, extra: bannerExtra),
        // The desktop's steps, and a single column where two would cut the
        // figures off.
        _Grid(
          columns: width < 480
              ? 1
              : width < 768
              ? 2
              : width < 1280
              ? 3
              : 6,
          children: [for (final card in view.cards) _ScaleCard(card: card)],
        ),
        if (width >= 1024) _columns(waves, spectra) else ...[waves, spectra],
        if (width >= 1280) _columns(peaks, measures) else ...[peaks, measures],
        _Section(
          title: view.responses.title,
          detail: view.responses.deconv,
          child: _ResponsesTable(view: view),
        ),
      ]);
    },
  );

  static Widget _stack(List<Widget> children) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: _gap,
    children: children,
  );

  static Widget _columns(Widget wide, Widget narrow) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    spacing: _gap,
    children: [
      Expanded(flex: 7, child: wide),
      Expanded(flex: 5, child: narrow),
    ],
  );

  /// Acceleration, velocity, displacement, PGA, PGV and the running JMA
  /// intensity.
  Widget _waves() => QnCard(
    child: _stack([
      for (final panel in view.waveforms)
        AnalysisChart(panel: panel, height: ChartHeight.triaxial),
      for (final panel in view.amplitudes)
        AnalysisChart(panel: panel, height: ChartHeight.amplitude),
    ]),
  );

  Widget _spectra(BuildContext context) => _stack([
    QnCard(
      child: AnalysisChart(panel: view.fourier, height: ChartHeight.spectrum),
    ),
    QnCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // The choices go under the heading where the line is too short.
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: _gap,
            children: [
              Text(view.response.heading, style: context.qnText.smMuted),
              QnSegmented<ResponseSpectrumMode>(
                semanticLabel: view.response.heading,
                value: view.response.mode,
                onSelected: (mode) => onUi(_ui.copyWith(spectrum: mode)),
                segments: [
                  for (final option in view.response.options)
                    QnSegment(value: option.id, label: option.label),
                ],
              ),
            ],
          ),
          const SizedBox(height: 4),
          AnalysisChart(
            panel: view.response.panel,
            height: ChartHeight.spectrum,
          ),
        ],
      ),
    ),
    QnCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: QnSegmented<EngineeringTab>(
              semanticLabel: view.engineering.panel.title,
              value: view.engineering.tab,
              onSelected: (tab) => onUi(_ui.copyWith(engineering: tab)),
              segments: [
                for (final tab in view.engineering.tabs)
                  QnSegment(value: tab.id, label: tab.label),
              ],
            ),
          ),
          const SizedBox(height: 4),
          AnalysisChart(
            panel: view.engineering.panel,
            height: ChartHeight.engineering,
          ),
          if (view.engineering.lpgmBands case final bands?) ...[
            const SizedBox(height: _gap),
            LayoutBuilder(
              builder: (context, constraints) => _Grid(
                columns: constraints.maxWidth < 360 ? 4 : 7,
                gap: 4,
                children: [for (final band in bands) _LpgmBand(band: band)],
              ),
            ),
          ],
        ],
      ),
    ),
  ]);
}

/// Children in rows of [columns], all of one row as high as its highest.
class _Grid extends StatelessWidget {
  const _Grid({required this.columns, required this.children, this.gap = _gap});

  final int columns;
  final List<Widget> children;
  final double gap;

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    spacing: gap,
    children: [
      for (var start = 0; start < children.length; start += columns)
        IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            spacing: gap,
            children: [
              for (var i = start; i < start + columns; i++)
                Expanded(
                  child: i < children.length
                      ? children[i]
                      : const SizedBox.shrink(),
                ),
            ],
          ),
        ),
    ],
  );
}

/// How the calibration went, over what time, and what the engine warns of.
class _Banner extends StatelessWidget {
  const _Banner({required this.view, required this.extra});

  final AnalysisView view;
  final Widget? extra;

  @override
  Widget build(BuildContext context) {
    final colors = context.qnColors;
    final text = context.qnText;
    final header = view.header;
    final tone = colors.tone(header.status.tone);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
      decoration: BoxDecoration(
        color: tone.withValues(alpha: 0.1),
        borderRadius: QnRadius.all,
        border: Border.all(color: tone.withValues(alpha: 0.4)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 6,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 2),
            child: StatusIcon(switch (header.status.tone) {
              Tone.ok => StatusLevel.ok,
              Tone.warn => StatusLevel.warn,
            }),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 2,
              children: [
                Wrap(
                  spacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    Text(
                      header.status.label,
                      style: text.sm.copyWith(fontWeight: FontWeight.w500),
                    ),
                    Text(header.span, style: text.monoMicroMuted),
                    ?extra,
                  ],
                ),
                if (header.warnings.isNotEmpty)
                  Text(
                    header.warnings.join(' · '),
                    style: text.sm.copyWith(color: colors.warn),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ScaleCard extends StatelessWidget {
  const _ScaleCard({required this.card});

  final IntensityCardView card;

  @override
  Widget build(BuildContext context) {
    final text = context.qnText;
    final side = context.qnDensity.control + 14;

    Widget line(String value, TextStyle style) => Text(
      value,
      maxLines: 1,
      softWrap: false,
      overflow: TextOverflow.ellipsis,
      style: style,
    );

    return MergeSemantics(
      child: QnCard(
        child: Row(
          spacing: 8,
          children: [
            ScaleBadge(
              label: card.badge,
              style: card.style,
              surface: context.qnColors.panel,
              width: side,
              height: side,
              text: text.monoLg,
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  line(card.title, text.microMuted),
                  line(
                    card.primary,
                    text.monoLg.copyWith(fontWeight: FontWeight.w600),
                  ),
                  line(card.sub, text.monoMicroMuted),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A frame inside a card, on the page's colour.
class _Cell extends StatelessWidget {
  const _Cell({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: context.qnColors.background,
        borderRadius: QnRadius.all,
        border: Border.all(color: context.qnColors.border),
      ),
      child: child,
    ),
  );
}

/// One line that shrinks rather than lose a digit.
class _Figure extends StatelessWidget {
  const _Figure(this.value, this.style);

  final String value;
  final TextStyle style;

  @override
  Widget build(BuildContext context) => FittedBox(
    fit: BoxFit.scaleDown,
    child: Text(value, maxLines: 1, style: style),
  );
}

class _LpgmBand extends StatelessWidget {
  const _LpgmBand({required this.band});

  final LpgmBandView band;

  @override
  Widget build(BuildContext context) {
    final text = context.qnText;
    final side = context.qnDensity.fontSm + 7;
    return _Cell(
      child: Column(
        spacing: 2,
        children: [
          _Figure(band.label, text.monoMicroMuted),
          ScaleBadge(
            label: '${band.cls}',
            style: band.style,
            surface: context.qnColors.background,
            width: side,
            height: side,
            text: text.monoSm,
          ),
          _Figure(band.value, text.monoMicroMuted),
        ],
      ),
    );
  }
}

/// A titled card. [detail] is what applies to all of it.
class _Section extends StatelessWidget {
  const _Section({required this.title, required this.child, this.detail});

  final String title;
  final String? detail;
  final Widget child;

  @override
  Widget build(BuildContext context) => QnCard(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: _gap,
          children: [
            Semantics(
              header: true,
              child: Text(title, style: context.qnText.uiStrong),
            ),
            if (detail case final detail?)
              Text(detail, style: context.qnText.monoMicroMuted),
          ],
        ),
        const SizedBox(height: 6),
        child,
      ],
    ),
  );
}

/// A table as wide as its card, or wider and then moved sideways.
class _WideTable extends StatelessWidget {
  const _WideTable({required this.columns, required this.rows, this.endFrom});

  final List<String> columns;
  final List<List<Widget>> rows;

  /// The first column whose cells stand at their end.
  final int? endFrom;

  @override
  Widget build(BuildContext context) {
    final colors = context.qnColors;
    final last = columns.length - 1;

    Widget cell(int column, Widget child) => Padding(
      padding: EdgeInsetsDirectional.only(
        start: column == 0 ? 0 : 8,
        end: column == last ? 0 : 8,
        top: 4,
        bottom: 4,
      ),
      child: Align(
        heightFactor: 1,
        alignment: column >= (endFrom ?? columns.length)
            ? AlignmentDirectional.centerEnd
            : AlignmentDirectional.centerStart,
        child: child,
      ),
    );

    return LayoutBuilder(
      builder: (context, constraints) => SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints: BoxConstraints(minWidth: constraints.maxWidth),
          child: Table(
            defaultColumnWidth: const IntrinsicColumnWidth(flex: 1),
            defaultVerticalAlignment: TableCellVerticalAlignment.middle,
            border: TableBorder(
              horizontalInside: BorderSide(
                color: colors.border.withValues(alpha: 0.6),
              ),
            ),
            children: [
              TableRow(
                children: [
                  for (final (i, column) in columns.indexed)
                    cell(i, Text(column, style: context.qnText.microMuted)),
                ],
              ),
              for (final row in rows)
                TableRow(
                  children: [
                    for (final (i, child) in row.indexed) cell(i, child),
                  ],
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PeaksTable extends StatelessWidget {
  const _PeaksTable({required this.view});

  final AnalysisView view;

  @override
  Widget build(BuildContext context) {
    final text = context.qnText;
    return _WideTable(
      columns: view.peaks.columns,
      endFrom: 1,
      rows: [
        for (final row in view.peaks.rows)
          [
            Text(row.label, style: text.smMuted),
            for (final (i, value) in row.values.indexed)
              Text(
                value,
                style: i == row.values.length - 1
                    ? text.monoSm.copyWith(fontWeight: FontWeight.w600)
                    : text.monoSm,
              ),
          ],
      ],
    );
  }
}

class _Metrics extends StatelessWidget {
  const _Metrics({required this.view});

  final AnalysisView view;

  @override
  Widget build(BuildContext context) {
    final text = context.qnText;
    return LayoutBuilder(
      builder: (context, constraints) => _Grid(
        columns: constraints.maxWidth < 420 ? 1 : 2,
        gap: 6,
        children: [
          for (final item in view.metrics.items)
            MergeSemantics(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(
                      color: context.qnColors.border.withValues(alpha: 0.6),
                    ),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.key, style: text.microMuted),
                    Text(item.value, style: text.monoSm),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _Durations extends StatelessWidget {
  const _Durations({required this.view});

  final AnalysisView view;

  @override
  Widget build(BuildContext context) {
    final text = context.qnText;
    return LayoutBuilder(
      builder: (context, constraints) => _Grid(
        columns: math.min(5, math.max(2, constraints.maxWidth ~/ 100)),
        gap: 4,
        children: [
          for (final item in view.durations.items)
            _Cell(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 2,
                children: [
                  ScaleBadge(
                    label: item.level,
                    style: item.style,
                    surface: context.qnColors.background,
                    width: context.qnDensity.fontMicro + 10,
                    height: context.qnDensity.fontMicro + 6,
                    text: text.monoMicro,
                  ),
                  _Figure(item.cwa, text.monoMicroMuted),
                  _Figure(item.jma, text.monoMicroMuted),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _ResponsesTable extends StatelessWidget {
  const _ResponsesTable({required this.view});

  final AnalysisView view;

  @override
  Widget build(BuildContext context) {
    final text = context.qnText;
    final colors = context.qnColors;
    final muted = text.monoSm.copyWith(color: colors.mutedForeground);
    return _WideTable(
      columns: view.responses.columns,
      endFrom: view.responses.columns.length - 1,
      rows: [
        for (final row in view.responses.rows)
          [
            Text(
              row.axis,
              style: text.monoSm.copyWith(fontWeight: FontWeight.w600),
            ),
            Text(row.nslc, style: text.monoSm),
            Row(
              mainAxisSize: MainAxisSize.min,
              spacing: 4,
              children: [
                ResponseStatusChip(status: row.status, tone: row.tone),
                if (row.temporary case final temporary?)
                  QnChip(label: temporary, color: colors.accent),
              ],
            ),
            Text(row.file, style: muted),
            Text(row.epoch, style: muted),
            Text(row.units, style: text.monoSm),
            Text(row.sensitivity, style: text.monoSm),
          ],
      ],
    );
  }
}

/// The engine's word for how a component was calibrated.
class ResponseStatusChip extends StatelessWidget {
  /// The word [status] in the colour of [tone].
  const ResponseStatusChip({
    required this.status,
    required this.tone,
    super.key,
  });

  /// The word.
  final String status;

  /// Whether that is good.
  final Tone tone;

  @override
  Widget build(BuildContext context) => QnChip(
    label: status,
    mono: true,
    level: switch (tone) {
      Tone.ok => StatusLevel.ok,
      Tone.warn => StatusLevel.warn,
    },
  );
}
