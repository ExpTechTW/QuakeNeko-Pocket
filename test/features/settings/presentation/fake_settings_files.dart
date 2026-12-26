import 'package:provider/provider.dart';
import 'package:quakeneko_pocket/features/settings/domain/settings_files.dart';

/// The device's files, as a test says they are.
final class FakeSettingsFiles implements SettingsFiles {
  /// What [pickResponses] gives.
  List<String> responses = const [];

  /// What [pickArchive] gives.
  String? archive;

  /// Thrown by every call while it is set.
  Exception? failure;

  /// What [share] answers.
  bool taken = true;

  /// The shared paths.
  final List<String> shared = [];

  /// The opened links.
  final List<Uri> links = [];

  /// For the page.
  Provider<SettingsFiles> get provider =>
      Provider<SettingsFiles>.value(value: this);

  T _or<T>(T value) {
    if (failure case final failure?) throw failure;
    return value;
  }

  @override
  Future<List<String>> pickResponses() async => _or(responses);

  @override
  Future<String?> pickArchive() async => _or(archive);

  @override
  Future<String> exportPath(String name) async => _or('/tmp/export/$name');

  @override
  Future<bool> share(String path, {ShareOrigin? origin}) async {
    shared.add(_or(path));
    return taken;
  }

  @override
  Future<void> openLink(Uri link) async => links.add(_or(link));
}
