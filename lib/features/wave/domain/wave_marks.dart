/// Pick markers on the wave rows.
///
/// A pick belongs to a station: it shows on every row of that station, with
/// its label filled on the channel it was made on.
library;

import 'package:quakeneko_pocket/core/engine/frame/qnfr.dart';
import 'package:quakeneko_pocket/core/engine/model/config.dart';
import 'package:quakeneko_pocket/core/engine/model/event.dart';
import 'package:quakeneko_pocket/core/engine/model/monitor.dart';
import 'package:quakeneko_pocket/core/engine/model/nslc.dart';
import 'package:quakeneko_pocket/core/engine/model/pick.dart';
import 'package:quakeneko_pocket/shared/wave/plot_edges.dart';

/// Whose pick it is.
enum MarkOwner {
  /// The current event's.
  current,

  /// Another event's.
  other,

  /// No event's.
  unassociated,
}

/// One pick as the plot shows it.
final class WaveMark {
  /// A marker of the pick [id].
  const WaveMark({
    required this.id,
    required this.nslc,
    required this.phase,
    required this.time,
    required this.owner,
    this.polarity = Polarity.unknown,
    this.weight = 0,
    this.eventId,
    this.number,
    this.method = '',
    this.probability,
  });

  WaveMark._of(PickItem pick, this.owner, Map<String, int> numbers)
    : id = pick.id,
      nslc = pick.nslc,
      phase = pick.phase,
      time = pick.time,
      polarity = pick.polarity,
      weight = pick.weight,
      eventId = pick.eventId,
      number = numbers[pick.eventId],
      method = pick.method,
      probability = pick.probability;

  /// A live pick of the automatic monitor, drawn by the same rules.
  ///
  /// A pick of a monitor event is the current event's, one of no event is
  /// unassociated. The monitor gives no polarity, weight or event number.
  WaveMark.auto(MonitorPickItem pick)
    : this(
        id: pick.id,
        nslc: pick.nslc,
        phase: pick.phase,
        time: pick.time,
        owner: pick.autoId == null ? MarkOwner.unassociated : MarkOwner.current,
        eventId: pick.autoId,
        method: pick.method,
        probability: pick.probability,
      );

  /// The pick's id.
  final String id;

  /// The channel the pick was made on.
  final String nslc;

  /// The engine's text.
  final String phase;

  /// Epoch seconds.
  final double time;

  /// First motion.
  final Polarity polarity;

  /// 0 (best) to 4.
  final int weight;

  /// Whose it is.
  final MarkOwner owner;

  /// Its event.
  final String? eventId;

  /// The display number `#n` of its event; null when it has none.
  final int? number;

  /// How it was made.
  final String method;

  /// The model's, 0 to 1.
  final double? probability;

  /// The same pick somewhere else, while a finger moves it.
  WaveMark at(double time) => WaveMark(
    id: id,
    nslc: nslc,
    phase: phase,
    time: time,
    owner: owner,
    polarity: polarity,
    weight: weight,
    eventId: eventId,
    number: number,
    method: method,
    probability: probability,
  );

  /// `NET.STA`.
  String get station => stationOf(nslc);

  /// `P▲2` for the current event (polarity, weight above 0), `P·2` for a pick
  /// of event #2, `P?` for one of no event.
  String get label => switch (owner) {
    MarkOwner.unassociated => '$phase?',
    MarkOwner.other => number == null ? phase : '$phase·$number',
    MarkOwner.current =>
      '$phase'
          '${polarity == Polarity.unknown ? '' : polarity.glyph}'
          '${weight > 0 ? weight : ''}',
  };

  /// Only P and S markers can be taken hold of.
  bool get canGrab => (phase == 'P' || phase == 'S') && time.isFinite;
}

/// Every marker to draw: the current event's picks, then with
/// [PickDisplay.all] the other events' and the unassociated ones.
List<WaveMark> waveMarks(EventView event, PickDisplay display) {
  final numbers = {for (final item in event.events) item.id: item.number};
  return [
    for (final pick in event.picks)
      WaveMark._of(pick, MarkOwner.current, numbers),
    if (display == PickDisplay.all)
      for (final pick in event.otherPicks)
        WaveMark._of(
          pick,
          pick.eventId == null
              ? MarkOwner.unassociated
              : pick.eventId == event.currentId
              ? MarkOwner.current
              : MarkOwner.other,
          numbers,
        ),
  ];
}

/// How close an automatic pick has to be to a pick of the same phase to be the
/// same arrival, seconds.
const double _sameArrivalS = 0.5;

/// The live monitor's picks that no marker of [shown] stands for already: one
/// of the same id, or of the same station and phase within half a second. With
/// [PickDisplay.current] only those of a monitor event.
List<WaveMark> autoMarks(
  Iterable<MonitorPickItem> picks,
  Iterable<WaveMark> shown,
  PickDisplay display,
) {
  final ids = {for (final mark in shown) mark.id};
  final times = <String, List<double>>{};
  for (final mark in shown) {
    (times['${mark.station} ${mark.phase}'] ??= []).add(mark.time);
  }
  return [
    for (final pick in picks)
      if ((display == PickDisplay.all || pick.autoId != null) &&
          !ids.contains(pick.id) &&
          !(times['${stationOf(pick.nslc)} ${pick.phase}'] ?? const []).any(
            (time) => (time - pick.time).abs() <= _sameArrivalS,
          ))
        WaveMark.auto(pick),
  ];
}

/// Markers by `NET.STA`, so each row finds its station's at once.
Map<String, List<WaveMark>> marksByStation(Iterable<WaveMark> marks) {
  final out = <String, List<WaveMark>>{};
  for (final mark in marks) {
    (out[mark.station] ??= []).add(mark);
  }
  return out;
}

/// The marker a finger at [time] takes: within [reach] on screen, the current
/// event's win over the others, and then the nearest in time.
WaveMark? hitMark(
  Iterable<WaveMark> marks,
  double time, {
  required double pixelsPerSecond,
  required double reach,
}) {
  if (!(pixelsPerSecond > 0) || !time.isFinite) return null;
  final limit = reach / pixelsPerSecond;
  WaveMark? best;
  var bestOwn = false;
  var bestDistance = double.infinity;
  for (final mark in marks) {
    if (!mark.canGrab) continue;
    final distance = (mark.time - time).abs();
    if (distance > limit) continue;
    final own = mark.owner == MarkOwner.current;
    if (own && !bestOwn || own == bestOwn && distance < bestDistance) {
      best = mark;
      bestOwn = own;
      bestDistance = distance;
    }
  }
  return best;
}

/// The pick [id], wherever it is in the workspace.
PickItem? findPick(EventView event, String? id) {
  if (id == null) return null;
  for (final pick in event.picks.followedBy(event.otherPicks)) {
    if (pick.id == id) return pick;
  }
  return null;
}

/// The station's picks and the row's theoretical arrivals inside [edges], in
/// the order they are drawn. Nothing on a row without a time axis.
///
/// Every arrival keeps its `~P` or `~S`, even beside a pick of its phase: a
/// phase mark is never told apart by colour alone. Its label is at the foot of
/// the line and a pick's at the head, so the two never meet.
({List<WaveMark> picks, List<QnfrArrival> arrivals}) marksInView(
  QnfrRow row,
  List<WaveMark> picks,
  PlotEdges edges,
) {
  if (row.mode == QnfrMode.xy || !edges.isValid) {
    return (picks: const [], arrivals: const []);
  }
  bool inside(double time) =>
      time.isFinite && time >= edges.left && time <= edges.right;
  return (
    picks: [
      for (final pick in picks)
        if (inside(pick.time)) pick,
    ],
    arrivals: [
      for (final arrival in row.arrivals)
        if (inside(arrival.time)) arrival,
    ],
  );
}
