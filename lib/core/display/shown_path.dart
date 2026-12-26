/// Where a file is, in the words of a phone.
library;

/// What the system puts before the app's own folders.
final RegExp _container = RegExp(
  // iOS, and its simulator.
  '^.*/Containers/Data/Application/[^/]+/'
  // Android: the user, then the app.
  '|^/data/(?:user(?:_de)?/[0-9]+|data)/[^/]+/',
);

/// [path] from the app's own folder on. The way there is the system's: it is
/// long, no one can open it, and it changes with each installation.
String shownPath(String path) => path.replaceFirst(_container, '');
