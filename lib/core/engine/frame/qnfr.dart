/// A version-1 `QNFR` viewport frame.
///
/// The bytes are little-endian: magic, version, JSON metadata, padding to a
/// 4-byte boundary, then `f32` samples (`crates/qn-engine/src/frame.rs`). This
/// library is the values only; the reader is `decodeQnfr`, and `FrameStore`
/// turns a stream of partial frames into whole ones.
library;

import 'dart:typed_data';

import 'package:quakeneko_pocket/core/engine/model/pick.dart';
import 'package:quakeneko_pocket/core/engine/model/viewport.dart';
import 'package:quakeneko_pocket/core/engine/model/wire.dart';

/// A frame that is not version-1 `QNFR`.
///
/// [reason] is a fixed English diagnostic for tests and logs, not a string
/// shown in the interface.
final class QnfrFormatException implements Exception {
  /// [reason] says which check failed.
  const QnfrFormatException(this.reason);

  /// Short English cause, such as `bad frame magic`.
  final String reason;

  @override
  String toString() => 'QnfrFormatException: $reason';
}

/// What the engine knows about a span of a row.
enum CoverageState implements WireEnum {
  /// Samples are here.
  held('held'),

  /// Being fetched.
  loading('loading'),

  /// Fetched, and there is nothing.
  empty('empty'),

  /// The fetch failed.
  failed('failed'),

  /// Live data has not arrived yet.
  awaiting('awaiting'),

  /// Not asked for yet, or a state this build does not know.
  unknown('unknown');

  const CoverageState(this.wire);

  @override
  final String wire;
}

/// One coverage span on a row. [t0] and [t1] are UTC epoch seconds.
final class QnfrCoverage {
  /// A span the engine already named.
  const QnfrCoverage({required this.state, required this.t0, required this.t1});

  /// What the engine knows about it.
  final CoverageState state;

  /// Inclusive start, UTC epoch seconds.
  final double t0;

  /// Exclusive end, UTC epoch seconds.
  final double t1;
}

/// One tick on the frame's time axis.
final class QnfrTick {
  /// [label] is omitted on minor ticks.
  const QnfrTick({required this.t, required this.major, required this.label});

  /// UTC epoch seconds.
  final double t;

  /// Whether the tick is labelled.
  final bool major;

  /// Text drawn on a major tick. Null when the engine sent none.
  final String? label;
}

/// A pick drawn on one station row. [time] is UTC epoch seconds.
final class QnfrPick {
  /// [weight] is the engine's `u8`, carried as an int.
  const QnfrPick({
    required this.phase,
    required this.time,
    required this.polarity,
    required this.weight,
  });

  /// Phase code, such as `P`.
  final String phase;

  /// UTC epoch seconds.
  final double time;

  /// First motion.
  final Polarity polarity;

  /// HYPO71 weight, 0 (full) to 4 (unused).
  final int weight;
}

/// A predicted arrival on one station row.
final class QnfrArrival {
  /// [time] is UTC epoch seconds.
  const QnfrArrival({required this.phase, required this.time});

  /// Phase code.
  final String phase;

  /// UTC epoch seconds.
  final double time;
}

/// One frequency tick on a spectrogram row. [f] is hertz.
final class QnfrFreqTick {
  /// [label] is the text drawn at [f].
  const QnfrFreqTick({required this.f, required this.label});

  /// Hertz, never above the row's `fMax`.
  final double f;

  /// Tick text.
  final String label;
}

/// Spectrogram geometry. [cols] and [bins] describe the whole grid.
///
/// A live row sends its samples only when they changed, and then usually only
/// the changed columns ([patchK0], [patchCols]). `FrameStore` keeps the whole
/// grid and gives every row all of it, so a renderer asks two things: did it
/// change ([revision] against the one it uploaded), and if so, are the patch
/// columns enough ([patchBase] equal to the one it uploaded).
final class QnfrGrid {
  /// Axes and colour scale for one spectrogram row.
  const QnfrGrid({
    required this.k0,
    required this.dt,
    required this.cols,
    required this.bins,
    required this.fMin,
    required this.fMax,
    required this.fNyq,
    required this.dbMin,
    required this.dbMax,
    required this.hasPayload,
    required this.freqTicks,
    this.patchK0,
    this.patchCols,
    this.revision = 0,
    this.patchBase,
  });

  /// First column index. Column `k` covers `[k·dt, (k+1)·dt)`.
  final int k0;

  /// Seconds per column.
  final double dt;

  /// Columns in the grid.
  final int cols;

  /// Frequency bins, counting from the bottom. Bin `j` is at
  /// `(j + 1) · fNyq / bins`.
  final int bins;

  /// Lowest displayed frequency in hertz. 0 when the frame omitted it.
  final double fMin;

  /// Highest displayed frequency in hertz.
  final double fMax;

  /// Nyquist of the grid's bins. Equals [fMax] when the frame omitted it.
  final double fNyq;

  /// Colour-scale floor, dB.
  final double dbMin;

  /// Colour-scale ceiling, dB.
  final double dbMax;

  /// Whether this frame changed the grid's samples.
  final bool hasPayload;

  /// 1-2-5 frequency ladder. Empty when the frame omitted it.
  final List<QnfrFreqTick> freqTicks;

  /// First changed column, when the payload is a patch.
  final int? patchK0;

  /// How many columns changed, when the payload is a patch.
  final int? patchCols;

  /// Which samples the row holds, set by `FrameStore`: it grows with every
  /// payload and never repeats, across rows and viewports. 0 as decoded, and
  /// on a helicorder line: those are never patched, so there `identical` on the
  /// samples answers the same question.
  final int revision;

  /// The [revision] the patch was written over, set by `FrameStore`. Null when
  /// the payload is whole.
  final int? patchBase;

  /// Whether the payload is only some columns.
  bool get isPatch => patchK0 != null && patchCols != null;

  /// Whether both describe the same cells, which a patch and a carried payload
  /// need.
  bool sameLayout(QnfrGrid other) =>
      other.k0 == k0 &&
      other.cols == cols &&
      other.bins == bins &&
      other.dt == dt;

  /// The grid with its payload described anew; the patch fields are the given
  /// ones, or none.
  QnfrGrid withPayload({
    required bool hasPayload,
    required int revision,
    int? patchK0,
    int? patchCols,
    int? patchBase,
  }) => QnfrGrid(
    k0: k0,
    dt: dt,
    cols: cols,
    bins: bins,
    fMin: fMin,
    fMax: fMax,
    fNyq: fNyq,
    dbMin: dbMin,
    dbMax: dbMax,
    hasPayload: hasPayload,
    freqTicks: freqTicks,
    patchK0: patchK0,
    patchCols: patchCols,
    revision: revision,
    patchBase: patchBase,
  );
}

/// What an `xy` row draws.
enum QnfrXyKind implements WireEnum {
  /// A power spectrum.
  spectra('spectra'),

  /// Particle motion.
  particle('particle'),

  /// A kind this build does not draw.
  unknown('');

  const QnfrXyKind(this.wire);

  @override
  final String wire;
}

/// The unit an `xy` row's samples are in.
enum QnfrXyUnits implements WireEnum {
  /// Counts. Also what a frame that does not say is in.
  counts('counts'),

  /// (m/s²)²/Hz, after the instrument response came off.
  acceleration('acceleration');

  const QnfrXyUnits(this.wire);

  @override
  final String wire;
}

/// Why a spectrum is, or is not, in acceleration.
enum QnfrXyResponse implements WireEnum {
  /// The response came off.
  removed('removed'),

  /// No epoch for the channel.
  missing('missing'),

  /// None in force at the window.
  outOfRange('out_of_range'),

  /// The epoch does not turn counts into ground motion.
  unsupported('unsupported');

  const QnfrXyResponse(this.wire);

  @override
  final String wire;
}

/// How a spectrum was estimated: Hann windows, averaged.
final class QnfrWelch {
  /// [overlap] is a fraction of [segmentS].
  const QnfrWelch({
    required this.segmentS,
    required this.overlap,
    required this.segments,
  });

  /// Seconds in one window.
  final double segmentS;

  /// Share of a window the next one repeats, 0–1.
  final double overlap;

  /// Windows averaged.
  final int segments;
}

/// A named reference curve in the row's axes, such as `NLNM`.
final class QnfrXyCurve {
  /// [points] are joined by straight lines.
  const QnfrXyCurve({required this.name, required this.points});

  /// The curve's name; the same in every language.
  final String name;

  /// `(x, y)` in the row's axes.
  final List<(double, double)> points;
}

/// The current event seen from a particle-motion row's station.
final class QnfrXyEvent {
  /// Where the epicentre lies.
  const QnfrXyEvent({required this.backAzimuthDeg, required this.distanceKm});

  /// Degrees clockwise from north.
  final double backAzimuthDeg;

  /// Epicentral distance.
  final double distanceKm;
}

/// Spectra or particle-motion axes, and what the row was drawn from.
///
/// [xLabel] and [yLabel] are message keys that name the unit. The page lays
/// out its own ticks. The fields from [t0] on are for the chart's metadata
/// line; each is null or empty when the engine does not know it.
final class QnfrXy {
  /// Axes for one `xy` row.
  const QnfrXy({
    required this.kind,
    required this.xMin,
    required this.xMax,
    required this.yMin,
    required this.yMax,
    required this.xLog,
    required this.xLabel,
    required this.yLabel,
    required this.units,
    required this.missing,
    required this.t0,
    required this.t1,
    required this.channels,
    required this.filter,
    required this.welch,
    required this.response,
    required this.peak,
    required this.references,
    required this.event,
    required this.samples,
  });

  /// Spectra or particle motion.
  final QnfrXyKind kind;

  /// Left edge, in x units.
  final double xMin;

  /// Right edge, in x units.
  final double xMax;

  /// Bottom edge, in y units.
  final double yMin;

  /// Top edge, in y units.
  final double yMax;

  /// Whether the x axis is logarithmic.
  final bool xLog;

  /// Message key for the x axis.
  final String xLabel;

  /// Message key for the y axis.
  final String yLabel;

  /// Unit of the samples.
  final QnfrXyUnits units;

  /// Channels particle motion needs but has no samples for.
  final List<String> missing;

  /// First sample drawn, UTC epoch seconds.
  final double? t0;

  /// Last sample drawn, UTC epoch seconds.
  final double? t1;

  /// The channels read: the spectrum's own, or particle motion's north and
  /// east.
  final List<String> channels;

  /// The display filter the samples went through, null when none.
  final WaveFilter? filter;

  /// How a spectrum was estimated.
  final QnfrWelch? welch;

  /// What happened to the instrument response.
  final QnfrXyResponse? response;

  /// A spectrum's highest point, `(x, y)`.
  final (double, double)? peak;

  /// Peterson's noise models, on a spectrum in acceleration.
  final List<QnfrXyCurve> references;

  /// The current event, on a particle-motion row.
  final QnfrXyEvent? event;

  /// The row's `(x, y)` pairs, the same list as [QnfrRow.samples]: a readout
  /// given only the axes can read the curve under the finger.
  final Float32List samples;
}

/// Present only on helicorder frames. Times in [lines] are UTC epoch seconds.
final class QnfrHelicorder {
  /// Layout shared by every line of one helicorder frame.
  const QnfrHelicorder({
    required this.lineS,
    required this.lines,
    required this.nowLine,
    required this.nowOffsetS,
    required this.half,
  });

  /// Seconds in one line.
  final double lineS;

  /// Line starts, oldest first, one per row.
  final List<double> lines;

  /// Row that contains `now`, or null when the helicorder does not follow now.
  final int? nowLine;

  /// Seconds from that line's start to `now`.
  final double? nowOffsetS;

  /// Half-range shared by every line.
  final double half;
}

/// How a row's samples are laid out.
enum QnfrMode implements WireEnum {
  /// `(lo, hi)` per column of `dt` seconds from the frame's `k0`. Also what an
  /// unknown mode reads as, as on the desktop.
  columns('columns'),

  /// `(t - t0, value)`.
  polyline('polyline'),

  /// The grid's cells, column by column, lowest frequency first.
  spectrogram('spectrogram'),

  /// `(x, y)` on the row's own axes.
  xy('xy');

  const QnfrMode(this.wire);

  @override
  final String wire;
}

/// One row. [samples] is `count` pairs from the frame's `f32` region.
final class QnfrRow {
  /// Metadata plus that row's slice of the payload.
  const QnfrRow({
    required this.label,
    required this.rate,
    required this.yMin,
    required this.yMax,
    required this.latencyS,
    required this.mode,
    required this.count,
    required this.coverage,
    required this.picks,
    required this.arrivals,
    required this.grid,
    required this.xy,
    required this.samples,
    this.kept = false,
  });

  /// NSLC key, or a helicorder line's label.
  final String label;

  /// Nominal sample rate, hertz.
  final double rate;

  /// Trace minimum in display units.
  final double yMin;

  /// Trace maximum in display units.
  final double yMax;

  /// Seconds of delay, or null when the engine has none.
  final double? latencyS;

  /// How [samples] is laid out.
  final QnfrMode mode;

  /// Pairs in [samples].
  final int count;

  /// Coverage spans. May be empty.
  final List<QnfrCoverage> coverage;

  /// Picks. Empty when the frame omitted them.
  final List<QnfrPick> picks;

  /// Theoretical arrivals. Empty when the frame omitted them.
  final List<QnfrArrival> arrivals;

  /// Set on spectrogram rows.
  final QnfrGrid? grid;

  /// Set on spectra and particle-motion rows.
  final QnfrXy? xy;

  /// A helicorder wave line the engine sent unchanged before.
  ///
  /// As decoded it has no samples. `FrameStore` puts back the very list of the
  /// frame before and leaves this set, so `identical` on [samples] tells a
  /// renderer that its cached path still fits.
  final bool kept;

  /// `count * 2` little-endian floats, laid out as [mode] says.
  ///
  /// As decoded it views the buffer passed to `decodeQnfr` when that
  /// `Uint8List` is 4-byte aligned and the host is little-endian; otherwise
  /// the payload is copied once and every row views that copy.
  ///
  /// A spectrogram row from `FrameStore` always holds the whole grid, and in a
  /// wave frame that list is patched in place by later frames: compare
  /// [QnfrGrid.revision], not the list, to see whether it changed.
  final Float32List samples;

  /// Seconds of one coverage state inside the row.
  double coverageSeconds(CoverageState state) {
    var total = 0.0;
    for (final span in coverage) {
      if (span.state == state) total += span.t1 - span.t0;
    }
    return total;
  }

  /// The row with other samples, and [grid] when its payload changed too.
  QnfrRow withSamples(Float32List samples, {QnfrGrid? grid}) => QnfrRow(
    label: label,
    rate: rate,
    yMin: yMin,
    yMax: yMax,
    latencyS: latencyS,
    mode: mode,
    count: samples.length ~/ 2,
    coverage: coverage,
    picks: picks,
    arrivals: arrivals,
    grid: grid ?? this.grid,
    xy: xy,
    samples: samples,
    kept: kept,
  );
}

/// One decoded viewport frame.
final class QnfrFrame {
  /// Metadata plus each row's sample view.
  const QnfrFrame({
    required this.viewport,
    required this.now,
    required this.t0,
    required this.t1,
    required this.dt,
    required this.k0,
    required this.rows,
    required this.ticks,
    required this.helicorder,
  });

  /// Viewport id.
  final String viewport;

  /// Engine now, UTC epoch seconds.
  final double now;

  /// Window start, UTC epoch seconds.
  final double t0;

  /// Window end, UTC epoch seconds.
  final double t1;

  /// Seconds per wave column. From the first wave row, or the viewport's wave
  /// `dt` when the frame has no wave row.
  final double dt;

  /// First wave column in the payload.
  final int k0;

  /// Rows in paint order. Empty is a legal frame.
  final List<QnfrRow> rows;

  /// Time-axis ticks.
  final List<QnfrTick> ticks;

  /// Set only on helicorder frames.
  final QnfrHelicorder? helicorder;

  /// The frame with other rows.
  QnfrFrame withRows(List<QnfrRow> rows) => QnfrFrame(
    viewport: viewport,
    now: now,
    t0: t0,
    t1: t1,
    dt: dt,
    k0: k0,
    rows: rows,
    ticks: ticks,
    helicorder: helicorder,
  );
}
