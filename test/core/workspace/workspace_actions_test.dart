import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/workspace/nslc_key.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';
import 'package:quakeneko_pocket/core/workspace/wave_filter.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_actions.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';

const double now = 1800000000;

final WorkspaceState base = WorkspaceState.monitor();

WorkspaceState withRows(List<String> nslcs) =>
    base.copyWith(rows: [for (final nslc in nslcs) WaveRow(nslc)]);

WorkspaceState fixed(double t0, double t1) =>
    base.copyWith(window: FixedWindow(t0, t1));

List<String> keys(WorkspaceState state) => [
  for (final row in state.rows) row.nslc,
];

List<RowKind> kinds(WorkspaceState state) => [
  for (final row in state.rows) row.kind,
];

void main() {
  group('defaults', () {
    test('start with the eight broadband verticals, live, unfiltered', () {
      expect(keys(base), [
        'TW.KMNB..BHZ',
        'TW.NACB..BHZ',
        'TW.SSLB..BHZ',
        'TW.TPUB..BHZ',
        'TW.TWGB..BHZ',
        'TW.YHNB..BHZ',
        'TW.YULB..BHZ',
        'IU.TATO.00.BHZ',
      ]);
      expect(base.window, const LiveWindow(600));
      expect(base.filter, WaveFilter.none);
      expect(base.modal, isNull);
      expect(base.left.collapsed, isFalse);
    });

    test('a phone starts with both panels folded', () {
      final phone = WorkspaceState.monitor(folded: true);
      expect(phone.left.collapsed, isTrue);
      expect(phone.eventPanel.collapsed, isTrue);
      expect(phone.rows, base.rows);
    });

    test('the desk opens on the history query, empty, inspector folded', () {
      final desk = WorkspaceState.desk();
      expect(desk.rows, isEmpty);
      expect(desk.left, const LeftState(tab: LeftTab.data, collapsed: false));
      expect(desk.eventPanel.collapsed, isTrue);
      expect(desk.eventPanel.tab, RightTab.event);
      expect(desk.eventPanel.open.contains(EventSection.events), isFalse);
      expect(desk.eventPanel.open.contains(EventSection.picks), isTrue);
    });

    test('channel keys parse, with empty and -- locations', () {
      expect(parseNslcKey('TW.NACB..BHZ'), (
        net: 'TW',
        sta: 'NACB',
        loc: '',
        cha: 'BHZ',
      ));
      expect(parseNslcKey('TW.NACB.--.BHZ')?.loc, '');
      expect(parseNslcKey('TW.NACB.BHZ'), isNull);
      expect(parseNslcKey('TW..00.BHZ'), isNull);
      expect(canonicalNslcKey(' TW.NACB.--.BHZ '), 'TW.NACB..BHZ');
      expect(stationOfKey('IU.TATO.00.BHN'), 'IU.TATO');
    });
  });

  group('rows', () {
    test('add skips channels already shown and keeps order', () {
      final next = withRows(['A.B..Z'])
          .addRows(['A.B..Z', 'A.C..Z', 'A.C..Z', 'A.D..Z']);
      expect(keys(next), ['A.B..Z', 'A.C..Z', 'A.D..Z']);
      expect(next.addRows(['A.C..Z']), same(next));
    });

    test('add groups the components of a station in Z, N, E order', () {
      var state = withRows(['TW.KMNB..BHZ', 'TW.NACB..BHZ', 'TW.SSLB..BHZ'])
          .addRows(['TW.NACB..BHE']);
      expect(keys(state), [
        'TW.KMNB..BHZ',
        'TW.NACB..BHZ',
        'TW.NACB..BHE',
        'TW.SSLB..BHZ',
      ]);
      state = state.addRows(['TW.NACB..BHN']).addRows([
        'IU.TATO.00.BH2',
        'IU.TATO.00.BH1',
        'IU.TATO.00.BHZ',
      ]);
      expect(keys(state), [
        'TW.KMNB..BHZ',
        'TW.NACB..BHZ',
        'TW.NACB..BHN',
        'TW.NACB..BHE',
        'TW.SSLB..BHZ',
        'IU.TATO.00.BHZ',
        'IU.TATO.00.BH1',
        'IU.TATO.00.BH2',
      ]);
    });

    test('add uses the given kind, or the one the rows share', () {
      final next = withRows([]).addRows(['A.B..Z'], kind: RowKind.spectrogram);
      expect(kinds(next.addRows(['A.C..Z'])), [
        RowKind.spectrogram,
        RowKind.spectrogram,
      ]);
    });

    test('remove drops the selection and anchor, and keeps the pick', () {
      final next = withRows(['A.B..Z', 'A.C..Z', 'A.D..Z'])
          .select('A.C..Z')
          .setSelectedPick('p3')
          .removeRows(['A.C..Z']);
      expect(keys(next), ['A.B..Z', 'A.D..Z']);
      expect(next.selection, isEmpty);
      expect(next.anchor, isNull);
      expect(next.selectedPick, 'p3');
      expect(next.removeRows(['X.Y..Z']), same(next));
    });

    test('toggle removes when all are shown, else adds the missing', () {
      final state = withRows(['A.B..Z']);
      final added = state.toggleRows(['A.B..Z', 'A.B..N']);
      expect(keys(added), ['A.B..Z', 'A.B..N']);
      expect(added.toggleRows(['A.B..Z', 'A.B..N']).rows, isEmpty);
      expect(state.toggleRows([]), same(state));
    });

    test('move stops at the ends and keeps the selection in row order', () {
      final moved = withRows(['A.A..Z', 'A.B..Z', 'A.C..Z'])
          .select('A.A..Z')
          .select('A.C..Z', SelectMode.toggle)
          .moveRow('A.C..Z', -2);
      expect(keys(moved), ['A.C..Z', 'A.A..Z', 'A.B..Z']);
      expect(moved.selection, ['A.C..Z', 'A.A..Z']);
      expect(moved.moveRow('A.C..Z', -1), same(moved));
      expect(moved.moveRow('X.X..Z', 1), same(moved));
    });

    test('reorder places a row anywhere and clamps', () {
      final down = withRows(['A.A..Z', 'A.B..Z', 'A.C..Z', 'A.D..Z'])
          .select('A.A..Z')
          .select('A.D..Z', SelectMode.toggle)
          .reorderRow('A.A..Z', 2);
      expect(keys(down), ['A.B..Z', 'A.C..Z', 'A.A..Z', 'A.D..Z']);
      expect(down.selection, ['A.A..Z', 'A.D..Z']);
      final top = down.reorderRow('A.D..Z', -5);
      expect(keys(top), ['A.D..Z', 'A.B..Z', 'A.C..Z', 'A.A..Z']);
      expect(top.selection, ['A.D..Z', 'A.A..Z']);
      expect(top.reorderRow('A.D..Z', 0), same(top));
    });

    test('kinds change for the named rows, or for all', () {
      final one = withRows(['A.B..Z', 'A.C..Z'])
          .setKind(['A.C..Z'], RowKind.spectra);
      expect(kinds(one), [RowKind.wave, RowKind.spectra]);
      expect(one.setKind(['A.C..Z'], RowKind.spectra), same(one));
      final all = one.setAllKind(RowKind.spectrogram);
      expect(kinds(all), [RowKind.spectrogram, RowKind.spectrogram]);
      expect(all.setAllKind(RowKind.spectrogram), same(all));
    });

    test('a preset replaces the rows in its own order and one view', () {
      final state = withRows(['A.B..Z', 'A.C..Z'])
          .setAllKind(RowKind.spectrogram)
          .select('A.C..Z')
          .replaceRows(['A.D..Z', 'A.C..Z', 'A.D..Z']);
      expect(keys(state), ['A.D..Z', 'A.C..Z']);
      expect(kinds(state).toSet(), {RowKind.spectrogram});
      expect(state.selection, ['A.C..Z']);
      expect(state.replaceRows(['A.D..Z', 'A.C..Z']), same(state));
    });

    test('loaded data shows its verticals over its range, history cleared', () {
      final state = WorkspaceState.desk(folded: true)
          .setWindow(const FixedWindow(0, 10), push: true)
          .showLoaded(
            ['TW.A..BHE', 'TW.A..BHZ', 'TW.B..HHZ'],
            t0: 100,
            t1: 400,
          );
      expect(keys(state), ['TW.A..BHZ', 'TW.B..HHZ']);
      expect(state.selection, ['TW.A..BHZ']);
      expect(state.window, const FixedWindow(100, 400));
      expect(state.history, isEmpty);
      expect(state.left.collapsed, isFalse);
      final horizontal = state.showLoaded(['TW.A..BHE', 'TW.A..BHN']);
      expect(keys(horizontal), ['TW.A..BHN', 'TW.A..BHE']);
      expect(horizontal.window, const FixedWindow(100, 400));
    });
  });

  group('selection', () {
    const rows = ['A.A..Z', 'A.B..Z', 'A.C..Z', 'A.D..Z'];

    test('only, toggle and range', () {
      var state = withRows(rows).select('A.B..Z');
      expect(state.selection, ['A.B..Z']);
      state = state.select('A.D..Z', SelectMode.toggle);
      expect(state.selection, ['A.B..Z', 'A.D..Z']);
      state = state.select('A.B..Z', SelectMode.toggle);
      expect(state.selection, ['A.D..Z']);
      state = state.select('A.A..Z', SelectMode.range);
      expect(state.selection, ['A.A..Z', 'A.B..Z']);
      expect(state.anchor, 'A.B..Z');
      state = state.select('A.D..Z', SelectMode.range);
      expect(state.selection, ['A.B..Z', 'A.C..Z', 'A.D..Z']);
    });

    test('a range without an anchor selects just the row', () {
      final state = withRows(rows).select('A.C..Z', SelectMode.range);
      expect(state.selection, ['A.C..Z']);
      expect(state.anchor, 'A.C..Z');
    });

    test('unknown rows and repeats change nothing', () {
      final state = withRows(rows).select('A.B..Z');
      expect(state.select('X.X..Z'), same(state));
      expect(state.select('A.B..Z'), same(state));
    });

    test('all, clear, previous and next', () {
      final none = withRows(rows);
      expect(none.selectNext().selection, ['A.A..Z']);
      expect(none.selectPrev().selection, ['A.D..Z']);
      final state = none.select('A.B..Z');
      expect(state.selectNext().selection, ['A.C..Z']);
      expect(state.selectPrev().selection, ['A.A..Z']);
      final last = state.select('A.D..Z');
      expect(last.selectNext(), same(last));
      expect(state.selectAll().selection, rows);
      expect(state.selectAll().clearSelection().selection, isEmpty);
      final empty = withRows([]);
      expect(empty.selectNext(), same(empty));
    });
  });

  group('window', () {
    test('setWindow pushes only when asked and clamps to now', () {
      final pushed = base.setWindow(
        const FixedWindow(now - 50, now + 50),
        push: true,
        now: now,
      );
      expect(pushed.window, const FixedWindow(now - 100, now));
      expect(pushed.history, [base.window]);
      expect(base.setWindow(const FixedWindow(0, 10)).history, isEmpty);
      expect(base.setWindow(const FixedWindow(10, 10)), same(base));
      expect(base.setWindow(const LiveWindow(600)), same(base));
    });

    test('history keeps the last 50 windows and back pops them', () {
      var state = base;
      for (var i = 0; i < 60; i += 1) {
        state = state.setWindow(FixedWindow(i * 1.0, i + 10.0), push: true);
      }
      expect(state.history, hasLength(historyMax));
      expect(state.history.last, const FixedWindow(58, 68));
      final back = state.back();
      expect(back.window, const FixedWindow(58, 68));
      expect(back.history, hasLength(historyMax - 1));
      expect(base.back(), same(base));
    });

    test('goLive keeps the span and pushes the fixed window', () {
      final state = fixed(now - 700, now - 100);
      final next = state.goLive();
      expect(next.window, const LiveWindow(600));
      expect(next.history, [state.window]);
      expect(next.back().window, state.window);
      expect(base.goLive(), same(base));
    });

    test('pan: live cannot go later, earlier fixes the window', () {
      expect(base.pan(0.2, now), same(base));
      expect(base.pan(-0.2, double.nan), same(base));
      final next = base.pan(-0.2, now);
      expect(next.window, const FixedWindow(now - 720, now - 120));
      expect(next.history, [base.window]);
    });

    test('pan never ends after now', () {
      expect(
        fixed(now - 150, now - 50).pan(1, now).window,
        const FixedWindow(now - 100, now),
      );
      final atNow = fixed(now - 100, now);
      expect(atNow.pan(0.2, now), same(atNow));
    });

    test('zoom keeps live live and a fixed window around its middle', () {
      expect(base.zoom(0.5, now).window, const LiveWindow(300));
      expect(
        fixed(now - 1000, now - 800).zoom(0.5, now).window,
        const FixedWindow(now - 950, now - 850),
      );
      final out = fixed(now - 100, now).zoom(2, now);
      expect(out.window, const FixedWindow(now - 200, now));
      expect(out.history, hasLength(1));
    });

    test('zoom clamps the span', () {
      final tiny = base.copyWith(window: const LiveWindow(0.5));
      expect(tiny.zoom(0.5, now), same(tiny));
      expect(base.zoom(100000, now).window, const LiveWindow(maxSpanS));
    });

    test('boxZoom orders the edges, ignores short boxes, clamps to now', () {
      final next = base.boxZoom(now - 10, now - 40, now);
      expect(next.window, const FixedWindow(now - 40, now - 10));
      expect(next.history, [base.window]);
      expect(base.boxZoom(now - 10, now - 10.2, now), same(base));
      expect(
        base.boxZoom(now - 5, now + 5, now).window,
        const FixedWindow(now - 10, now),
      );
    });

    test('goTo keeps the span and places the time', () {
      expect(
        base.goTo(now - 1000, now).window,
        const FixedWindow(now - 1300, now - 700),
      );
      expect(
        base.goTo(now - 1000, now, at: 0.25).window,
        const FixedWindow(now - 1150, now - 550),
      );
      expect(base.goTo(now, now).window, const FixedWindow(now - 600, now));
    });

    test('a span from the menu keeps live live, else keeps the middle', () {
      final live = base.setSpan(60, now);
      expect(live.window, const LiveWindow(60));
      expect(live.history, [base.window]);
      expect(
        fixed(now - 1000, now - 800).setSpan(60, now).window,
        const FixedWindow(now - 930, now - 870),
      );
      expect(
        fixed(now - 100, now).setSpan(300, now).window,
        const FixedWindow(now - 300, now),
      );
    });

    test('a live window ends at now', () {
      expect(base.window.edges(now), (t0: now - 600, t1: now));
    });
  });

  group('filter', () {
    const band = WaveFilter.bandpass(2, 8);

    test('set remembers the last filter that was on', () {
      final state = base.setFilter(band);
      expect(state.filter, band);
      expect(state.lastFilter, band);
      final off = state.setFilter(WaveFilter.none);
      expect(off.lastFilter, band);
      expect(off.setFilter(WaveFilter.none), same(off));
    });

    test('toggle goes between none and the last filter', () {
      final off = base.setFilter(band).toggleFilter();
      expect(off.filter, WaveFilter.none);
      expect(off.toggleFilter().filter, band);
      expect(base.toggleFilter().filter, WaveFilter.defaultLast);
    });
  });

  group('panels', () {
    test('setters return the same state when nothing changes', () {
      expect(
        base.setLeft(tab: LeftTab.channels).left,
        const LeftState(tab: LeftTab.channels, collapsed: false),
      );
      final panel = base.setEventPanel(open: {EventSection.locate: false});
      expect(
        panel.eventPanel.open,
        {...EventSection.values}..remove(EventSection.locate),
      );
      expect(
        panel.setEventPanel(open: {EventSection.locate: false}),
        same(panel),
      );
      expect(
        base.updateHeli((heli) => heli.copyWith(follow: false)).heli.follow,
        isFalse,
      );
      expect(base.updateHeli((heli) => heli), same(base));
      expect(base.setArmed(null), same(base));
      expect(base.setArmed(Phase.p).armed, Phase.p);
      final legend = base.setMapLegend(locate: true);
      expect(legend.mapLegend, const MapLegendState(locate: true));
      expect(legend.setMapLegend(locate: true), same(legend));
    });

    test('the cursor compares by value, the selected pick by id', () {
      final state = base.setCursor(const Cursor(t: 5, nslc: 'A.B..Z'));
      expect(state.setCursor(const Cursor(t: 5, nslc: 'A.B..Z')), same(state));
      expect(state.setCursor(null).cursor, isNull);
      final picked = state.setSelectedPick('p7');
      expect(picked.setSelectedPick('p7'), same(picked));
      expect(picked.setSelectedPick(null).selectedPick, isNull);
    });

    test('side widths are whole pixels within their limits', () {
      expect(base.setLeftWidth(320), same(base));
      expect(base.setRightWidth(340), same(base));
      expect(base.setLeftWidth(455.4).leftWidth, 455);
      expect(base.setLeftWidth(10).leftWidth, leftWidthLimits.min);
      expect(base.setLeftWidth(9999).leftWidth, leftWidthLimits.max);
      expect(base.setLeftWidth(double.nan).leftWidth, 320);
      expect(base.setRightWidth(612).rightWidth, 612);
      expect(base.setRightWidth(0).rightWidth, rightWidthLimits.min);
      expect(base.setRightWidth(721).rightWidth, rightWidthLimits.max);
      expect(clampSideWidth(300.5, leftWidthLimits), 301);
    });
  });

  group('modals', () {
    const details = WorkspaceModal.channelDetails(
      nslc: 'TW.NACB..BHZ',
      t0: 10,
      t1: 70,
    );

    test('one at a time: an open one is neither covered nor replaced', () {
      final shown = base.openModal(details);
      expect(shown.modal, details);
      expect(shown.openModal(const WorkspaceModal.shareReport()), same(shown));
      expect(shown.closeModal().modal, isNull);
      expect(base.closeModal(), same(base));
    });

    test('response files are asked about now, or once the modal closes', () {
      final asked = base.askResponses(['/r/a.xml', '/r/a.xml', '']);
      expect(asked.modal, const WorkspaceModal.responseImport(['/r/a.xml']));
      expect(base.askResponses(['']).modal, isNull);

      final queued = asked.askResponses(['/r/a.xml', '/r/b.xml']);
      expect(queued.modal, asked.modal);
      expect(queued.pendingResponses, ['/r/b.xml']);
      expect(queued.askResponses(['/r/b.xml']), same(queued));
      final next = queued.closeModal();
      expect(next.modal, const WorkspaceModal.responseImport(['/r/b.xml']));
      expect(next.pendingResponses, isEmpty);
      expect(next.closeModal().modal, isNull);

      final waiting = base.openModal(details).askResponses(['/r/c.xml']);
      expect(waiting.modal, details);
      expect(
        waiting.closeModal().modal,
        const WorkspaceModal.responseImport(['/r/c.xml']),
      );
    });

    test('open and confirm actions are engine commands', () {
      expect(
        const ConfirmAction.removeEvent(id: 'e2', keepPicks: true).toCommand(),
        {'type': 'remove_event', 'id': 'e2', 'keep_picks': true},
      );
      expect(const ConfirmAction.clearWorkspace().toCommand(), {
        'type': 'clear_workspace',
      });
      expect(const OpenAction.newEvent().toCommand(), {'type': 'new_event'});
      expect(const OpenAction.catalogEvent('us1').toCommand(), {
        'type': 'load_catalog_event',
        'id': 'us1',
      });
      expect(const OpenAction.savedEvent('/x/a.json').toCommand(), {
        'type': 'open_event',
        'path': '/x/a.json',
      });
      expect(const OpenAction.autoEvent('qn2026a').toCommand(), {
        'type': 'open_auto_event',
        'id': 'qn2026a',
      });
    });
  });

  group('one-shot requests', () {
    test('showOnMap opens the map tab and flies there', () {
      final map = base
          .setLeft(tab: LeftTab.channels, collapsed: true)
          .showOnMap((lat: 24, lon: 121));
      expect(map.left, const LeftState(tab: LeftTab.map, collapsed: false));
      expect(map.mapFocus, const MapFocus.point(lat: 24, lon: 121, seq: 1));
      expect(map.showOnMap((lat: 24, lon: 121)).mapFocus?.seq, 2);
    });

    test('focusMap leaves the open tab alone', () {
      final channels = base.setLeft(tab: LeftTab.channels);
      final focused = channels.focusMap((lat: 24.5, lon: 121.3));
      expect(focused.left, channels.left);
      expect(focused.focusMap((lat: double.nan, lon: 121.3)), same(focused));
      expect(focused.focusMap(null), same(focused));
      final reset = focused.resetMapFocus();
      expect(reset.mapFocus, const MapFocus.reset(seq: 2));
    });

    test('an automatic pick shows the map and the location section', () {
      final folded = base
          .setLeft(tab: LeftTab.data, collapsed: true)
          .setEventPanel(
            collapsed: true,
            open: {EventSection.summary: false, EventSection.locate: false},
          );
      final shown = folded.showAutoPickLayout();
      expect(shown.left, const LeftState(tab: LeftTab.map, collapsed: false));
      expect(shown.eventPanel.collapsed, isFalse);
      expect(shown.eventPanel.open, {
        EventSection.events,
        EventSection.picks,
        EventSection.locate,
        EventSection.magnitude,
      });
      expect(
        shown.inspectorReveal,
        const InspectorReveal(section: EventSection.locate, seq: 1),
      );
      expect(shown.rows, same(folded.rows));
      expect(shown.window, same(folded.window));
      expect(shown.mapFocus, isNull);
      final again = shown.showAutoPickLayout();
      expect(again.left, same(shown.left));
      expect(again.eventPanel, same(shown.eventPanel));
      expect(again.inspectorReveal?.seq, 2);
    });

    test('clearReveal ends only the request it names', () {
      final asked = base
          .setEventPanel(collapsed: true, open: {EventSection.magnitude: false})
          .revealSection(EventSection.magnitude);
      expect(asked.eventPanel.open.contains(EventSection.magnitude), isTrue);
      final next = asked.revealSection(EventSection.locate);
      expect(next.clearReveal(1), same(next));
      expect(next.clearReveal(2).inspectorReveal, isNull);
      expect(base.clearReveal(1), same(base));
    });
  });

  group('an opened event', () {
    const custom = [
      WaveRow('TW.NACB..BHZ'),
      WaveRow('TW.YULB..BHZ', RowKind.spectrogram),
    ];

    test('keeps the user channels across events and puts them back', () {
      var state = base
          .copyWith(rows: custom)
          .setWindow(const FixedWindow(100, 300), push: true)
          .enterEventRows(['TW.TATO.00.BHZ', 'TW.YHNB..BHZ']);
      expect(keys(state), ['TW.TATO.00.BHZ', 'TW.YHNB..BHZ']);
      expect(state.savedRows, custom);
      state = state.enterEventRows(['TW.TWGB..BHZ']);
      expect(state.savedRows, custom);
      state = state.goLive();
      expect(state.rows, custom);
      expect(state.savedRows, isNull);
      expect(state.savedWindow, isNull);
    });

    test('puts back the exact live span from before it', () {
      var state = base
          .copyWith(rows: custom, window: const LiveWindow(3600))
          .enterEventWindow(
            const FixedWindow(now - 2000, now - 1850),
            push: true,
            now: now,
          )
          .enterEventRows(['TW.TATO.00.BHZ']);
      expect(state.savedWindow, const LiveWindow(3600));
      state = state
          .enterEventWindow(
            const FixedWindow(now - 900, now - 800),
            push: true,
            now: now,
          )
          .zoom(0.25, now);
      expect(state.savedWindow, const LiveWindow(3600));
      state = state.goLive();
      expect(state.window, const LiveWindow(3600));
      expect(state.rows, custom);
      expect(state.savedWindow, isNull);

      state = state
          .setWindow(const FixedWindow(1000, 4600))
          .enterEventWindow(const FixedWindow(2000, 2150))
          .enterEventRows(['TW.TWGB..BHZ'])
          .restoreSavedRows();
      expect(state.window, const FixedWindow(1000, 4600));
      expect(state.rows, custom);
    });
  });

  test('automatic events are marked seen once', () {
    final seen = base.markAutoSeen([
      (id: 'a', revision: 2, withdrawn: false),
      (id: 'b', revision: 1, withdrawn: false),
    ]);
    expect(seen.autoSeen, {'a': 2, 'b': 1});
    expect(
      seen.markAutoSeen([(id: 'a', revision: 2, withdrawn: false)]),
      same(seen),
    );
  });
}
