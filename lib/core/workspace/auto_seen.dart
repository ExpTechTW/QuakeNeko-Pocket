/// Which automatic events the user has seen, by the revision they saw.
///
/// A row is unread when it arrived since (unknown id) or changed since (a
/// higher revision). A withdrawn event is never unread: the monitor does not
/// notify about one either.
library;

/// Revision last seen, by event id.
typedef AutoSeen = Map<String, int>;

/// Ids kept before the map is cut back to the ones just listed: a replay brings
/// ids of its own, and they would pile up in the settings for good.
const int autoSeenMax = 1000;

/// What the unread rule needs to know of an automatic event.
typedef AutoRevision = ({String id, int revision, bool withdrawn});

/// Whether [item] is new or newer than what was seen.
bool isUnread(AutoRevision item, AutoSeen seen) {
  if (item.withdrawn) return false;
  final revision = seen[item.id];
  return revision == null || item.revision > revision;
}

/// How many of [items] are unread.
int unreadCount(Iterable<AutoRevision> items, AutoSeen seen) =>
    items.where((item) => isUnread(item, seen)).length;

/// [seen] with every item marked as viewed, or [seen] itself when nothing
/// changes. Other ids are kept: a replay's list must not make the live list
/// unread again.
AutoSeen markSeen(AutoSeen seen, Iterable<AutoRevision> items) {
  final next = {...seen};
  var changed = false;
  for (final item in items) {
    final before = next[item.id];
    if (before == null || item.revision > before) {
      next[item.id] = item.revision;
      changed = true;
    }
  }
  if (!changed) return seen;
  if (next.length <= autoSeenMax) return next;
  return {for (final item in items) item.id: next[item.id] ?? item.revision};
}

/// Reads a stored map; an entry that is not a revision is dropped.
AutoSeen readSeen(Object? value) {
  if (value is! Map) return const {};
  return {
    for (final MapEntry(:key, :value) in value.entries)
      if (key is String && value is num && value.isFinite) key: value.toInt(),
  };
}
