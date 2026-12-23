@Tags(['demo'])
library;

import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

void main() {
  test('arhitektura: dart:io samo u lib/platforma/', () {
    final prekrsaji = <String>[];
    for (final fajl in Directory('lib').listSync(recursive: true).whereType<File>()) {
      if (fajl.uri.path.startsWith('lib/platforma/')) continue;
      for (final red in fajl.readAsLinesSync()) {
        if (red.startsWith("import 'dart:io'")) prekrsaji.add('${fajl.uri.path}: $red');
      }
    }
    expect(prekrsaji, isEmpty);
  });
}
