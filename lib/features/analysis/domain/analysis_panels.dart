/// What the analysis page and its share image show, as values: the panels of
/// the charts, the cards and the tables.
///
/// Colours that follow the theme are roles ([CurveColor], [Tone]) that the
/// drawing resolves. Intensity colours are the scales' own and are the same in
/// both themes.
library;

import 'package:quakeneko_pocket/core/display/intensity_scale.dart';

/// Which response spectrum is shown.
enum ResponseSpectrumMode {
  /// Relative velocity.
  sv,

  /// Pseudo-acceleration.
  sa,
}

/// Which engineering panel is open.
enum EngineeringTab {
  /// Long-period ground motion.
  lpgm,

  /// The horizontal-to-vertical ratio.
  hvsr,

  /// The cumulative Arias energy.
  husid,
}

/// The reader's choices that change what is shown.
final class AnalysisUiState {
  /// The velocity spectrum and the long-period panel by default.
  const AnalysisUiState({
    this.spectrum = ResponseSpectrumMode.sv,
    this.engineering = EngineeringTab.lpgm,
  });

  /// The response spectrum shown.
  final ResponseSpectrumMode spectrum;

  /// The engineering panel open.
  final EngineeringTab engineering;

  /// With one of them changed.
  AnalysisUiState copyWith({
    ResponseSpectrumMode? spectrum,
    EngineeringTab? engineering,
  }) => AnalysisUiState(
    spectrum: spectrum ?? this.spectrum,
    engineering: engineering ?? this.engineering,
  );

  @override
  bool operator ==(Object other) =>
      other is AnalysisUiState &&
      other.spectrum == spectrum &&
      other.engineering == engineering;

  @override
  int get hashCode => Object.hash(spectrum, engineering);
}

/// The colour of a status.
enum Tone {
  /// As it should be.
  ok,

  /// Something to know.
  warn,
}

/// The colour of a curve.
enum CurveColor {
  /// North-south.
  ns,

  /// East-west.
  ew,

  /// Up-down.
  ud,

  /// The horizontal resultant.
  horizontal,

  /// A single series.
  trace,
}

/// Where a time axis starts and how its clock labels read.
typedef TimeAxis = ({
  double startEpoch,
  double durationS,
  double offsetSeconds,
});

/// A class of an intensity scale on a chart: the region from `lo` to `hi`,
/// which is infinite for a class without a top. `label` is what its chip reads.
/// Class 0 is never one.
typedef ClassBand = ({double lo, double hi, String label, ScaleStyle style});

/// The value a chart is about: a ringed marker and its label.
///
/// `x` is seconds from the start on a time axis, Hz or s on a spectrum. `label`
/// is empty for a marker that another label names.
typedef ChartPeak = ({double x, double y, String label, CurveColor color});

/// One chart, drawn by `drawChartPanel` for the page and the share image.
sealed class ChartPanel {
  const ChartPanel({
    required this.id,
    required this.title,
    required this.meta,
    required this.yTitle,
  });

  /// Its key, as in the desktop: `acc`, `pga`, `fourier`, …
  final String id;

  /// The title.
  final String title;

  /// The line under the title: channels, filter, window.
  final String meta;

  /// The y axis title with its unit: `Acceleration (gal)`.
  final String yTitle;
}

/// One strip of a [TriaxialPanel]. `peak` is null on a flat strip.
typedef TriaxialRow = ({
  String label,
  CurveColor color,
  List<double> values,
  ChartPeak? peak,
});

/// Three stacked strips (NS, EW, UD) on one symmetric scale.
final class TriaxialPanel extends ChartPanel {
  /// The strips run from −[yLimit] to +[yLimit].
  const TriaxialPanel({
    required super.id,
    required super.title,
    required super.meta,
    required super.yTitle,
    required this.unit,
    required this.time,
    required this.tS,
    required this.rows,
    required this.yLimit,
  });

  /// The unit of the values.
  final String unit;

  /// The clock axis.
  final TimeAxis time;

  /// Seconds from the start, one per sample.
  final List<double> tS;

  /// The three strips.
  final List<TriaxialRow> rows;

  /// The scale's end.
  final double yLimit;
}

/// One scalar series over an intensity scale's classes.
final class AmplitudePanel extends ChartPanel {
  /// [unit] is empty for an intensity. [integerTicks]: whole-number ticks only,
  /// for an intensity axis.
  const AmplitudePanel({
    required super.id,
    required super.title,
    required super.meta,
    required super.yTitle,
    required this.unit,
    required this.time,
    required this.tS,
    required this.values,
    required this.bands,
    required this.yMax,
    required this.integerTicks,
    required this.peak,
    required this.note,
  });

  /// The unit of the class boundaries.
  final String unit;

  /// The clock axis.
  final TimeAxis time;

  /// Seconds from the start, one per value.
  final List<double> tS;

  /// The series.
  final List<double> values;

  /// The classes behind it.
  final List<ClassBand> bands;

  /// The scale's end.
  final double yMax;

  /// Whether ticks are whole numbers.
  final bool integerTicks;

  /// Its largest value.
  final ChartPeak? peak;

  /// What a reader has to know about it.
  final String? note;
}

/// One curve of a [SpectrumPanel].
typedef SpectrumCurve = ({
  String label,
  List<double> values,
  CurveColor color,
  double width,
});

/// A spectrum over a log x axis: Fourier, Sv or Sa, H/V.
final class SpectrumPanel extends ChartPanel {
  /// The curves over [x] from [xMin] to [xMax]; the y axis is logarithmic when
  /// [yLog].
  const SpectrumPanel({
    required super.id,
    required super.title,
    required super.meta,
    required super.yTitle,
    required this.xTitle,
    required this.x,
    required this.xMin,
    required this.xMax,
    required this.yLog,
    required this.yLo,
    required this.yHi,
    required this.curves,
    required this.peak,
    required this.reference,
    required this.note,
  });

  /// The x axis title.
  final String xTitle;

  /// Hz or s, one per value of each curve.
  final List<double> x;

  /// Where the x axis starts.
  final double xMin;

  /// Where it ends.
  final double xMax;

  /// Whether the y axis is logarithmic.
  final bool yLog;

  /// Where the y axis starts.
  final double yLo;

  /// Where it ends.
  final double yHi;

  /// The curves.
  final List<SpectrumCurve> curves;

  /// The extreme the chart is about.
  final ChartPeak? peak;

  /// An upright reference line (the site frequency) with its label.
  final ({double x, String label})? reference;

  /// What a reader has to know about it.
  final String? note;
}

/// Husid's normalised Arias energy on the clock.
final class HusidPanel extends ChartPanel {
  /// [values] are percent. [marks] are D₅, D₇₅ and D₉₅ in seconds from the
  /// start, [span] the time between the first and the last.
  const HusidPanel({
    required super.id,
    required super.title,
    required super.meta,
    required super.yTitle,
    required this.time,
    required this.tS,
    required this.values,
    required this.marks,
    required this.span,
  });

  /// The clock axis.
  final TimeAxis time;

  /// Seconds from the start, one per value.
  final List<double> tS;

  /// Percent, 0–100.
  final List<double> values;

  /// The three moments, labelled with their clock times.
  final List<({double t, String label})> marks;

  /// The significant duration; null when there is none.
  final ({double t0, double t1, String label})? span;
}

/// The long-period Sva curve over the LPGM classes.
final class LpgmPanel extends ChartPanel {
  /// [sva] over [periods], from [pMin] to [pMax] seconds.
  const LpgmPanel({
    required super.id,
    required super.title,
    required super.meta,
    required super.yTitle,
    required this.xTitle,
    required this.unit,
    required this.periods,
    required this.sva,
    required this.pMin,
    required this.pMax,
    required this.yMax,
    required this.bands,
    required this.peak,
  });

  /// The x axis title.
  final String xTitle;

  /// The unit of the class boundaries.
  final String unit;

  /// Seconds, one per value.
  final List<double> periods;

  /// The curve, cm/s.
  final List<double> sva;

  /// Where the x axis starts.
  final double pMin;

  /// Where it ends.
  final double pMax;

  /// The y axis's end.
  final double yMax;

  /// The classes behind it.
  final List<ClassBand> bands;

  /// The largest value.
  final ChartPeak? peak;
}

/// The card of one intensity scale. `id` is the scale's wire name; `style` is
/// null for a scale without a value, which is drawn neutral.
typedef IntensityCardView = ({
  String id,
  String title,
  String badge,
  ScaleStyle? style,
  String primary,
  String sub,
});

/// A one-second period band under the long-period chart.
typedef LpgmBandView = ({
  String label,
  int cls,
  ScaleStyle style,
  String value,
});

/// How long the shaking stayed at a class.
typedef DurationView = ({
  String level,
  ScaleStyle style,
  String cwa,
  String jma,
});

/// One component's row of the response table. `status` is the engine's word;
/// `temporary` says that the response was only for this session.
typedef ResponseRowView = ({
  String axis,
  String nslc,
  String status,
  Tone tone,
  String? temporary,
  String file,
  String epoch,
  String units,
  String sensitivity,
});

/// Words with a colour.
typedef ToneLabel = ({String label, Tone tone});

/// What stands above the report. `fileStem` is the share image's name without
/// its theme and extension.
typedef AnalysisHeader = ({
  String ident,
  String stationName,
  String? coords,
  ToneLabel components,
  String sampling,
  String mode,
  ToneLabel status,
  String span,
  List<String> warnings,
  String watermark,
  String fileStem,
});

/// The report of one analysis, as the page and the share image show it.
final class AnalysisView {
  /// Built by `buildAnalysisView`.
  const AnalysisView({
    required this.header,
    required this.cards,
    required this.waveforms,
    required this.amplitudes,
    required this.fourier,
    required this.response,
    required this.engineering,
    required this.peaks,
    required this.metrics,
    required this.durations,
    required this.responses,
  });

  /// The station, the calibration and the window.
  final AnalysisHeader header;

  /// One card per intensity scale.
  final List<IntensityCardView> cards;

  /// Acceleration, velocity, displacement.
  final List<TriaxialPanel> waveforms;

  /// PGA, PGV and the running JMA intensity.
  final List<AmplitudePanel> amplitudes;

  /// The Fourier spectra.
  final SpectrumPanel fourier;

  /// The response spectra: the choices and the chosen panel.
  final ({
    String heading,
    ResponseSpectrumMode mode,
    List<({ResponseSpectrumMode id, String label})> options,
    SpectrumPanel panel,
  })
  response;

  /// The engineering tabs and the open one's panel. `lpgmBands` are on the
  /// long-period tab only.
  final ({
    EngineeringTab tab,
    List<({EngineeringTab id, String label})> tabs,
    ChartPanel panel,
    List<LpgmBandView>? lpgmBands,
  })
  engineering;

  /// The peaks of every standard: NS, EW, UD and the resultant.
  final ({
    String title,
    List<String> columns,
    List<({String label, List<String> values})> rows,
  })
  peaks;

  /// The engineering measures.
  final ({String title, List<({String key, String value})> items}) metrics;

  /// How long each class lasted.
  final ({String title, List<DurationView> items}) durations;

  /// The responses that were removed. `deconv` are the deconvolution's
  /// settings, null without a component.
  final ({
    String title,
    String? deconv,
    List<String> columns,
    List<ResponseRowView> rows,
  })
  responses;
}
