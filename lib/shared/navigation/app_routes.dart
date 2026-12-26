/// Central registry of the app's locations.
///
/// Pages do not declare their own path. The router is the only place that
/// imports a page widget; everything else navigates by what is here.
library;

import 'package:quakeneko_pocket/core/window/event_actions.dart';

/// The monitor wall is the root, the review desk on show stands over it, and
/// every other page over the window it was opened from: the same page shows the
/// desk's data over the desk.
///
/// Go to a window (`context.go`), so that nothing is left between the two.
/// Push a page, so that it closes to where it was opened.
abstract final class AppRoutes {
  const AppRoutes._();

  /// The monitor wall.
  static const String wall = '/wall';

  /// The review desk: whichever is on show, there is one path for all.
  static const String desk = '$wall/$deskSegment';

  /// The desk below the wall.
  static const String deskSegment = 'desk';

  /// The helicorder below a window.
  static const String helicorderSegment = 'helicorder';

  /// The analysis below a window.
  static const String analysisSegment = 'analysis';

  /// The log below a window.
  static const String logSegment = 'log';

  /// The settings below a window.
  static const String settingsSegment = 'settings';

  /// The query parameter that names a channel.
  static const String channelParam = 'channel';

  /// The query parameters of a time range, epoch seconds.
  static const String t0Param = 't0';

  /// See [t0Param].
  static const String t1Param = 't1';

  /// The query parameter that names a section of the settings.
  static const String sectionParam = 'section';

  /// Component gallery. The route exists in debug builds only.
  static const String gallery = '/debug/gallery';

  /// The page of [window].
  static String window(WindowMode window) => switch (window) {
    WindowMode.live => wall,
    WindowMode.desk => desk,
  };

  /// The helicorder of [channel], or of the one shown last.
  static String helicorder(WindowMode window, [String? channel]) =>
      _below(window, helicorderSegment, {channelParam: channel});

  /// The analysis of [channel] over [t0]–[t1], or over the time the engine
  /// chooses.
  static String analysis(
    WindowMode window,
    String channel, {
    double? t0,
    double? t1,
  }) => _below(window, analysisSegment, {
    channelParam: channel,
    t0Param: t0?.toString(),
    t1Param: t1?.toString(),
  });

  /// The runtime log.
  static String log(WindowMode window) => _below(window, logSegment);

  /// The settings, at [section] when it is named.
  static String settings(WindowMode window, [String? section]) =>
      _below(window, settingsSegment, {sectionParam: section});

  static String _below(
    WindowMode over,
    String segment, [
    Map<String, String?> query = const {},
  ]) {
    final given = {
      for (final MapEntry(:key, :value) in query.entries) key: ?value,
    };
    return Uri(
      path: '${window(over)}/$segment',
      queryParameters: given.isEmpty ? null : given,
    ).toString();
  }
}
