import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:quakeneko_pocket/features/settings/domain/attributions.dart';

void main() {
  test('every velocity model of the engine names its source', () {
    final file = File('test/fixtures/engine/velocity_models.json');
    final models = jsonDecode(file.readAsStringSync()) as List<Object?>;
    expect(
      {for (final work in attributions) ...work.models},
      {for (final model in models) (model! as Map)['id']},
    );
  });

  test('every link is a secure page', () {
    for (final work in attributions) {
      final link = work.link;
      if (link != null) expect(Uri.parse(link).scheme, 'https');
    }
  });
}
