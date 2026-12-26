import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/monitor.dart';
import 'package:quakeneko_pocket/core/engine/model/pick.dart';
import 'package:quakeneko_pocket/features/wave/domain/wave_marks.dart';
import 'package:quakeneko_pocket/shared/wave/plot_edges.dart';

import '../../../support/frames.dart';

Map<String, Object?> _item(
  String id,
  String nslc,
  String phase,
  double time,
  String? eventId, {
  int weight = 0,
}) => {
  'id': id,
  'event_id': eventId,
  'nslc': nslc,
  'phase': phase,
  'time': time,
  'uncertainty': null,
  'weight': weight,
  'polarity': 'unknown',
  'source': 'Automatic',
  'method': 'auto',
  'probability': 0.8,
};

/// Event e1 current (#1), e2 (#2) and e3 (#3) in the workspace, and two picks
/// of no event.
EventView _workspace() => EventView.fromJson({
  'current_id': 'e1',
  'picks': [_item('a', 'TW.NACB..BHZ', 'P', 100, 'e1', weight: 2)],
  'other_picks': [
    _item('b', 'TW.NACB..BHN', 'P', 140, 'e2'),
    _item('c', 'TW.NACB..BHZ', 'P', 180, 'e3'),
    _item('d', 'TW.NACB..BHZ', 'P', 100.3, null),
    _item('e', 'TW.SSLB..BHZ', 'S', 120, null),
  ],
  'events': [
    for (final (index, id) in ['e1', 'e2', 'e3'].indexed)
      {'id': id, 'number': index + 1},
  ],
});

WaveMark _mark(
  String phase, {
  Polarity polarity = Polarity.unknown,
  int weight = 0,
  MarkOwner owner = MarkOwner.current,
  int? number,
  double time = 0,
  String nslc = 'TW.NACB..BHZ',
}) => WaveMark(
  id: phase,
  nslc: nslc,
  phase: phase,
  time: time,
  owner: owner,
  polarity: polarity,
  weight: weight,
  number: number,
);

MonitorPickItem _auto(
  String id,
  String phase,
  double time, {
  String? autoId,
  String nslc = 'TW.NACB..BHN',
}) => MonitorPickItem.fromJson({
  'id': id,
  'nslc': nslc,
  'phase': phase,
  'time': time,
  'probability': 0.81,
  'method': 'auto',
  'auto_id': autoId,
});

void main() {
  group('the markers', () {
    test('are the current event, then the others with their number', () {
      expect(
        [
          for (final mark in waveMarks(_workspace(), PickDisplay.all))
            (mark.id, mark.owner, mark.number, mark.station),
        ],
        [
          ('a', MarkOwner.current, 1, 'TW.NACB'),
          ('b', MarkOwner.other, 2, 'TW.NACB'),
          ('c', MarkOwner.other, 3, 'TW.NACB'),
          ('d', MarkOwner.unassociated, null, 'TW.NACB'),
          ('e', MarkOwner.unassociated, null, 'TW.SSLB'),
        ],
      );
    });

    test('are the current event alone when the display says so', () {
      final marks = waveMarks(_workspace(), PickDisplay.current);
      expect(marks.map((mark) => mark.id), ['a']);
      expect(waveMarks(EventView.empty, PickDisplay.all), isEmpty);
    });

    test('are found by station', () {
      final by = marksByStation(waveMarks(_workspace(), PickDisplay.all));
      expect(by.keys, ['TW.NACB', 'TW.SSLB']);
      expect(by['TW.NACB']!.map((mark) => mark.id), ['a', 'b', 'c', 'd']);
    });

    test('say whose they are', () {
      expect(
        waveMarks(_workspace(), PickDisplay.all).map((mark) => mark.label),
        ['P2', 'P·2', 'P·3', 'P?', 'S?'],
      );
      expect(_mark('S', polarity: Polarity.down).label, 'S▼');
      expect(_mark('P', polarity: Polarity.up).label, 'P▲');
      expect(_mark('P', polarity: Polarity.down, weight: 2).label, 'P▼2');
      expect(_mark('S', weight: 1).label, 'S1');
      expect(
        _mark(
          'P',
          polarity: Polarity.up,
          weight: 3,
          owner: MarkOwner.other,
        ).label,
        'P',
      );
    });
  });

  group('the marker a finger takes', () {
    final nacb = marksByStation(
      waveMarks(_workspace(), PickDisplay.all),
    )['TW.NACB']!;
    String? hit(double time, {double scale = 10, List<WaveMark>? marks}) =>
        hitMark(marks ?? nacb, time, pixelsPerSecond: scale, reach: 8)?.id;

    test('is the current event over a nearer one of another owner', () {
      // 10 px per second: a at 100 is the current event's, d at 100.3 nobody's.
      expect(hit(100.3), 'a');
      expect(hit(100.25), 'a');
      expect(hit(100.3, marks: nacb.reversed.toList()), 'a');
    });

    test('is the nearest of the others when no current one is close', () {
      expect(hit(140.5), 'b');
      expect(hit(179.4), 'c');
      expect(hit(180.79), 'c');
      expect(hit(180.81), isNull);
    });

    test('is none out of reach, without a scale, or of another phase', () {
      expect(hit(120), isNull);
      expect(hit(100, scale: 0), isNull);
      expect(hit(double.nan), isNull);
      expect(hit(300, marks: [_mark('Pn', time: 300)]), isNull);
      expect(hit(100, marks: const []), isNull);
    });
  });

  test('a pick is found wherever it is in the workspace', () {
    final event = _workspace();
    expect(findPick(event, 'a')?.eventId, 'e1');
    expect(findPick(event, 'd')?.eventId, isNull);
    expect(findPick(event, 'd'), isNotNull);
    expect(findPick(event, 'zz'), isNull);
    expect(findPick(event, null), isNull);
  });

  group('an automatic pick', () {
    test('of a monitor event looks like one of the current event', () {
      final mark = WaveMark.auto(_auto('m1', 'S', 42.5, autoId: 'qn-a'));
      expect(mark.owner, MarkOwner.current);
      expect(mark.eventId, 'qn-a');
      expect(mark.station, 'TW.NACB');
      expect(mark.probability, 0.81);
      expect(mark.label, 'S');
    });

    test('of no event is unassociated', () {
      final mark = WaveMark.auto(_auto('m1', 'S', 42.5));
      expect(mark.owner, MarkOwner.unassociated);
      expect(mark.label, 'S?');
    });

    test('is left out when a marker stands for it already', () {
      final shown = waveMarks(_workspace(), PickDisplay.all);
      final marks = autoMarks(
        [
          _auto('a', 'S', 500),
          _auto('near', 'P', 100.4),
          _auto('far', 'P', 101),
          _auto('phase', 'S', 100),
          _auto('station', 'P', 100, nslc: 'TW.YULB..BHZ'),
        ],
        shown,
        PickDisplay.all,
      );
      expect(marks.map((mark) => mark.id), ['far', 'phase', 'station']);
    });
  });

  test('an automatic pick of no event is hidden with the others', () {
    final picks = [_auto('own', 'P', 1, autoId: 'qn-a'), _auto('none', 'P', 2)];
    List<String> shown(PickDisplay display) => [
      for (final mark in autoMarks(picks, const [], display)) mark.id,
    ];
    expect(shown(PickDisplay.all), ['own', 'none']);
    expect(shown(PickDisplay.current), ['own']);
  });

  test('a row shows what is in the window, and every arrival', () {
    final row = frameRow(
      'TW.NACB..BHZ',
      arrivals: const [
        QnfrArrival(phase: 'S', time: 1000),
        QnfrArrival(phase: 'P', time: 1050.5),
        QnfrArrival(phase: 'P', time: 1099.5),
        QnfrArrival(phase: 'S', time: 1200),
      ],
    );
    final picks = [
      _mark('P', time: 1050),
      _mark('S', time: 990, nslc: 'TW.NACB..BHE'),
      _mark('P', time: 1100, nslc: 'TW.NACB..BHN'),
    ];
    final shown = marksInView(row, picks, const PlotEdges(1000, 100));
    expect(shown.picks.map((mark) => mark.time), [1050, 1100]);
    expect(shown.arrivals.map((arrival) => arrival.time), [
      1000,
      1050.5,
      1099.5,
    ]);
    expect(marksInView(row, picks, PlotEdges.none).picks, isEmpty);
    final spectra = frameRow('TW.NACB..BHZ', mode: QnfrMode.xy);
    expect(
      marksInView(spectra, picks, const PlotEdges(1000, 100)).picks,
      isEmpty,
    );
  });
}
