/// A version-1 `QNFR` viewport frame.
///
/// Field names follow the desktop decoder (`apps/desktop/src/engine/frame.ts`).
/// The bytes are little-endian: magic, version, JSON metadata, padding to a
/// 4-byte boundary, then `f32` samples. This library is the values only — the
/// reader is `decodeQnfr`.
library;

import 'dart:typed_data';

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

/// One coverage span on a row. [t0] and [t1] are UTC epoch seconds.
final class QnfrCoverage {
  /// A span the engine already named (`held`, `loading`, …).
  const QnfrCoverage({required this.state, required this.t0, required this.t1});

  /// `held`, `loading`, `empty`, `failed`, `awaiting`, or `unknown`.
  final String state;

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

  /// Polarity word from the engine (`up`, `down`, …).
  final String polarity;

  /// Engine weight, 0–255 when the frame was encoded by `qn-engine`.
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

/// One tick on a spectra or particle-motion axis.
final class QnfrAxisTick {
  /// [v] is in that axis's own units.
  const QnfrAxisTick({required this.v, required this.label});

  /// Position in axis units.
  final double v;

  /// Tick text.
  final String label;
}

/// Spectrogram geometry. [cols] and [bins] describe the cached grid.
///
/// [fMin] is 0 when the frame omitted `f_min`. [fNyq] falls back to [fMax]
/// when `f_nyq` was omitted — the same defaults as the desktop decoder.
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
  });

  /// First column index in the cached grid.
  final int k0;

  /// Seconds per column.
  final double dt;

  /// Columns in the cached grid.
  final int cols;

  /// Frequency bins, counting from the bottom.
  final int bins;

  /// Lowest displayed frequency in hertz.
  final double fMin;

  /// Highest displayed frequency in hertz.
  final double fMax;

  /// Nyquist of the underlying texture. Equals [fMax] when the frame omitted it.
  final double fNyq;

  /// Colour-scale floor, dB.
  final double dbMin;

  /// Colour-scale ceiling, dB.
  final double dbMax;

  /// Whether this frame carries the grid's samples.
  ///
  /// When false, [QnfrRow.samples] is empty and the previous payload stays in
  /// use. The decoder does not keep that previous payload.
  final bool hasPayload;

  /// 1-2-5 frequency ladder. Empty when the frame omitted it.
  final List<QnfrFreqTick> freqTicks;
}

/// Spectra or particle-motion axes.
///
/// [xLabel] and [yLabel] are message keys. Omitted tick lists and [missing]
/// arrive as empty lists.
final class QnfrXy {
  /// Axes for one `xy` row.
  const QnfrXy({
    required this.kind,
    required this.xMin,
    required this.xMax,
    required this.yMin,
    required this.yMax,
    required this.xLog,
    required this.xTicks,
    required this.yTicks,
    required this.xLabel,
    required this.yLabel,
    required this.missing,
  });

  /// `spectra` or `particle`.
  final String kind;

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

  /// X ticks. Empty when the frame omitted them.
  final List<QnfrAxisTick> xTicks;

  /// Y ticks. Empty when the frame omitted them.
  final List<QnfrAxisTick> yTicks;

  /// Message key for the x axis.
  final String xLabel;

  /// Message key for the y axis.
  final String yLabel;

  /// Particle-motion components that have no samples.
  final List<String> missing;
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
  });

  /// Station or helicorder-line label.
  final String label;

  /// Nominal sample rate, hertz.
  final double rate;

  /// Trace minimum in display units.
  final double yMin;

  /// Trace maximum in display units.
  final double yMax;

  /// Seconds of delay, or null when the engine has none.
  final double? latencyS;

  /// `columns`, `polyline`, `spectrogram`, or `xy`.
  ///
  /// Any other mode string is reported as `columns`, matching the desktop
  /// decoder, which maps an unrecognised mode onto the column layout.
  final String mode;

  /// Pairs in [samples]. A spectrogram with `hasPayload` false uses 0.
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

  /// `count * 2` little-endian floats: `(lo, hi)`, `(t - t0, value)`,
  /// spectrogram bins, or `(x, y)`.
  ///
  /// Views the buffer passed to `decodeQnfr` when that `Uint8List` is 4-byte
  /// aligned and the host is little-endian. An unaligned list cannot host a
  /// `Float32List` view, so the payload is copied into an aligned buffer and
  /// this slice views the copy. Row slices view that same payload; they are
  /// not a second copy of the numbers.
  final Float32List samples;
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
}
