/// The combinations of channels the wave rows can be set to in one step.
library;

import 'package:quakeneko_pocket/core/display/channels.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';
import 'package:quakeneko_pocket/core/workspace/workspace_state.dart';

/// What a combination is made of: the channels of every station, or of those
/// that have a row now, and which of them.
typedef PresetChoice = ({bool shownOnly, ChannelFilterSpec spec});

/// What the rows show, as one word.
enum PresetSummary {
  /// No row.
  none,

  /// Every channel there is.
  all,

  /// The vertical of every station.
  verticals,

  /// Some other set.
  some,
}

/// The combinations over [stations], beside the [rows] of now.
final class ChannelPresets {
  /// Each list is made when it is first asked for: a closed menu needs only
  /// its [summary].
  ChannelPresets(this.stations, this.rows);

  /// The stations the data have.
  final List<Station> stations;

  /// The rows of the wave pane.
  final List<WaveRow> rows;

  /// Every channel.
  late final List<String> all = allChannelsOf(stations);

  late final List<String> _verticals = allVerticalsOf(stations);

  /// The stations with a row.
  late final List<Station> shownStations = shownStationsOf(rows, stations);

  /// How many stations have a channel at all.
  late final int withChannels = stations
      .where((station) => channelsOf(station).isNotEmpty)
      .length;

  /// The kinds of sensor there are.
  late final List<ChannelSensor> sensors = availableSensorsOf(stations);

  /// The bands there are.
  late final List<ChannelBand> bands = availableBandsOf(stations);

  /// Whether there is nothing to choose from.
  bool get isEmpty => all.isEmpty && rows.isEmpty;

  /// What the rows show.
  late final PresetSummary summary = rows.isEmpty
      ? PresetSummary.none
      : all.isNotEmpty && sameChannelSet(rows, all)
      ? PresetSummary.all
      : _verticals.isNotEmpty && sameChannelSet(rows, _verticals)
      ? PresetSummary.verticals
      : PresetSummary.some;

  /// Whether the stations with a row are a choice of their own.
  bool get offersShown =>
      shownStations.isNotEmpty && shownStations.length < withChannels;

  /// The choice the form opens with: the one the rows show, if there is one,
  /// else the [last] one.
  PresetChoice opening([PresetChoice? last]) => switch (summary) {
    PresetSummary.all => (shownOnly: false, spec: const ChannelFilterSpec()),
    PresetSummary.verticals => (
      shownOnly: false,
      spec: const ChannelFilterSpec(
        component: ChannelComponent.z,
        primaryOnly: true,
      ),
    ),
    _ => (
      shownOnly: offersShown && (last?.shownOnly ?? false),
      spec: last?.spec ?? const ChannelFilterSpec(),
    ),
  };

  /// The channels of [choice].
  List<String> channels(PresetChoice choice) => selectChannels(
    choice.shownOnly && offersShown ? shownStations : stations,
    choice.spec,
  );

  /// Whether the rows are exactly those of [choice].
  bool shows(PresetChoice choice) =>
      rows.isNotEmpty && sameChannelSet(rows, channels(choice));
}
