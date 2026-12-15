/// Central registry of route names and paths.
///
/// Pages do not declare their own path. The router is the only place that
/// imports a page widget; everything else navigates by name.
abstract final class AppRoutes {
  const AppRoutes._();

  /// Home route name.
  static const String home = 'home';

  /// Home route path.
  static const String homePath = '/home';

  /// Settings route name.
  static const String settings = 'settings';

  /// Settings route path.
  static const String settingsPath = '/settings';
}
