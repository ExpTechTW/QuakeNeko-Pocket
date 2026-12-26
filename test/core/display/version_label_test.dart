import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/core/display/version_label.dart';

void main() {
  test('a release drops the patch it does not have', () {
    expect(versionLabel('26.1.0'), '26.1');
    expect(versionLabel('26.1.2'), '26.1.2');
  });

  test('a pre-release goes by its own name', () {
    expect(versionLabel('26.1.0-26w50a'), '26w50a');
    expect(versionLabel('26.2.0-26w52aa+build.7'), '26w52aa');
  });

  test('anything else is shown as it is', () {
    expect(versionLabel('26w50a'), '26w50a');
    expect(versionLabel(' dev '), 'dev');
    expect(versionLabel(''), '');
  });
}
