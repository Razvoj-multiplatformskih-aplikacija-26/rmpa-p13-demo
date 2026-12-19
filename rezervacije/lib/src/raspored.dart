class Raspored {
  final _aktivne = <int, String>{};
  final _sve = <int, String>{};
  final _zauzeto = <String>{};
  var _sledeciId = 1;

  int? rezervisi(int sto, String termin) {
    final kljuc = 'sto $sto, $termin';
    if (!_zauzeto.add(kljuc)) return null;
    final id = _sledeciId++;
    _aktivne[id] = kljuc;
    _sve[id] = kljuc;
    return id;
  }

  void otkazi(int id) {
    final kljuc = _sve[id];
    if (kljuc == null) return;
    _aktivne.remove(id);
    _zauzeto.remove(kljuc);
  }

  Iterable<String> get aktivne => _aktivne.values;
}
