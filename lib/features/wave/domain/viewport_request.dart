/// One `set_viewport` payload.
///
/// Rows are wave rows only. Spectrogram, spectra, and particle motion are
/// later phases; the engine still receives `kind: wave`.
library;

import 'package:quakeneko_pocket/features/wave/domain/nslc.dart';
import 'package:quakeneko_pocket/features/wave/domain/time_window.dart';
import 'package:quakeneko_pocket/features/wave/domain/wave_filter.dart';

/// `ViewportSpec` for the live stack.
///
/// [pxWidth] is device pixels and must be a positive integer or the engine
/// drops the spec. [axisPxWidth] is logical pixels and may be fractional;
/// tick spacing uses it when it is greater than zero.
final class ViewportRequest {
  /// [rows] are copied. Order is paint order.
  ViewportRequest({
    required this.id,
    required List<Nslc> rows,
    required this.window,
    required this.pxWidth,
    required this.axisPxWidth,
    required this.utcOffsetSecs,
    required this.filter,
  }) : rows = List<Nslc>.unmodifiable(rows);

  /// Viewport id. Frames come back with this string.
  final String id;

  /// Channels, top to bottom.
  final List<Nslc> rows;

  /// Live or fixed span.
  final TimeWindow window;

  /// Plot width in device pixels.
  final int pxWidth;

  /// Plot width in logical pixels.
  final double axisPxWidth;

  /// Seconds east of UTC. `28800` is Taiwan. No daylight-saving rules.
  final int utcOffsetSecs;

  /// Display filter. [NoFilter] is still written as `{"kind":"none"}`.
  final WaveFilter filter;

  /// Desktop `ViewportSpec` object.
  Map<String, Object?> toJson() => {
    'id': id,
    'rows': [
      for (final nslc in rows)
        <String, Object?>{'nslc': nslc.toJson(), 'kind': 'wave'},
    ],
    'window': window.toJson(),
    'px_width': pxWidth,
    'display': <String, Object?>{
      'utc_offset_secs': utcOffsetSecs,
      'filter': filter.toJson(),
      'axis_px_width': axisPxWidth,
    },
  };

  @override
  bool operator ==(Object other) =>
      other is ViewportRequest &&
      other.id == id &&
      _sameRows(other.rows, rows) &&
      other.window == window &&
      other.pxWidth == pxWidth &&
      other.axisPxWidth == axisPxWidth &&
      other.utcOffsetSecs == utcOffsetSecs &&
      other.filter == filter;

  @override
  int get hashCode => Object.hash(
    ViewportRequest,
    id,
    Object.hashAll(rows),
    window,
    pxWidth,
    axisPxWidth,
    utcOffsetSecs,
    filter,
  );
}

bool _sameRows(List<Nslc> a, List<Nslc> b) {
  if (a.length != b.length) return false;
  for (var i = 0; i < a.length; i++) {
    if (a[i] != b[i]) return false;
  }
  return true;
}
