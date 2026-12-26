/// The earthquake catalogue, the saved event files, and what a review desk is
/// asked to open.
library;

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quakeneko_pocket/core/engine/model/message.dart';
import 'package:quakeneko_pocket/core/engine/model/nslc.dart';
import 'package:quakeneko_pocket/core/engine/model/wire.dart';

part 'catalog.freezed.dart';

/// One catalogue earthquake.
@wireModel
abstract class CatalogItem with _$CatalogItem {
  /// The catalogue's numbers; one it does not have is null.
  const factory CatalogItem({
    required String id,
    required double time,
    required double lat,
    required double lon,
    required double? depthKm,
    required double? magnitude,
    required String? magType,
    required String place,
  }) = _CatalogItem;

  /// Reads one earthquake.
  factory CatalogItem.fromJson(Object? json) {
    final wire = Wire(json);
    return CatalogItem(
      id: wire.text('id'),
      time: wire.number('time'),
      lat: wire.number('lat', double.nan),
      lon: wire.number('lon', double.nan),
      depthKm: wire.numberOrNull('depth_km'),
      magnitude: wire.numberOrNull('magnitude'),
      magType: wire.textOrNull('mag_type'),
      place: wire.text('place'),
    );
  }
}

/// How the last catalogue fetch went.
enum CatalogState implements WireEnum {
  /// Nothing asked yet. Also what an unknown state reads as.
  idle('idle'),

  /// Being fetched.
  loading('loading'),

  /// The items are the newest answer.
  ready('ready'),

  /// The fetch failed; the items are the last good ones.
  failed('failed');

  const CatalogState(this.wire);

  @override
  final String wire;
}

/// The latest catalogue notice.
@wireModel
abstract class CatalogView with _$CatalogView {
  /// [items] stay in the order the engine sent.
  const factory CatalogView({
    required CatalogState state,
    required List<CatalogItem> items,
    required double? fetchedAt,
    required MessageView? message,
  }) = _CatalogView;

  /// Reads one notice.
  factory CatalogView.fromJson(Object? json) {
    final wire = Wire(json);
    return CatalogView(
      state: wire.choice('state', CatalogState.values, CatalogState.idle),
      items: wire.objects('items', CatalogItem.fromJson),
      fetchedAt: wire.numberOrNull('fetched_at'),
      message: wire.object('message', MessageView.fromJson),
    );
  }
}

/// The event a saved event was reviewed from.
@wireModel
abstract class SavedSource with _$SavedSource {
  /// [kind] is `auto`, the only one the engine writes.
  const factory SavedSource({required String kind, required String id}) =
      _SavedSource;

  /// Reads one source.
  factory SavedSource.fromJson(Object? json) {
    final wire = Wire(json);
    return SavedSource(kind: wire.text('kind'), id: wire.text('id'));
  }
}

/// One event file in the event folder.
@wireModel
abstract class SavedEvent with _$SavedEvent {
  /// [time] is the origin time, else the first pick time. [lat] and [lon] are
  /// the epicentre when [located]. [path] is what `open_event` takes.
  const factory SavedEvent({
    required String path,
    required String name,
    required double? time,
    required double? magnitude,
    required String? magType,
    required int nPicks,
    required bool located,
    required double? lat,
    required double? lon,
    required SavedSource? source,
  }) = _SavedEvent;

  /// Reads one file entry.
  factory SavedEvent.fromJson(Object? json) {
    final wire = Wire(json);
    return SavedEvent(
      path: wire.text('path'),
      name: wire.text('name'),
      time: wire.numberOrNull('time'),
      magnitude: wire.numberOrNull('magnitude'),
      magType: wire.textOrNull('mag_type'),
      nPicks: wire.integer('n_picks'),
      located: wire.flag('located'),
      lat: wire.numberOrNull('lat'),
      lon: wire.numberOrNull('lon'),
      source: wire.object('source', SavedSource.fromJson),
    );
  }
}

/// The event folder and its files, newest first.
@wireModel
abstract class SavedEventsView with _$SavedEventsView {
  /// [dir] is the folder.
  const factory SavedEventsView({
    required String dir,
    required List<SavedEvent> items,
  }) = _SavedEventsView;

  /// Reads the `saved_events` notice.
  factory SavedEventsView.fromJson(Object? json) {
    final wire = Wire(json);
    return SavedEventsView(
      dir: wire.text('dir'),
      items: wire.objects('items', SavedEvent.fromJson),
    );
  }
}

/// Which list a review target comes from.
enum ReviewKind implements WireEnum {
  /// An automatic event, by its id.
  auto('auto'),

  /// A catalogue earthquake, by its catalogue id.
  catalog('catalog'),

  /// A saved event, by its file name in the event folder.
  saved('saved');

  const ReviewKind(this.wire);

  @override
  final String wire;
}

/// The event a review desk is asked to review.
@wireModel
abstract class ReviewRef with _$ReviewRef {
  /// [time] (origin time) and [stations] (`NET.STA` of its picks) build the
  /// data scope; null and empty when unknown.
  const factory ReviewRef({
    required ReviewKind kind,
    required String id,
    double? time,
    @Default(<String>[]) List<String> stations,
  }) = _ReviewRef;

  const ReviewRef._();

  /// Reads one target, null when its kind is unknown: opening the wrong list's
  /// id would load another earthquake. What is no station code is dropped; the
  /// rest go into a history query.
  static ReviewRef? tryParse(Object? json) {
    final wire = Wire(json);
    final kind = wireEnumOrNull(ReviewKind.values, wire['kind']);
    final id = wire.text('id').trim();
    if (kind == null || id.isEmpty) return null;
    return ReviewRef(
      kind: kind,
      id: id,
      time: wire.numberOrNull('time'),
      stations: List.unmodifiable({
        for (final code in wire.texts('stations'))
          if (isStationCode(code)) code,
      }),
    );
  }

  /// The object the engine takes.
  JsonMap toJson() => {
    'kind': kind.wire,
    'id': id,
    'time': time,
    'stations': stations,
  };
}
