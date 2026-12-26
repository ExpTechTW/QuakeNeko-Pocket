import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/engine/model/catalog.dart';
import 'package:quakeneko_pocket/core/engine/model/history.dart';
import 'package:quakeneko_pocket/core/workspace/review.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';

const double t = 1709164800.25;

const auto = ReviewRef(
  kind: ReviewKind.auto,
  id: 'qn-a',
  time: t,
  stations: ['TW.NACB'],
);
const saved = ReviewRef(
  kind: ReviewKind.saved,
  id: '20240229T000000Z_qn-a.json',
  time: t,
  stations: ['TW.NACB'],
);
const catalog = ReviewRef(kind: ReviewKind.catalog, id: 'us7000abcd', time: t);

const picks = [
  (nslc: 'TW.SSLB..HHZ', time: t + 9),
  (nslc: 'TW.NACB..BHZ', time: t + 5),
  (nslc: 'TW.NACB..BHN', time: t + 7),
  (nslc: 'TW.YULB.00.HHZ', time: t + 12),
];
const stations = ['TW.SSLB', 'TW.NACB', 'TW.YULB'];

void main() {
  test('each pick gives its station once, and only a station', () {
    expect(pickStations([for (final pick in picks) pick.nslc]), stations);
    expect(pickStations(['NACB', '', ' TW.HUAL..HHZ ']), ['TW.HUAL']);
  });

  test('the review window is 30 s before to 150 s after the origin', () {
    expect(reviewWindow(0), (t0: -30, t1: 150));
  });

  group('the reference of an event', () {
    const quake = (id: 'us7000abcd', time: t - 1);

    test('is the automatic event with its origin time and stations', () {
      final ref = reviewRefOf(autoId: 'qn-a', originTime: t, picks: picks);
      expect(
        ref,
        const ReviewRef(
          kind: ReviewKind.auto,
          id: 'qn-a',
          time: t,
          stations: stations,
        ),
      );
    });

    test('is the catalogue earthquake at its own time', () {
      expect(
        reviewRefOf(reference: quake),
        const ReviewRef(
          kind: ReviewKind.catalog,
          id: 'us7000abcd',
          time: t - 1,
        ),
      );
    });

    test('is the saved file first: it holds the edits', () {
      final ref = reviewRefOf(
        path: 'a.json',
        autoId: 'qn-a',
        reference: quake,
        originTime: t,
      );
      expect(ref?.kind, ReviewKind.saved);
      expect(ref?.id, 'a.json');
      expect(ref?.time, t);
    });

    test('falls back to the earliest pick, or is none', () {
      expect(reviewRefOf(path: 'x.json', picks: picks)?.time, t + 5);
      expect(reviewRefOf(path: 'x.json')?.time, isNull);
      expect(reviewRefOf(picks: picks), isNull);
    });
  });

  test('the query shows the scope as fetched, on the event stations', () {
    final query = ScopeQuery.of(auto, archiveId: 'es')!;
    expect((query.t0, query.t1), (t - 30, t + 150));
    expect((query.start, query.span), ((t - 30).floorToDouble(), 180));
    expect(query.keys, ['es|TW.NACB']);
    // Without an archive or stations the user's own selection is fetched.
    expect(ScopeQuery.of(auto)?.keys, isNull);
    expect(ScopeQuery.of(catalog, archiveId: 'es')?.keys, isNull);
    expect(
      ScopeQuery.of(const ReviewRef(kind: ReviewKind.saved, id: 'a.json')),
      isNull,
    );
  });

  group('loading', () {
    late List<OpenAction> opened;
    late ReviewLoader loader;
    var fetches = 0;

    setUp(() {
      opened = [];
      fetches = 0;
      loader = ReviewLoader(open: opened.add);
    });

    ScopeFetch fetch() =>
        (t0: t - 30, t1: t + 150, run: () async => fetches += 1);
    void history(HistoryState state, {double later = 0}) => loader.onHistory(
      HistoryView(state: state, t0: t - 30 + later, t1: t + 150 + later),
    );

    test('opens an automatic event once its data has landed', () async {
      await loader.load(auto, fetch());
      expect(fetches, 1);
      history(HistoryState.loading);
      expect(opened, isEmpty);
      history(HistoryState.ready);
      expect(opened, const [OpenAction.autoEvent('qn-a')]);
      history(HistoryState.loading);
      history(HistoryState.ready);
      expect(opened, hasLength(1));
    });

    test('a saved event by its file, a catalogue one not at all', () async {
      await loader.load(catalog, fetch());
      history(HistoryState.loading);
      history(HistoryState.ready);
      expect(fetches, 1);
      expect(opened, isEmpty);
      await loader.load(saved, fetch());
      history(HistoryState.loading);
      history(HistoryState.ready);
      expect(opened, [OpenAction.savedEvent(saved.id)]);
    });

    test('opens without waveforms when the fetch fails', () async {
      await loader.load(auto, fetch());
      history(HistoryState.loading);
      history(HistoryState.error);
      expect(opened, hasLength(1));
      // Refused before it started: an error without loading.
      await loader.load(auto, fetch());
      history(HistoryState.error);
      expect(opened, hasLength(2));
    });

    test('opens, and passes the refusal on, when it cannot start', () async {
      await expectLater(
        loader.load(auto, (
          t0: 0,
          t1: 1,
          run: () async => throw StateError('not an enabled source'),
        )),
        throwsStateError,
      );
      expect(opened, hasLength(1));
    });

    test('opens at once without a fetch', () async {
      await loader.load(auto);
      await loader.load(catalog);
      expect(opened, const [OpenAction.autoEvent('qn-a')]);
    });

    test('an answer without its loading is an old one', () async {
      history(HistoryState.loading);
      history(HistoryState.ready);
      await loader.load(auto, fetch());
      history(HistoryState.ready);
      expect(opened, isEmpty);
      history(HistoryState.loading);
      history(HistoryState.ready);
      expect(opened, hasLength(1));
    });

    test('an earlier fetch still starting is ignored', () async {
      await loader.load(auto, fetch());
      history(HistoryState.loading, later: 600);
      history(HistoryState.loading);
      history(HistoryState.ready);
      expect(opened, hasLength(1));
    });

    test('a later fetch or hand-off drops the open', () async {
      await loader.load(auto, fetch());
      history(HistoryState.loading);
      history(HistoryState.loading, later: 600);
      history(HistoryState.ready);
      expect(opened, isEmpty);

      await loader.load(auto, fetch());
      await loader.load(saved, fetch());
      history(HistoryState.loading);
      history(HistoryState.ready);
      expect(opened, [OpenAction.savedEvent(saved.id)]);
    });
  });

  group('the desk', () {
    final quake = CatalogItem(
      id: catalog.id,
      time: t - 1,
      lat: 23.5,
      lon: 121.4,
      depthKm: 12,
      magnitude: 4.2,
      magType: 'mb',
      place: 'Hualien',
    );

    test('its opening event is the first hand-off', () {
      final empty = ReviewDesk(source: DeskSource.file);
      expect(empty.source, DeskSource.file);
      expect(empty.request, isNull);
      final opened = ReviewDesk(source: DeskSource.file, event: catalog);
      expect(opened.source, DeskSource.history);
      expect(opened.request, (seq: 1, ref: catalog));
      expect(opened.reference, (id: catalog.id, time: t, origin: null));
      expect(ReviewDesk(event: auto).reference, isNull);
    });

    test('keeps a hand-off until it is loaded', () {
      final desk = ReviewDesk(source: DeskSource.file);
      var calls = 0;
      desk
        ..addListener(() => calls += 1)
        ..handOver(auto);
      expect(desk.source, DeskSource.history);
      desk.handOver(auto);
      expect(desk.request, (seq: 2, ref: auto));
      desk.done(1);
      expect(desk.request?.seq, 2);
      desk.done(2);
      expect(desk.request, isNull);
      expect(calls, 3);
    });

    test('holds a catalogue time, the scope and the opening fetch', () {
      final desk = ReviewDesk()
        ..setPickTime(t, t + 300)
        ..setPickTime(t + 60, t + 360);
      expect(desk.pickTime, (seq: 2, t0: t + 60, t1: t + 360));
      desk.pickTimeDone(1);
      expect(desk.pickTime, isNotNull);
      desk.pickTimeDone(2);
      expect(desk.pickTime, isNull);
      const scope = DeskQueryScope(t0: t, t1: t + 600, stations: 3);
      desk
        ..setScope(scope)
        ..rangeFetched();
      expect(desk.scope, same(scope));
      expect(desk.rangeDone, isTrue);
      var calls = 0;
      desk
        ..addListener(() => calls += 1)
        ..setScope(scope)
        ..rangeFetched()
        ..setSource(DeskSource.history);
      expect(calls, 0);
    });

    test('a hand-off ends the query of the last one', () {
      final desk = ReviewDesk()..handOver(auto);
      final query = ScopeQuery.of(auto, archiveId: 'es');
      desk.setQuery(query);
      expect(desk.query, same(query));
      desk.handOver(saved);
      expect(desk.query, isNull);
    });

    test('takes the earthquake from the catalogue once it is listed', () {
      final desk = ReviewDesk()
        ..handOver(catalog)
        ..resolveReference(quake.copyWith(id: 'other'));
      expect(desk.reference?.origin, isNull);
      desk.resolveReference(quake);
      expect(desk.reference?.origin, quake);
      desk.handOver(catalog);
      expect(desk.reference?.origin, quake);
      desk.handOver(auto);
      expect(desk.reference, isNull);
    });

    test('drops the earthquake for a query over another window', () {
      final desk = ReviewDesk()
        ..handOver(catalog)
        ..resolveReference(quake)
        ..setScope(
          DeskEventScope(
            kind: ReviewKind.catalog,
            id: catalog.id,
            t0: t - 30,
            t1: t + 150,
            stations: 1,
          ),
        )
        ..setScope(const DeskQueryScope(t0: t - 600, t1: t + 600, stations: 2))
        ..setScope(const DeskFileScope());
      expect(desk.reference?.origin, quake);
      desk.setScope(
        const DeskQueryScope(t0: t + 3600, t1: t + 4200, stations: 2),
      );
      expect(desk.reference, isNull);
    });
  });
}
