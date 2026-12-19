@Tags(['demo'])
library;

import 'dart:convert';
import 'dart:math';

import 'package:rezervacije/rezervacije.dart';
import 'package:test/test.dart';

String saServera(String id) => '{"id":$id,"sto":4,"termin":"2026-12-25T19:00"}';

String nazad(String tekst) =>
    jsonEncode(Rezervacija.fromJson(jsonDecode(tekst) as Map<String, Object?>).toJson());

String nasumicanId(Random r) {
  final cifre = 1 + r.nextInt(18);
  return [for (var i = 0; i < cifre; i++) i == 0 ? 1 + r.nextInt(9) : r.nextInt(10)].join();
}

String smanji(String id, bool Function(String) pada) {
  var najmanji = id;
  var napredak = true;
  while (napredak) {
    napredak = false;
    final kandidati = [
      if (najmanji.length > 1) najmanji.substring(0, najmanji.length - 1),
      for (var i = 1; i < najmanji.length; i++)
        if (najmanji[i] != '0') najmanji.replaceRange(i, i + 1, '0'),
    ];
    for (final k in kandidati) {
      if (pada(k)) {
        najmanji = k;
        napredak = true;
        break;
      }
    }
  }
  return najmanji;
}

void main() {
  test('svojstvo: svaki id sa servera se vraća isti', () {
    const seme = 13;
    final r = Random(seme);
    bool pada(String id) => nazad(saServera(id)) != saServera(id);
    for (var slucaj = 1; slucaj <= 1000; slucaj++) {
      final id = nasumicanId(r);
      if (pada(id)) {
        final najmanji = smanji(id, pada);
        fail('seme $seme, slučaj $slucaj: id $id\n'
            'smanjeno: id $najmanji vraća se kao ${nazad(saServera(najmanji))}');
      }
    }
  });
}
