import 'dart:convert';

import 'package:rezervacije/rezervacije.dart';
import 'package:test/test.dart';

void main() {
  test('primer: id 42 se vraća isti', () {
    const tekst = '{"id":42,"sto":4,"termin":"2026-12-25T19:00"}';
    final rezervacija = Rezervacija.fromJson(jsonDecode(tekst) as Map<String, Object?>);
    expect(jsonEncode(rezervacija.toJson()), tekst);
  });

  test('primer: drugi gost ne dobija zauzet sto', () {
    final raspored = Raspored();
    expect(raspored.rezervisi(1, '19:00'), 1);
    expect(raspored.rezervisi(1, '19:00'), isNull);
  });

  test('primer: otkazan sto se ponovo daje', () {
    final raspored = Raspored();
    final id = raspored.rezervisi(1, '19:00')!;
    raspored.otkazi(id);
    expect(raspored.rezervisi(1, '19:00'), isNotNull);
  });
}
