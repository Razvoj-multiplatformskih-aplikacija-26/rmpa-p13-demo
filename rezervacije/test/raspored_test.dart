@Tags(['demo'])
library;

import 'dart:math';

import 'package:rezervacije/rezervacije.dart';
import 'package:test/test.dart';

typedef Korak = ({bool otkaz, int sto, String termin, int id});

List<Korak> nasumicanNiz(Random r) => [
      for (var i = 0; i < 1 + r.nextInt(12); i++)
        (
          otkaz: r.nextBool(),
          sto: 1 + r.nextInt(2),
          termin: r.nextBool() ? '19:00' : '21:00',
          id: 1 + r.nextInt(4),
        ),
    ];

bool krsi(List<Korak> niz) {
  final raspored = Raspored();
  for (final k in niz) {
    k.otkaz ? raspored.otkazi(k.id) : raspored.rezervisi(k.sto, k.termin);
  }
  return raspored.aktivne.length != raspored.aktivne.toSet().length;
}

List<Korak> smanji(List<Korak> niz) {
  var najkraci = niz;
  for (var i = 0; i < najkraci.length;) {
    final bez = [...najkraci]..removeAt(i);
    if (krsi(bez)) {
      najkraci = bez;
    } else {
      i++;
    }
  }
  return najkraci;
}

String opis(Korak k) => k.otkaz ? 'otkaži ${k.id}' : 'rezerviši sto ${k.sto} u ${k.termin}';

void main() {
  test('svojstvo: jedan sto u jednom terminu ima najviše jednu rezervaciju', () {
    const seme = 13;
    final r = Random(seme);
    for (var slucaj = 1; slucaj <= 1000; slucaj++) {
      final niz = nasumicanNiz(r);
      if (krsi(niz)) {
        final najkraci = smanji(niz);
        fail('seme $seme, slučaj $slucaj: niz od ${niz.length} koraka\n'
            'smanjeno na ${najkraci.length}: ${najkraci.map(opis).join('; ')}');
      }
    }
  });
}
