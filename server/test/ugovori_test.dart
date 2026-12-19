@TestOn('vm')
@Tags(['demo'])
library;

import 'dart:convert';
import 'dart:io';

import 'package:server/server.dart';
import 'package:test/test.dart';

void main() {
  for (final fajl in Directory('../ugovori').listSync().whereType<File>()) {
    final ugovor = jsonDecode(fajl.readAsStringSync()) as Map<String, Object?>;
    test('ugovor: ${ugovor['potrosac']}', () {
      final ocekivano = ugovor['odgovor'] as Map<String, Object?>;
      final stvarno = odgovor(ugovor['zahtev'] as String);
      for (final MapEntry(:key, :value) in ocekivano.entries) {
        expect(stvarno.containsKey(key), isTrue, reason: 'nedostaje polje "$key"');
        expect(stvarno[key].runtimeType, value.runtimeType, reason: 'polje "$key"');
      }
    });
  }
}
