import 'package:quakeneko_pocket/core/engine/model/monitor.dart';

/// An automatic event of which only the revision and the life matter.
AutoEventItem autoItem(String id, int revision, {bool withdrawn = false}) =>
    AutoEventItem.fromJson({
      'id': id,
      'revision': revision,
      'status': withdrawn ? 'withdrawn' : 'open',
    });
