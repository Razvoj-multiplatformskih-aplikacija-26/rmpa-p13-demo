# Demo: testiranje multiplatformskog sistema

Materijal za predmet **Razvoj multiplatformskih aplikacija** (Softversko inženjerstvo, IV godina, Računarski fakultet). Prati Predavanje 13, „Testiranje multiplatformskog sistema“.

Predavači: Luka Petrović (lpetrovic@raf.rs), Nikola Paunović (npaunovic@raf.rs).

Primer je rezervacija stola u restoranu. Isti kôd se proverava na VM-u, u pregledaču (dart2js i dart2wasm), na macOS-u, na Android emulatoru i na GitHub Actions runner-ima za Linux, Windows i macOS.

- `rezervacije/`: pravila rezervacije i JSON, čist Dart.
  - `test/primeri_test.dart`: testovi sa primerima;
  - `test/svojstvo_test.dart` i `test/raspored_test.dart`: testovi svojstava (property-based) sa semenom i smanjivanjem kontraprimera;
  - `test/redosled_test.dart`: test koji zavisi od redosleda;
  - `test/redosled_ispravljen_test.dart`: isti testovi, svaki sa svojim rasporedom (`setUp`);
  - `test/termin_test.dart`: primer koji ubija mutanta 6.
- `mutanti/mutanti.py`: pravi šest mutanata klase `Raspored` i ispisuje koji ih testovi ubijaju.
- `ugovori/`: šta svaka podržana verzija klijenta očekuje od servera (ugovor potrošača).
- `server/`: odgovor servera i test koji proverava sve ugovore iz `ugovori/`.
- `testovi_demo/`: Flutter ekran rezervacije za Android, macOS i veb.
  - `test/velicina_cilja_test.dart`: veličina cilja dodira, bez varijante i kao Windows;
  - `test/platforma_test.dart`: platforma u testu i grana sa `Platform.isWindows`;
  - `test/golden_test.dart`: isti golden sa fontom FlutterTest (podrazumevani font testa) i sa fontom Roboto;
  - `test/sirina_test.dart`: ista kartica sa fontom FlutterTest na ekranu širokom 360;
  - `test/arhitektura_test.dart`: `dart:io` sme da se uvozi samo u `lib/platforma/`; na sadašnjem kodu pada;
  - `test/uvecan_tekst_test.dart`: uvećan tekst kao varijanta testa;
  - `integration_test/tok_test.dart`: ceo tok potvrde na pravoj meti.
- `arhitektura/ispravka/`: fajlovi koji ispravljaju `testovi_demo` tako da test arhitekture prolazi.
- `matrica/`: model CI matrice za PICT i skripta koja proverava da su pokriveni svi parovi.
- `.github/workflows/ci.yml`: testovi koji moraju da prođu na svakoj izmeni.
- `.github/workflows/demo-os.yml`: isti testovi na `ubuntu-latest`, `windows-latest` i `macos-latest`, pokreće se ručno.

Testovi sa oznakom `demo` namerno padaju na nekoj meti ili nekom sistemu, a glavni CI ih preskače. Golden testovi imaju oznaku `golden`.

Doslovni izlazi svih merenja, sa datumom, sistemom i komandom, nalaze se u `outputs.md`.

## Rezultati

Lokalno: MacBook Pro (Apple M5 Pro), 19. 12. 2026. GitHub Actions: run-ovi `demo-os` 50523689674 i 50524496705, oba sa istim ishodom.

| Test | ubuntu-latest | windows-latest | macos-latest |
|---|---|---|---|
| `defaultTargetPlatform` u `flutter test` | android | android | android |
| cilj 48 × 48, bez varijante | prolazi | prolazi | prolazi |
| cilj 48 × 48, varijanta Windows (dugme 32 visoko) | pada | pada | pada |
| cilj po platformi (24 × 24 na desktopu), varijanta Windows | prolazi | prolazi | prolazi |
| `Platform.isWindows`, varijanta Windows | pada | prolazi | pada |
| golden sa fontom FlutterTest, slika sa macOS-a | pada, 0,24 % (1173 px) | pada, 0,24 % (1173 px) | pada, 2 px |
| golden sa fontom Roboto, slika sa macOS-a | pada, 0,22 % (1049 px) | pada, 0,20 % (952 px) | pada, 66 px |
| uvećan tekst 2,0 | pada, preliv 92 px | pada, preliv 92 px | pada, preliv 92 px |

| Zajednički kôd | VM | Chrome, dart2js | Chrome, dart2wasm |
|---|---|---|---|
| primeri | prolaze | prolaze | prolaze |
| svojstvo: id sa servera se vraća isti (1000 slučajeva) | prolazi | pada; smanjeno na 30000000000000005 → 30000000000000004 | prolazi |
| svojstvo: najviše jedna rezervacija po stolu i terminu | pada; smanjeno na 6 koraka (dvostruko otkazivanje) | isto | isto |

Test zavisan od redosleda pada za 69 od 100 semena (`--test-randomize-ordering-seed` od 1 do 100), a ispravljen sa `setUp` za 0 od 100. Ugovor klijenta 1.4 pada („nedostaje polje "termin"“), a ugovori 2.0 i veba prolaze. PICT: pun proizvod 192 konfiguracije, svi parovi u 12, sve trojke u 37.

Potrebni su Flutter 3.47.6 (Dart 3.13.5), Google Chrome, za Android emulator API 34, a za matricu PICT 3.7.4 i Python 3.

## Zajednički kôd na tri mete

```sh
cd rezervacije
dart pub get
dart test -x demo -p vm
dart test -t demo -p vm
dart test -t demo -p chrome
dart test -t demo -p chrome -c dart2wasm
```

## Mutanti

Skripta kopira paket u zadati direktorijum i menja kopiju. Bez `termin_test.dart` testovi ubijaju 5 od 6 mutanata, a sa njim 6 od 6.

```sh
python3 mutanti/mutanti.py /tmp/mutanti
```

## Zavisnost od redosleda

```sh
cd rezervacije
dart test --test-randomize-ordering-seed=2 test/redosled_test.dart
dart test --test-randomize-ordering-seed=2 test/redosled_ispravljen_test.dart
for s in $(seq 1 100); do dart test --test-randomize-ordering-seed=$s test/redosled_test.dart > /dev/null 2>&1 || echo "pada: $s"; done
```

## Ugovori potrošača

```sh
cd server
dart pub get
dart test
```

## Ekran po platformi

```sh
cd testovi_demo
flutter test -x "demo || golden"
flutter test -t demo
flutter test --update-goldens test/golden_test.dart
```

Golden slike u `test/goldens/` napravljene su na macOS-u. Na drugom sistemu `flutter test` u `test/failures/` ostavlja sliku razlike.

## Test arhitekture

```sh
cd testovi_demo
flutter test test/arhitektura_test.dart
cp -R ../arhitektura/ispravka/ .
flutter test test/arhitektura_test.dart test/platforma_test.dart
```

Prvo pokretanje pada zbog `lib/ekran.dart`, a posle ispravke prolaze oba fajla. `git checkout . && rm -r lib/platforma` vraća početno stanje.

## Integracioni test na tri mete

```sh
cd testovi_demo
flutter test integration_test/tok_test.dart -d macos
chromedriver --port=4444 &
flutter drive --driver=test_driver/integration_test.dart --target=integration_test/tok_test.dart -d web-server
flutter drive --driver=test_driver/integration_test.dart --target=integration_test/tok_test.dart -d emulator-5554
```

## Matrica

```sh
cd matrica
pict model.txt /r:13 > parovi.tsv
pict model.txt /o:3 /r:13 > trojke.tsv
python3 proveri.py model.txt parovi.tsv 2
python3 proveri.py model.txt trojke.tsv 3
python3 proveri.py model.txt parovi.tsv 3
```
