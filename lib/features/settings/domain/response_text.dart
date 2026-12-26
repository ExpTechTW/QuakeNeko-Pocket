/// How an instrument response epoch is written in a list.
library;

import 'package:quakeneko_pocket/core/display/event_format.dart';
import 'package:quakeneko_pocket/core/engine/model/responses.dart';

/// The channel, with `--` for an empty location.
String epochChannel(ResponseEpochEntry row) =>
    '${row.net}.${row.sta}.${row.loc.isEmpty ? '--' : row.loc}.${row.cha}';

/// The days it is valid for, UTC as in the file; [open] stands for one that
/// has no end.
String epochDays(ResponseEpochEntry row, {required String open}) {
  String day(double epoch) => localStamp(epoch, 0).split(' ').first;
  final end = row.end;
  return '${day(row.start)} ~ ${end == null ? open : day(end)}';
}
