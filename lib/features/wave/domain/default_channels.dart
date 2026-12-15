/// The eight vertical channels the first view asks for.
///
/// Same order as the desktop `taiwanBhzRows`: seven `TW` `BHZ` sites, then
/// `IU.TATO.00.BHZ`.
library;

import 'package:quakeneko_pocket/features/wave/domain/nslc.dart';
import 'package:quakeneko_pocket/features/wave/domain/wave_filter.dart';

/// Viewport id used by the wire examples (`main`).
const String defaultViewportId = 'main';

/// Live span the first view opens on, in seconds.
const double defaultLiveSpanS = 300;

/// Display filter until the user picks one.
const WaveFilter defaultWaveFilter = NoFilter();

/// Default rows, top to bottom.
const List<Nslc> defaultChannels = <Nslc>[
  Nslc(net: 'TW', sta: 'KMNB', loc: '', cha: 'BHZ'),
  Nslc(net: 'TW', sta: 'NACB', loc: '', cha: 'BHZ'),
  Nslc(net: 'TW', sta: 'SSLB', loc: '', cha: 'BHZ'),
  Nslc(net: 'TW', sta: 'TPUB', loc: '', cha: 'BHZ'),
  Nslc(net: 'TW', sta: 'TWGB', loc: '', cha: 'BHZ'),
  Nslc(net: 'TW', sta: 'YHNB', loc: '', cha: 'BHZ'),
  Nslc(net: 'TW', sta: 'YULB', loc: '', cha: 'BHZ'),
  Nslc(net: 'IU', sta: 'TATO', loc: '00', cha: 'BHZ'),
];
