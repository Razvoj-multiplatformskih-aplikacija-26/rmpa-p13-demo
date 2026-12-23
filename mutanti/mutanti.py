import pathlib
import shutil
import subprocess
import sys

IZVOR = pathlib.Path(__file__).resolve().parent.parent / 'rezervacije'
ISPRAVKA = ('final kljuc = _sve[id];', 'final kljuc = _aktivne[id];')

MUTANTI = [
    ('bez provere zauzetog stola', 'if (!_zauzeto.add(kljuc)) return null;', '_zauzeto.add(kljuc);'),
    ('id počinje od 2', 'final id = _sledeciId++;', 'final id = ++_sledeciId;'),
    ('otkazivanje ne oslobađa sto', '    _zauzeto.remove(kljuc);\n', ''),
    ('otkazivanje traži i među otkazanim', 'final kljuc = _aktivne[id];', 'final kljuc = _sve[id];'),
    ('otkazana ostaje aktivna', '    _aktivne.remove(id);\n', ''),
    ('termin se ne gleda', "final kljuc = 'sto $sto, $termin';", "final kljuc = 'sto $sto';"),
]

TESTOVI = [('primeri', 'test/primeri_test.dart'), ('svojstvo', 'test/raspored_test.dart')]
TESTOVI += [(ime, putanja) for ime, putanja in [('primer: isti sto u drugom terminu', 'test/termin_test.dart')] if (IZVOR / putanja).exists()]


def pokreni(radni, putanja):
    r = subprocess.run(['dart', 'test', '-p', 'vm', putanja], cwd=radni, capture_output=True, text=True)
    return r.returncode == 0


def main():
    radni = pathlib.Path(sys.argv[1]) / 'rezervacije'
    if radni.exists():
        shutil.rmtree(radni)
    shutil.copytree(IZVOR, radni, ignore=shutil.ignore_patterns('.dart_tool', 'build'))
    raspored = radni / 'lib/src/raspored.dart'
    zlatna = raspored.read_text().replace(*ISPRAVKA)
    subprocess.run(['dart', 'pub', 'get', '--offline'], cwd=radni, capture_output=True)
    raspored.write_text(zlatna)
    print('ispravljen kôd: ' + ', '.join(f'{ime} {"prolazi" if pokreni(radni, p) else "PADA"}' for ime, p in TESTOVI))
    zivi = 0
    for i, (opis, staro, novo) in enumerate(MUTANTI, 1):
        assert zlatna.count(staro) == 1, opis
        raspored.write_text(zlatna.replace(staro, novo))
        ubili = [ime for ime, p in TESTOVI if not pokreni(radni, p)]
        zivi += not ubili
        print(f'mutant {i} ({opis}): ' + (f'ubio ga je: {", ".join(ubili)}' if ubili else 'preživeo'))
    raspored.write_text(zlatna)
    print(f'ubijeno {len(MUTANTI) - zivi} od {len(MUTANTI)}')


main()
