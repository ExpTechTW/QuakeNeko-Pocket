import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/workspace/time_window.dart';
import 'package:quakeneko_pocket/core/workspace/wave_filter.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_actions.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_layout.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';

import 'auto_item.dart';

void main() {
  final base = WorkspaceState.monitor();
  WorkspaceState read(Object? doc) => readLayout(doc, base);
  Map<String, Object?> doc(WorkspaceState state) => layoutDoc(state, 600);

  test('a missing or broken layout gives the defaults', () {
    for (final broken in [
      null,
      [1, 2],
      '{not json',
      <String, Object?>{},
    ]) {
      expect(doc(read(broken)), doc(base));
    }
  });

  test('each broken field falls back on its own', () {
    final layout = read({
      'rows': [
        {'nslc': 'A.B..Z', 'kind': 'spectra'},
      ],
      'filter': {'kind': 'bandpass', 'low_hz': 5, 'high_hz': 1},
      'last_filter': {'kind': 'none'},
      'top': {'tab': 'map'},
      'heli': {'nslc': 'bad', 'follow': false, 'line_s': 7, 'span_h': 24},
      'event_panel': {
        'open': {'events': 'no', 'summary': 0, 'picks': false},
      },
      'left_width_px': 239,
      'right_width_px': 'wide',
    });
    expect(layout.rows, const [WaveRow('A.B..Z', RowKind.spectra)]);
    expect(layout.filter, const WaveFilter.none());
    expect(layout.lastFilter, defaultLastFilter);
    expect(layout.heli, const HeliState(follow: false, spanH: 24));
    expect(layout.eventPanel.open, {
      EventSection.summary,
      EventSection.events,
      EventSection.locate,
      EventSection.magnitude,
    });
    expect((layout.leftWidth, layout.rightWidth), (320, 340));
  });

  test('a width reads back only as a whole pixel count within limits', () {
    (double, double) widths(Object? left, Object? right) {
      final layout = read({'left_width_px': left, 'right_width_px': right});
      return (layout.leftWidth, layout.rightWidth);
    }

    expect(widths(240, 720), (240, 720));
    expect(widths(455, 612), (455, 612));
    expect(widths(681, 279), (320, 340));
    expect(widths(455.5, null), (320, 340));
    expect(widths('455', true), (320, 340));
  });

  test('one bad row drops the whole list, an unknown tab only itself', () {
    expect(
      read({
        'rows': [
          {'nslc': 'A.B..Z', 'kind': 'wave'},
          {'nslc': 'A.B', 'kind': 'wave'},
        ],
      }).rows,
      base.rows,
    );
    final layout = read({
      'left': {'tab': 'events', 'collapsed': true},
      'event_panel': {'tab': 'bogus', 'collapsed': false},
      'map_legend': {'locate': 'no', 'intensity': true},
      'auto_seen': [1, 2],
    });
    expect(layout.left, const LeftState(tab: LeftTab.map, collapsed: true));
    expect(layout.eventPanel.tab, RightTab.locate);
    expect(layout.mapLegend, const MapLegendState(intensity: true));
    expect(layout.autoSeen, isEmpty);
    // The review desk's tab is never a stored one.
    expect(
      read({
        'left': {'tab': 'data'},
      }).left.tab,
      LeftTab.map,
    );
  });

  test(
    'a layout reads back into the same state, without what is transient',
    () {
      final state = base
          .setAllKind(RowKind.spectrogram)
          .addRows(['X.Y..BHZ'])
          .setFilter(const WaveFilter.highpass(lowHz: 2))
          .setEventPanel(
            tab: RightTab.event,
            open: {EventSection.events: false},
          )
          .setLeft(tab: LeftTab.channels)
          .setLeftWidth(455)
          .setRightWidth(612)
          .updateHeli((heli) => heli.copyWith(end: 123, lineS: 600))
          .markAutoSeen([autoItem('a', 3)])
          .setSelectedPick('p9')
          .select('X.Y..BHZ');
      final stored = jsonDecode(jsonEncode(layoutDoc(state, 300))) as Object?;
      expect(stored, containsPair('live_span_s', 300));
      expect(stored, containsPair('left_width_px', 455));
      final back = withLayout(base, read(stored));
      expect(back.rows, state.rows);
      expect(back.filter, const WaveFilter.highpass(lowHz: 2));
      expect(back.lastFilter, const WaveFilter.highpass(lowHz: 2));
      expect(back.eventPanel, state.eventPanel);
      expect(back.left, state.left);
      expect((back.leftWidth, back.rightWidth), (455, 612));
      expect(back.heli, const HeliState(lineS: 600));
      expect(back.autoSeen, {'a': 3});
      expect(back.window, const LiveWindow(600));
      expect(back.selectedPick, isNull);
      expect(back.selection, isEmpty);
    },
  );

  test('an opened event does not replace the stored rows', () {
    final state = base.enterEventRows(['TW.TWGB..BHZ']);
    expect(doc(state)['rows'], doc(base)['rows']);
  });

  test('withLayout replaces only its slices and drops gone selections', () {
    final state = base
        .copyWith(rows: const [WaveRow('A.B..Z'), WaveRow('A.C..Z')])
        .select('A.C..Z');
    final layout = base
        .copyWith(rows: const [WaveRow('A.B..Z')])
        .setLeftWidth(500)
        .setRightWidth(600);
    final wide = withLayout(state, layout, [LayoutSlice.leftWidth]);
    expect((wide.leftWidth, wide.rightWidth), (500, 340));
    expect(wide.selection, ['A.C..Z']);
    final rows = withLayout(state, layout, [LayoutSlice.rows]);
    expect(rows.rows, layout.rows);
    expect(rows.selection, isEmpty);
    expect(rows.anchor, isNull);
  });
}
