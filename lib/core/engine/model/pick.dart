/// Picks of the workspace, and the small rules every view of them shares.
library;

import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:quakeneko_pocket/core/engine/model/wire.dart';

part 'pick.freezed.dart';

/// The two phases a pick can be placed as.
enum PickPhase implements WireEnum {
  /// P wave.
  p('P'),

  /// S wave.
  s('S');

  const PickPhase(this.wire);

  @override
  final String wire;

  /// The phase spelled [raw], or null for any other phase name.
  static PickPhase? tryParse(String? raw) => wireEnumOrNull(values, raw);
}

/// First motion of a pick.
///
/// The engine spells it two ways: views and frames say `up`, the
/// `set_polarity` command takes `Up`.
enum Polarity implements WireEnum {
  /// Compression.
  up('up', 'Up', '▲'),

  /// Dilatation.
  down('down', 'Down', '▼'),

  /// Not read, or a word nobody knows.
  unknown('unknown', 'Unknown', '?');

  const Polarity(this.wire, this.command, this.glyph);

  @override
  final String wire;

  /// The spelling `set_polarity` expects.
  final String command;

  /// The mark a pick table and a marker label show.
  final String glyph;

  /// `up` / `down` / anything else, whatever case the sender used, and the
  /// one-letter forms of older files.
  static Polarity parse(Object? raw) {
    if (raw is! String) return unknown;
    return switch (raw.trim().toLowerCase()) {
      'up' || 'u' || 'c' || '+' => up,
      'down' || 'd' || '-' => down,
      _ => unknown,
    };
  }

  /// Tap order ▲ → ▼ → ? → ▲.
  Polarity get next => switch (this) {
    up => down,
    down => unknown,
    unknown => up,
  };
}

/// One pick of the workspace.
@wireModel
abstract class PickItem with _$PickItem {
  /// [id] is engine-assigned, unique in the workspace and never reused.
  /// [eventId] is null for a pick that belongs to no event. [phase] stays the
  /// engine's text. [uncertainty] is seconds. [probability] is the model's,
  /// 0–1, null for a manual pick.
  const factory PickItem({
    required String id,
    required String? eventId,
    required String nslc,
    required String phase,
    required double time,
    required double? uncertainty,
    required int weight,
    required Polarity polarity,
    required String source,
    required String method,
    required double? probability,
  }) = _PickItem;

  const PickItem._();

  /// Reads one pick. [defaultEventId] is the event of a pick whose sender left
  /// the field out; an explicit null stays unassociated.
  factory PickItem.fromJson(Object? json, {String? defaultEventId}) {
    final wire = Wire(json);
    final nslc = wire.text('nslc');
    final phase = wire.text('phase');
    final time = wire.number('time');
    return PickItem(
      id: wire.textOrNull('id') ?? '$nslc|$phase|${_plain(time)}',
      eventId: wire.has('event_id')
          ? wire.textOrNull('event_id')
          : defaultEventId,
      nslc: nslc,
      phase: phase,
      time: time,
      uncertainty: wire.numberOrNull('uncertainty'),
      weight: wire.integer('weight'),
      polarity: Polarity.parse(wire['polarity']),
      source: wire.text('source'),
      method: wire.text('method'),
      probability: wire.numberOrNull('probability'),
    );
  }

  /// Placed or moved by a person. `"Manual"` from the engine, `"manual"` from
  /// older senders.
  bool get isManual => source.toLowerCase() == 'manual';
}

/// A number as JavaScript writes it, so a made-up id matches the desktop's.
String _plain(double value) =>
    value == value.truncateToDouble() ? '${value.toInt()}' : '$value';
