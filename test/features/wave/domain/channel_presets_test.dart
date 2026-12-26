import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/display/channels.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';
import 'package:quakeneko_pocket/features/wave/domain/channel_presets.dart';

Station _station(String sta, List<String> channels) => Station.fromJson({
  'id': {'net': 'TW', 'sta': sta},
  'name': sta,
  'lat': 24.0,
  'lon': 121.0,
  'elev_m': 0.0,
  'channels': [
    for (final cha in channels) {'loc': '', 'cha': cha},
  ],
});

void main() {
  final stations = [
    _station('NACB', ['BHZ', 'BHN', 'BHE', 'HNZ']),
    _station('SSLB', ['BHZ', 'BHN', 'BHE']),
    _station('EMPT', []),
  ];
  List<WaveRow> rows(List<String> nslcs) => [
    for (final nslc in nslcs) WaveRow(nslc),
  ];
  ChannelPresets presets(List<String> shown) =>
      ChannelPresets(stations, rows(shown));

  const verticals = ['TW.NACB..BHZ', 'TW.SSLB..BHZ'];

  test('says what the rows show', () {
    final all = allChannelsOf(stations);
    expect(presets([]).summary, PresetSummary.none);
    expect(presets(all).summary, PresetSummary.all);
    expect(presets(all.reversed.toList()).summary, PresetSummary.all);
    expect(presets(verticals).summary, PresetSummary.verticals);
    expect(presets(['TW.NACB..BHN']).summary, PresetSummary.some);
    expect(ChannelPresets(const [], const []).isEmpty, isTrue);
  });

  test('the form opens with what the rows show', () {
    expect(presets(verticals).opening(), (
      shownOnly: false,
      spec: const ChannelFilterSpec(
        component: ChannelComponent.z,
        primaryOnly: true,
      ),
    ));
    expect(
      presets(allChannelsOf(stations)).opening((
        shownOnly: true,
        spec: const ChannelFilterSpec(sensor: ChannelSensor.accel),
      )),
      (shownOnly: false, spec: const ChannelFilterSpec()),
    );
  });

  test('else with the last choice, whose stations still have to be some', () {
    const last = (
      shownOnly: true,
      spec: ChannelFilterSpec(sensor: ChannelSensor.accel),
    );
    expect(presets(['TW.NACB..BHN']).opening(last), last);
    expect(presets(['TW.NACB..BHN', 'TW.SSLB..BHN']).opening(last), (
      shownOnly: false,
      spec: last.spec,
    ));
    expect(presets(['TW.NACB..BHN']).opening().shownOnly, isFalse);
  });

  test('the stations with a row are a choice while they are some of all', () {
    expect(presets([]).offersShown, isFalse);
    expect(presets(['TW.NACB..BHN']).offersShown, isTrue);
    // The third has no channel, so two are all there is to show.
    expect(presets(['TW.NACB..BHN', 'TW.SSLB..BHN']).offersShown, isFalse);
    expect(presets([]).withChannels, 2);
  });

  test('a choice names its channels', () {
    final shown = presets(['TW.NACB..BHN']);
    const z = ChannelFilterSpec(component: ChannelComponent.z);
    expect(shown.channels((shownOnly: false, spec: z)), [
      'TW.NACB..BHZ',
      'TW.NACB..HNZ',
      'TW.SSLB..BHZ',
    ]);
    expect(shown.channels((shownOnly: true, spec: z)), [
      'TW.NACB..BHZ',
      'TW.NACB..HNZ',
    ]);
    expect(presets(verticals).shows(presets(verticals).opening()), isTrue);
    expect(presets([]).shows(presets([]).opening()), isFalse);
  });
}
