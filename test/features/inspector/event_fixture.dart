/// Events with everything the inspector shows.
library;

import 'dart:math' as math;

import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/shared/ui/ui.dart';

import '../../core/engine/notices.dart';

/// The controls that a long press names [tooltip], disabled ones too.
Finder control(String tooltip) => find.byWidgetPredicate(
  (widget) => widget is QnPressable && widget.tooltip == tooltip,
  description: 'control "$tooltip"',
);

/// A row of the magnitude table.
Map<String, Object?> magnitude(
  String type, {
  double? value = 6.58,
  int stations = 9,
  Map<String, Object?> over = const {},
}) => {
  'mag_type': type,
  'value': value,
  'uncertainty': 0.1,
  'n_used': stations,
  'lower_bound': false,
  'out_of_region': false,
  'bound_reason': null,
  ...over,
};

/// Why a scale has no value.
Map<String, Object?> diagnostic(String type, String reason, [String? detail]) =>
    {
      'mag_type': type,
      'reason': reason,
      'detail': detail,
      'n_valid': 0,
      'min_stations': 5,
    };

/// Two warnings of a magnitude.
const mismatch = {
  'key': 'event.mag_warning.moment_mismatch',
  'args': {'median': '6.68', 'diff': '0.38', 'count': '2'},
};

/// See [mismatch].
const fewStations = {
  'key': 'event.mag_warning.few_stations',
  'args': {'n': '2'},
};

/// A vertical strike-slip solution.
Map<String, Object?> solution([Map<String, Object?> over = const {}]) => {
  'lat': 32.75,
  'lon': 130.76,
  'depth_km': 12,
  'shift_s': 9.5,
  'mt': [0, 0, 0, 1, 0, 0],
  'm0': 1.8e19,
  'mw': 6.76,
  'dc': 0.93,
  'plane1': {'strike': 226, 'dip': 84, 'rake': -142},
  'plane2': {'strike': 131, 'dip': 52, 'rake': -8},
  'vr': 0.88,
  'n_sta': 25,
  'n_comp': 25,
  'gap_deg': 60,
  'band_lo': 0.001,
  'band_hi': 0.005,
  'quality': 'A',
  'misfit': 0.31,
  ...over,
};

/// The fit of [station], its Z component unused.
Map<String, Object?> fit(String station, {double windowS = 200}) {
  List<double> wave(double phase) => [
    for (var i = 0; i < 64; i++) math.sin(i / 5 + phase),
  ];
  return {
    'station': station,
    'loc': '10',
    'dist_km': 87.4,
    'az_deg': 231,
    'shift_s': 1.2,
    'window_from_s': 0,
    'window_len_s': windowS,
    'cc': [0.92, 0.41, null],
    'obs': [wave(0), wave(1), null],
    'syn': [wave(0.2), wave(2), null],
  };
}

/// An arrival at [nslc].
Map<String, Object?> arrival(
  String nslc, {
  String phase = 'P',
  double distance = 12.3,
  bool used = true,
}) => {
  'nslc': nslc,
  'phase': phase,
  'distance_km': distance,
  'azimuth': 210,
  'residual': -0.12,
  'weight': 0.85,
  'used': used,
};

/// The origin of `eventView`, with [over].
Map<String, Object?> origin([Map<String, Object?> over = const {}]) => {
  ...eventView()['origin']! as Map<String, Object?>,
  ...over,
};

/// The long version of everything, as an event that was located, measured and
/// then edited.
Map<String, Object?> fullEvent([Map<String, Object?> over = const {}]) =>
    eventView({
      'origin_stale': true,
      'magnitudes_stale': true,
      'picks': [
        for (var i = 0; i < 12; i++)
          pick(
            'p$i',
            nslc: 'TW.S${i}A${i}X.10.HHZ',
            phase: i.isEven ? 'P' : 'S',
            time: 30.0 + i,
          ),
      ],
      'other_picks': [
        pick('o1', event: null, time: 77),
        pick('o2', nslc: 'TW.SSLB..BHZ', event: null, time: 78),
      ],
      'unassociated': 2,
      'events': [
        ...eventView()['events']! as List<Object?>,
        {'id': 'e2', 'number': 2, 'time': 60, 'n_picks': 4, 'n_stations': 3},
      ],
      'reference': {
        'catalog_id': 'us7000abcd',
        'time': 25,
        'lat': 23.9,
        'lon': 121.6,
        'depth_km': 18,
        'magnitude': 6.4,
        'mag_type': 'mww',
        'place': '18 km SSW of Hualien City, Taiwan',
      },
      'origin': origin({
        'depth_fixed': true,
        'depth_source': 'prior',
        'unreliable': true,
        'rms': 4.2,
        'arrivals': [
          for (var i = 0; i < 12; i++)
            arrival(
              'TW.S${i}A${i}X.10.HHZ',
              phase: i.isEven ? 'P' : 'S',
              distance: 12.3 + i,
              used: i != 3,
            ),
        ],
      }),
      'magnitudes': [
        magnitude(
          'Mw',
          over: {
            'preferred': true,
            'lower_bound': true,
            'bound_reason': 'stress_drop_implausible',
            'warnings': [mismatch, fewStations],
          },
        ),
        magnitude('ML', value: 6.41, over: {'out_of_region': true}),
        magnitude(
          'Mj',
          value: 6.2,
          over: {'out_of_region': true, 'deep_source': true},
        ),
        magnitude('Md', value: 5.9),
        magnitude('Mxx', value: 5.1),
      ],
      'magnitude_diagnostics': [
        diagnostic('Mw*', 'no_response'),
        diagnostic('mb', 'out_of_range', '20°–100°'),
        diagnostic('Mww', 'record_too_short', '1460739500'),
      ],
      'cmt': solution({
        'mw': 6.3,
        'n_sta': 4,
        'band_lo': 0.02,
        'band_hi': 0.05,
        'fits': [fit('TW.NACB'), fit('TW.SSLB')],
      }),
      'wphase': solution(),
      'global_stations': {'block': null, 'suggested': true},
      'measuring': {'stage': 'global_adding', 'done': 3, 'total': 30},
      'message': {
        'key': 'event.exported',
        'args': {
          'format': 'quakeml',
          'path': '/var/mobile/Containers/Data/Documents/events/20240403.xml',
        },
      },
      ...over,
    });
