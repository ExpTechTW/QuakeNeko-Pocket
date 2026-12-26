/// The stations the servers offer: what the browser lists, and what the
/// user's choice asks of the engine.
library;

import 'package:quakeneko_pocket/core/display/channels.dart';
import 'package:quakeneko_pocket/core/engine/model/stations.dart';

/// Which stations the browser lists.
enum ServerFilter {
  /// Every one.
  all,

  /// The chosen ones.
  subscribed,

  /// The others.
  unsubscribed,
}

/// The stations of [stations] that [filter] and [query] leave, where [chosen]
/// are the codes of the chosen ones.
List<AvailableServerStation> listServerStations(
  List<AvailableServerStation> stations, {
  required Set<String> chosen,
  ServerFilter filter = ServerFilter.all,
  String query = '',
}) {
  final needle = query.trim().toLowerCase();
  if (needle.isEmpty && filter == ServerFilter.all) return stations;
  return [
    for (final station in stations)
      if (switch (filter) {
            ServerFilter.all => true,
            ServerFilter.subscribed => chosen.contains(station.code),
            ServerFilter.unsubscribed => !chosen.contains(station.code),
          } &&
          (needle.isEmpty ||
              station.code.toLowerCase().contains(needle) ||
              station.name.toLowerCase().contains(needle)))
        station,
  ];
}

/// How many networks [stations] belong to.
int networkCount(Iterable<AvailableServerStation> stations) =>
    {for (final station in stations) station.net}.length;

/// One line of the browser's list.
sealed class BrowserRow {
  const BrowserRow();
}

/// A network over its stations.
final class BrowserNetwork extends BrowserRow {
  /// The network [net].
  const BrowserNetwork({
    required this.net,
    required this.count,
    required this.chosen,
    required this.open,
  });

  /// The network code.
  final String net;

  /// How many of its stations are listed.
  final int count;

  /// How many of those are chosen.
  final int chosen;

  /// Whether they are shown.
  final bool open;
}

/// Stations beside each other.
final class BrowserStations extends BrowserRow {
  /// One line of [stations].
  const BrowserStations(this.stations);

  /// As many as there are columns, or what is left.
  final List<AvailableServerStation> stations;
}

/// The lines of [stations] by network, [columns] stations to a line. The
/// stations of a network show when it is in [openNets], or with [openAll].
List<BrowserRow> browserRows(
  Iterable<AvailableServerStation> stations, {
  required Set<String> chosen,
  required Set<String> openNets,
  required bool openAll,
  int columns = 1,
}) {
  final groups = <String, List<AvailableServerStation>>{};
  for (final station in stations) {
    (groups[station.net] ??= []).add(station);
  }
  final rows = <BrowserRow>[];
  for (final MapEntry(key: net, value: members) in groups.entries) {
    final open = openAll || openNets.contains(net);
    rows.add(
      BrowserNetwork(
        net: net,
        count: members.length,
        chosen: members.where((item) => chosen.contains(item.code)).length,
        open: open,
      ),
    );
    if (!open) continue;
    for (var at = 0; at < members.length; at += columns) {
      rows.add(BrowserStations(members.skip(at).take(columns).toList()));
    }
  }
  return rows;
}

/// What a choice asks of the engine and of the waves.
class SubscriptionChange {
  /// From the codes in [before] to those in [after], for [stations].
  ///
  /// A station that is added is subscribed with its seismic channels and drawn
  /// with their verticals; one that is removed loses every channel.
  factory SubscriptionChange(
    Iterable<AvailableServerStation> stations, {
    required Set<String> before,
    required Set<String> after,
  }) {
    var added = 0;
    var removed = 0;
    final subscribe = <String>[];
    final draw = <String>[];
    final unsubscribe = <String>[];
    for (final station in stations) {
      final was = before.contains(station.code);
      final chosen = after.contains(station.code);
      if (chosen && !was) {
        added++;
        final channels = preferredChannelsForStation(station.channels);
        subscribe.addAll(channels);
        draw.addAll(verticalChannelsOf(channels));
      } else if (was && !chosen) {
        removed++;
        unsubscribe.addAll(station.channels);
      }
    }
    return SubscriptionChange._(
      added: added,
      removed: removed,
      subscribe: subscribe,
      draw: draw,
      unsubscribe: unsubscribe,
    );
  }

  const SubscriptionChange._({
    required this.added,
    required this.removed,
    required this.subscribe,
    required this.draw,
    required this.unsubscribe,
  });

  /// How many stations are added.
  final int added;

  /// How many stations are removed.
  final int removed;

  /// The channels to subscribe.
  final List<String> subscribe;

  /// The channels to draw once they are subscribed.
  final List<String> draw;

  /// The channels to drop, from the engine and from the waves.
  final List<String> unsubscribe;

  /// Whether there is nothing to do.
  bool get isEmpty => added == 0 && removed == 0;
}
