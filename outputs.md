# P13 · doslovni izlazi demoa

Lokalno: MacBook Pro (Apple M5 Pro), macOS; Flutter 3.47.6, Dart 3.13.5; Chrome 159.0.8154.108; package:test 1.34.0; PICT 3.7.4; emulator RMA_P06_API_34 (Android 14, arm64). Datum: 19. 12. 2026. Kôd: rmpa-p13-demo.

## M0 · platforma u testu (lokalno, macOS)

```
$ flutter test test/platforma_test.dart --name "^platforma u testu"
defaultTargetPlatform: TargetPlatform.android
00:00 +1: All tests passed!
```

## M1 · primeri i svojstva, -p vm

```
$ dart test -x demo -p vm
+3: All tests passed!
$ dart test -t demo -p vm test/svojstvo_test.dart test/raspored_test.dart
  seme 13, slučaj 424: niz od 7 koraka
  smanjeno na 6: rezerviši sto 1 u 19:00; rezerviši sto 2 u 19:00; otkaži 2; rezerviši sto 2 u 19:00; otkaži 2; rezerviši sto 2 u 19:00
+1 -1: Some tests failed.
```

## M1 · primeri i svojstva, -p chrome

```
$ dart test -x demo -p chrome
+3: All tests passed!
$ dart test -t demo -p chrome test/svojstvo_test.dart test/raspored_test.dart
  seme 13, slučaj 4: id 372191847470822953
  smanjeno: id 30000000000000005 vraća se kao {"id":30000000000000004,"sto":4,"termin":"2026-12-25T19:00"}
  seme 13, slučaj 424: niz od 7 koraka
  smanjeno na 6: rezerviši sto 1 u 19:00; rezerviši sto 2 u 19:00; otkaži 2; rezerviši sto 2 u 19:00; otkaži 2; rezerviši sto 2 u 19:00
+0 -2: Some tests failed.
```

## M1 · primeri i svojstva, -p chrome -c dart2wasm

```
$ dart test -x demo -p chrome -c dart2wasm
+3: All tests passed!
$ dart test -t demo -p chrome -c dart2wasm test/svojstvo_test.dart test/raspored_test.dart
  seme 13, slučaj 424: niz od 7 koraka
  smanjeno na 6: rezerviši sto 1 u 19:00; rezerviši sto 2 u 19:00; otkaži 2; rezerviši sto 2 u 19:00; otkaži 2; rezerviši sto 2 u 19:00
+1 -1: Some tests failed.
```

## M2 · ugovori potrošača

```
$ dart test   (u server/)
+1 -1: test/ugovori_test.dart: ugovor: Android i iOS 1.4 [E]
  Expected: true
    Actual: <false>
  nedostaje polje "termin"
+2 -1: Some tests failed.
```

## M3 · veličina cilja (lokalno, macOS)

```
$ flutter test test/velicina_cilja_test.dart
Expected: Tappable objects should be at least Size(48.0, 48.0)
tap target size of at least Size(48.0, 48.0), but found Size(108.6, 32.0)
tap target size of at least Size(48.0, 48.0), but found Size(146.7, 32.0)
00:00 +1 -1: kao Windows: dugmad imaju cilj od bar 48 × 48 (variant: TargetPlatform.windows) [E]
00:00 +2 -1: Some tests failed.
```

## M4 · Platform.isWindows uz varijantu Windows (lokalno, macOS)

```
$ flutter test test/platforma_test.dart --name "^kao Windows: potvrda"
Expected: exactly one matching candidate
  Actual: _TextWidgetFinder:<Found 0 widgets with text "Potvrda: Dokumenti\Rezervacije": []>
00:00 +0 -1: kao Windows: potvrda se čuva u Dokumenti\Rezervacije (variant: TargetPlatform.windows) [E]
00:00 +0 -1: Some tests failed.
```

## M5 · golden (lokalno, macOS, slike napravljene ovde)

```
$ flutter test test/golden_test.dart
00:00 +2: All tests passed!
```

## M6 · integracioni test na tri mete (lokalno)

```
$ flutter test integration_test/tok_test.dart -d macos
✓ Built build/macos/Build/Products/Debug/testovi_demo.app
platforma: TargetPlatform.macOS, mesto: Potvrda: Dokumenti/Rezervacije
00:00 +1: All tests passed!
$ flutter drive --driver=test_driver/integration_test.dart --target=integration_test/tok_test.dart -d web-server   (chromedriver --port=4444)
All tests passed.
$ flutter drive … -d emulator-5580
I/flutter ( 8320): platforma: TargetPlatform.android, mesto: Potvrda: Dokumenti/Rezervacije
I/flutter ( 8320): 00:01 +2: All tests passed!
All tests passed.
Trajanje celog pokretanja komande, sa prevođenjem (toplo, tri puta):
macos 1: 19.458479000 s, 1
chrome 1: 16.176972000 s, 1
emulator 1: 9.609344000 s, 2
macos 2: 18.169570000 s, 1
chrome 2: 16.502716000 s, 1
emulator 2: 7.495348000 s, 2
macos 3: 16.134733000 s, 1
chrome 3: 14.822037000 s, 1
emulator 3: 7.009013000 s, 2
Napomena: flutter test integration_test/tok_test.dart -d emulator-5580 ostao je na splash ekranu (više od 10 min, prekinuto); isti test kroz flutter drive prolazi.
```

## M7 · zavisnost od redosleda

```
$ dart test --test-randomize-ordering-seed=2 test/redosled_test.dart
Shuffling test order with --test-randomize-ordering-seed=2
+2 -1: prvi gost dobija id 1 [E]
  Expected: <1>
    Actual: <3>
+2 -1: Some tests failed.
Failing tests:
$ for s in 1..100: dart test --test-randomize-ordering-seed=$s test/redosled_test.dart
semena 1..100, pada: 69
$ dart test test/redosled_test.dart   (podrazumevani redosled)
+3: All tests passed!
```

## M8 · uvećan tekst (lokalno, Roboto, širina 360)

```
$ flutter test test/uvecan_tekst_test.dart
00:00 +0: kartica stane na ekran širok 360 (variant: 1.0)
00:00 +1: kartica stane na ekran širok 360 (variant: 1.3)
00:00 +2: kartica stane na ekran širok 360 (variant: 2.0)
A RenderFlex overflowed by 92 pixels on the right.
00:00 +2 -1: kartica stane na ekran širok 360 (variant: 2.0) [E]
00:00 +2 -1: Some tests failed.
```

## M9 · pairwise (PICT)

```
$ cat model.txt
Platforma:  Android, iOS, macOS, Windows, Linux, veb
Verzija:    najstarija, najnovija
Ekran:      mali, veliki
Jezik:      srpski, engleski
Tekst:      1.0, 2.0
Tema:       svetla, tamna
$ pict model.txt /r:13 > parovi.tsv; pict model.txt /o:3 /r:13 > trojke.tsv
$ python3 proveri.py model.txt parovi.tsv 2; … trojke.tsv 3; … parovi.tsv 3
pun proizvod: 192 konfiguracija
PICT, snaga 2: 12 konfiguracija
kombinacija od po 2 vrednosti: 100, nepokrivenih: 0
pun proizvod: 192 konfiguracija
PICT, snaga 3: 37 konfiguracija
kombinacija od po 3 vrednosti: 320, nepokrivenih: 0
kombinacija od po 3 vrednosti: 320, nepokrivenih: 128
$ column -t parovi.tsv
Platforma  Verzija     Ekran   Jezik     Tekst  Tema
Android    najstarija  veliki  srpski    1.0    tamna
Windows    najnovija   mali    engleski  2.0    tamna
Linux      najnovija   mali    srpski    1.0    svetla
iOS        najnovija   veliki  srpski    2.0    tamna
macOS      najstarija  veliki  engleski  2.0    svetla
veb        najstarija  mali    engleski  1.0    tamna
veb        najnovija   veliki  srpski    2.0    svetla
Windows    najstarija  veliki  srpski    1.0    svetla
Linux      najstarija  veliki  engleski  2.0    tamna
macOS      najnovija   mali    srpski    1.0    tamna
Android    najnovija   mali    engleski  2.0    svetla
iOS        najstarija  mali    engleski  1.0    svetla
$ for r in 1..5: pict model.txt /r:$r | broj redova
seme 1: 13
seme 2: 13
seme 3: 13
seme 4: 13
seme 5: 12
```

## M10 · trajanje lokalno (sa prevođenjem, tri puta)

```
dart test -x demo -p vm (1): 0.84 s
dart test -x demo -p chrome (1): 3.10 s
dart test -x demo -p chrome -c dart2wasm (1): 2.21 s
flutter test -x demo||golden (1): 2.59 s
dart test -x demo -p vm (2): 0.64 s
dart test -x demo -p chrome (2): 2.78 s
dart test -x demo -p chrome -c dart2wasm (2): 2.11 s
flutter test -x demo||golden (2): 2.27 s
dart test -x demo -p vm (3): 0.72 s
dart test -x demo -p chrome (3): 2.83 s
dart test -x demo -p chrome -c dart2wasm (3): 2.29 s
flutter test -x demo||golden (3): 2.22 s
```

## M1b · int na tri mete (lokalno)

```
$ dart test -p <meta> test/int_test.dart
== -p vm
2^53 + 1 = 9007199254740993
jsonDecode("9007199254740993") = 9007199254740993
1 is double: false
== -p chrome
2^53 + 1 = 9007199254740992
jsonDecode("9007199254740993") = 9007199254740992
1 is double: true
== -p chrome -c dart2wasm
2^53 + 1 = 9007199254740993
jsonDecode("9007199254740993") = 9007199254740993
1 is double: false
```

## GitHub Actions · demo-os, run 50523689674 (Flutter 3.47.6; slike golden napravljene lokalno na macOS-u)

Koraci imaju continue-on-error, pa GitHub svaki prijavljuje kao success; ishod je iz loga. Bez reda „##[error]“ korak je prošao.

```
testovi (macos-latest): created 2026-12-19T18:28:29Z started 2026-12-19T18:28:31Z completed 2026-12-19T18:30:59Z
testovi (windows-latest): created 2026-12-19T18:28:29Z started 2026-12-19T18:28:32Z completed 2026-12-19T18:31:50Z
testovi (ubuntu-latest): created 2026-12-19T18:28:29Z started 2026-12-19T18:28:34Z completed 2026-12-19T18:29:21Z
--- ubuntu-latest
platforma u testu | defaultTargetPlatform: TargetPlatform.android
cilj 48 x 48, varijanta Windows | tap target size of at least Size(48.0, 48.0), but found Size(108.6, 32.0)
cilj 48 x 48, varijanta Windows | tap target size of at least Size(48.0, 48.0), but found Size(146.7, 32.0)
cilj 48 x 48, varijanta Windows | ##[error]0 tests passed, 1 failed.
Platform.isWindows, varijanta Windows |   Actual: _TextWidgetFinder:<Found 0 widgets with text "Potvrda: Dokumenti\Rezervacije": []>
Platform.isWindows, varijanta Windows | ##[error]0 tests passed, 1 failed.
golden, Ahem | Golden "goldens/kartica_ahem.png": Pixel test failed, 0.24%, 1173px diff detected.
golden, Ahem | ##[error]0 tests passed, 1 failed.
golden, Roboto | Golden "goldens/kartica_roboto.png": Pixel test failed, 0.22%, 1049px diff detected.
golden, Roboto | ##[error]0 tests passed, 1 failed.
uvecan tekst | A RenderFlex overflowed by 92 pixels on the right.
uvecan tekst | ##[error]2 tests passed, 1 failed.
   korak Set up job: 18:28:35-18:28:36
   korak Run actions/checkout@v4: 18:28:36-18:28:36
   korak Run subosito/flutter-action@v2: 18:28:36-18:28:57
   korak Run flutter pub get: 18:28:57-18:28:58
   korak platforma u testu: 18:28:58-18:29:04
   korak cilj 48 x 48, bez varijante: 18:29:04-18:29:06
   korak cilj 48 x 48, varijanta Windows: 18:29:06-18:29:08
   korak cilj po platformi, varijanta Windows: 18:29:08-18:29:10
   korak Platform.isWindows, varijanta Windows: 18:29:10-18:29:12
   korak golden, Ahem: 18:29:12-18:29:14
   korak golden, Roboto: 18:29:14-18:29:16
   korak uvecan tekst: 18:29:16-18:29:18
   korak Run actions/upload-artifact@v4: 18:29:18-18:29:19
   korak Post Run subosito/flutter-action@v2: 18:29:19-18:29:19
   korak Post Run actions/checkout@v4: 18:29:19-18:29:19
   korak Complete job: 18:29:19-18:29:19
--- windows-latest
platforma u testu | defaultTargetPlatform: TargetPlatform.android
cilj 48 x 48, varijanta Windows | tap target size of at least Size(48.0, 48.0), but found Size(108.6, 32.0)
cilj 48 x 48, varijanta Windows | tap target size of at least Size(48.0, 48.0), but found Size(146.7, 32.0)
cilj 48 x 48, varijanta Windows | ##[error]0 tests passed, 1 failed.
golden, Ahem | Golden "goldens/kartica_ahem.png": Pixel test failed, 0.24%, 1173px diff detected.
golden, Ahem | ##[error]0 tests passed, 1 failed.
golden, Roboto | Golden "goldens/kartica_roboto.png": Pixel test failed, 0.20%, 952px diff detected.
golden, Roboto | ##[error]0 tests passed, 1 failed.
uvecan tekst | A RenderFlex overflowed by 92 pixels on the right.
uvecan tekst | ##[error]2 tests passed, 1 failed.
   korak Set up job: 18:28:33-18:28:37
   korak Run actions/checkout@v4: 18:28:37-18:28:46
   korak Run subosito/flutter-action@v2: 18:28:46-18:29:53
   korak Run flutter pub get: 18:29:53-18:30:35
   korak platforma u testu: 18:30:35-18:30:44
   korak cilj 48 x 48, bez varijante: 18:30:44-18:30:48
   korak cilj 48 x 48, varijanta Windows: 18:30:48-18:30:52
   korak cilj po platformi, varijanta Windows: 18:30:52-18:30:56
   korak Platform.isWindows, varijanta Windows: 18:30:56-18:31:00
   korak golden, Ahem: 18:31:00-18:31:04
   korak golden, Roboto: 18:31:04-18:31:09
   korak uvecan tekst: 18:31:09-18:31:13
   korak Run actions/upload-artifact@v4: 18:31:13-18:31:14
   korak Post Run subosito/flutter-action@v2: 18:31:14-18:31:46
   korak Post Run actions/checkout@v4: 18:31:46-18:31:48
   korak Complete job: 18:31:48-18:31:48
--- macos-latest
platforma u testu | defaultTargetPlatform: TargetPlatform.android
cilj 48 x 48, varijanta Windows | tap target size of at least Size(48.0, 48.0), but found Size(108.6, 32.0)
cilj 48 x 48, varijanta Windows | tap target size of at least Size(48.0, 48.0), but found Size(146.7, 32.0)
cilj 48 x 48, varijanta Windows | ##[error]0 tests passed, 1 failed.
Platform.isWindows, varijanta Windows |   Actual: _TextWidgetFinder:<Found 0 widgets with text "Potvrda: Dokumenti\Rezervacije": []>
Platform.isWindows, varijanta Windows | ##[error]0 tests passed, 1 failed.
golden, Ahem | Golden "goldens/kartica_ahem.png": Pixel test failed, 0.00%, 2px diff detected.
golden, Ahem | ##[error]0 tests passed, 1 failed.
golden, Roboto | Golden "goldens/kartica_roboto.png": Pixel test failed, 0.01%, 66px diff detected.
golden, Roboto | ##[error]0 tests passed, 1 failed.
uvecan tekst | A RenderFlex overflowed by 92 pixels on the right.
uvecan tekst | ##[error]2 tests passed, 1 failed.
   korak Set up job: 18:28:32-18:28:33
   korak Run actions/checkout@v4: 18:28:33-18:28:35
   korak Run subosito/flutter-action@v2: 18:28:35-18:29:42
   korak Run flutter pub get: 18:29:42-18:29:47
   korak platforma u testu: 18:29:47-18:29:53
   korak cilj 48 x 48, bez varijante: 18:29:53-18:29:55
   korak cilj 48 x 48, varijanta Windows: 18:29:55-18:29:58
   korak cilj po platformi, varijanta Windows: 18:29:58-18:30:00
   korak Platform.isWindows, varijanta Windows: 18:30:00-18:30:02
   korak golden, Ahem: 18:30:02-18:30:05
   korak golden, Roboto: 18:30:05-18:30:08
   korak uvecan tekst: 18:30:08-18:30:11
   korak Run actions/upload-artifact@v4: 18:30:11-18:30:13
   korak Post Run subosito/flutter-action@v2: 18:30:13-18:30:56
   korak Post Run actions/checkout@v4: 18:30:56-18:30:56
   korak Complete job: 18:30:56-18:30:58
```

## GitHub Actions · demo-os, run 50524496705 (Flutter 3.47.6; slike golden napravljene lokalno na macOS-u)

Koraci imaju continue-on-error, pa GitHub svaki prijavljuje kao success; ishod je iz loga. Bez reda „##[error]“ korak je prošao.

```
testovi (ubuntu-latest): created 2026-12-19T18:36:02Z started 2026-12-19T18:36:08Z completed 2026-12-19T18:37:05Z
testovi (windows-latest): created 2026-12-19T18:36:02Z started 2026-12-19T18:36:04Z completed 2026-12-19T18:38:17Z
testovi (macos-latest): created 2026-12-19T18:36:02Z started 2026-12-19T18:36:05Z completed 2026-12-19T18:37:32Z
--- ubuntu-latest
platforma u testu | defaultTargetPlatform: TargetPlatform.android
cilj 48 x 48, varijanta Windows | tap target size of at least Size(48.0, 48.0), but found Size(108.6, 32.0)
cilj 48 x 48, varijanta Windows | tap target size of at least Size(48.0, 48.0), but found Size(146.7, 32.0)
cilj 48 x 48, varijanta Windows | ##[error]0 tests passed, 1 failed.
Platform.isWindows, varijanta Windows |   Actual: _TextWidgetFinder:<Found 0 widgets with text "Potvrda: Dokumenti\Rezervacije": []>
Platform.isWindows, varijanta Windows | ##[error]0 tests passed, 1 failed.
golden, Ahem | Golden "goldens/kartica_ahem.png": Pixel test failed, 0.24%, 1173px diff detected.
golden, Ahem | ##[error]0 tests passed, 1 failed.
golden, Roboto | Golden "goldens/kartica_roboto.png": Pixel test failed, 0.22%, 1049px diff detected.
golden, Roboto | ##[error]0 tests passed, 1 failed.
uvecan tekst | A RenderFlex overflowed by 92 pixels on the right.
uvecan tekst | ##[error]2 tests passed, 1 failed.
   korak Set up job: 18:36:09-18:36:10
   korak Run actions/checkout@v4: 18:36:10-18:36:11
   korak Run subosito/flutter-action@v2: 18:36:11-18:36:36
   korak Run flutter pub get: 18:36:36-18:36:37
   korak platforma u testu: 18:36:37-18:36:44
   korak cilj 48 x 48, bez varijante: 18:36:44-18:36:46
   korak cilj 48 x 48, varijanta Windows: 18:36:46-18:36:49
   korak cilj po platformi, varijanta Windows: 18:36:49-18:36:51
   korak Platform.isWindows, varijanta Windows: 18:36:51-18:36:54
   korak golden, Ahem: 18:36:54-18:36:56
   korak golden, Roboto: 18:36:56-18:36:58
   korak uvecan tekst: 18:36:58-18:37:01
   korak Run actions/upload-artifact@v4: 18:37:01-18:37:02
   korak Post Run subosito/flutter-action@v2: 18:37:02-18:37:02
   korak Post Run actions/checkout@v4: 18:37:02-18:37:03
   korak Complete job: 18:37:03-18:37:03
--- windows-latest
platforma u testu | defaultTargetPlatform: TargetPlatform.android
cilj 48 x 48, varijanta Windows | tap target size of at least Size(48.0, 48.0), but found Size(108.6, 32.0)
cilj 48 x 48, varijanta Windows | tap target size of at least Size(48.0, 48.0), but found Size(146.7, 32.0)
cilj 48 x 48, varijanta Windows | ##[error]0 tests passed, 1 failed.
golden, Ahem | Golden "goldens/kartica_ahem.png": Pixel test failed, 0.24%, 1173px diff detected.
golden, Ahem | ##[error]0 tests passed, 1 failed.
golden, Roboto | Golden "goldens/kartica_roboto.png": Pixel test failed, 0.20%, 952px diff detected.
golden, Roboto | ##[error]0 tests passed, 1 failed.
uvecan tekst | A RenderFlex overflowed by 92 pixels on the right.
uvecan tekst | ##[error]2 tests passed, 1 failed.
   korak Set up job: 18:36:05-18:36:06
   korak Run actions/checkout@v4: 18:36:06-18:36:12
   korak Run subosito/flutter-action@v2: 18:36:12-18:37:25
   korak Run flutter pub get: 18:37:25-18:37:28
   korak platforma u testu: 18:37:28-18:37:39
   korak cilj 48 x 48, bez varijante: 18:37:39-18:37:44
   korak cilj 48 x 48, varijanta Windows: 18:37:44-18:37:49
   korak cilj po platformi, varijanta Windows: 18:37:49-18:37:54
   korak Platform.isWindows, varijanta Windows: 18:37:54-18:37:58
   korak golden, Ahem: 18:37:58-18:38:03
   korak golden, Roboto: 18:38:03-18:38:08
   korak uvecan tekst: 18:38:08-18:38:12
   korak Run actions/upload-artifact@v4: 18:38:12-18:38:13
   korak Post Run subosito/flutter-action@v2: 18:38:13-18:38:14
   korak Post Run actions/checkout@v4: 18:38:14-18:38:16
   korak Complete job: 18:38:16-18:38:16
--- macos-latest
platforma u testu | defaultTargetPlatform: TargetPlatform.android
cilj 48 x 48, varijanta Windows | tap target size of at least Size(48.0, 48.0), but found Size(108.6, 32.0)
cilj 48 x 48, varijanta Windows | tap target size of at least Size(48.0, 48.0), but found Size(146.7, 32.0)
cilj 48 x 48, varijanta Windows | ##[error]0 tests passed, 1 failed.
Platform.isWindows, varijanta Windows |   Actual: _TextWidgetFinder:<Found 0 widgets with text "Potvrda: Dokumenti\Rezervacije": []>
Platform.isWindows, varijanta Windows | ##[error]0 tests passed, 1 failed.
golden, Ahem | Golden "goldens/kartica_ahem.png": Pixel test failed, 0.00%, 2px diff detected.
golden, Ahem | ##[error]0 tests passed, 1 failed.
golden, Roboto | Golden "goldens/kartica_roboto.png": Pixel test failed, 0.01%, 66px diff detected.
golden, Roboto | ##[error]0 tests passed, 1 failed.
uvecan tekst | A RenderFlex overflowed by 92 pixels on the right.
uvecan tekst | ##[error]2 tests passed, 1 failed.
   korak Set up job: 18:36:05-18:36:07
   korak Run actions/checkout@v4: 18:36:07-18:36:09
   korak Run subosito/flutter-action@v2: 18:36:09-18:36:55
   korak Run flutter pub get: 18:36:55-18:36:57
   korak platforma u testu: 18:36:57-18:37:07
   korak cilj 48 x 48, bez varijante: 18:37:07-18:37:10
   korak cilj 48 x 48, varijanta Windows: 18:37:10-18:37:13
   korak cilj po platformi, varijanta Windows: 18:37:13-18:37:15
   korak Platform.isWindows, varijanta Windows: 18:37:15-18:37:18
   korak golden, Ahem: 18:37:18-18:37:21
   korak golden, Roboto: 18:37:21-18:37:24
   korak uvecan tekst: 18:37:24-18:37:27
   korak Run actions/upload-artifact@v4: 18:37:27-18:37:28
   korak Post Run subosito/flutter-action@v2: 18:37:28-18:37:29
   korak Post Run actions/checkout@v4: 18:37:29-18:37:29
   korak Complete job: 18:37:29-18:37:30
```

## GitHub Actions · ci (ubuntu-latest)

```
run 50523534908
zajednicki-kod success: created 18:26:57 started 18:27:04 completed 18:28:21
   Run subosito/flutter-action@v2: 18:27:07-18:27:49
   Run dart pub get: 18:27:49-18:27:50
   VM: 18:27:50-18:28:00
   Chrome, dart2js: 18:28:00-18:28:07
   Chrome, dart2wasm: 18:28:07-18:28:12
   Post Run subosito/flutter-action@v2: 18:28:12-18:28:20
ekrani success: created 18:26:57 started 18:27:03 completed 18:28:03
   Run subosito/flutter-action@v2: 18:27:05-18:27:39
   Run flutter pub get: 18:27:39-18:27:43
   widget testovi: 18:27:43-18:27:51
   Post Run subosito/flutter-action@v2: 18:27:51-18:28:01
run 50523655395
zajednicki-kod success: created 18:28:07 started 18:28:14 completed 18:29:07
   Run subosito/flutter-action@v2: 18:28:17-18:28:38
   Run dart pub get: 18:28:38-18:28:39
   VM: 18:28:39-18:28:46
   Chrome, dart2js: 18:28:46-18:29:00
   Chrome, dart2wasm: 18:29:00-18:29:04
   Post Run subosito/flutter-action@v2: 18:29:04-18:29:04
ekrani success: created 18:28:07 started 18:28:15 completed 18:28:49
   Run subosito/flutter-action@v2: 18:28:18-18:28:36
   Run flutter pub get: 18:28:36-18:28:37
   widget testovi: 18:28:37-18:28:47
   Post Run subosito/flutter-action@v2: 18:28:47-18:28:47
```

## Golden: gde se slike razlikuju (artefakti run-a 50523689674, Python/PIL na masterImage i testImage)

```
ubuntu ahem: slika 800x600, okvir razlike (142, 287, 661, 308), piksela 1170, najveća razlika kanala 100
ubuntu roboto: slika 800x600, okvir razlike (142, 287, 660, 306), piksela 1049, najveća razlika kanala 194
windows ahem: slika 800x600, okvir razlike (142, 287, 661, 308), piksela 1170, najveća razlika kanala 116
windows roboto: slika 800x600, okvir razlike (142, 287, 660, 306), piksela 952, najveća razlika kanala 159
macos ahem: slika 800x600, okvir razlike (146, 302, 158, 303), piksela 2, najveća razlika kanala 3
macos roboto: slika 800x600, okvir razlike (146, 295, 658, 305), piksela 64, najveća razlika kanala 24
Komparator (flutter_test/lib/src/_goldens_io.dart:237–262): piksel se broji ako je zbir razlika R, G, B i A različit od 0; „if (pixelDiffCount > 0)“ vraća passed: false. Prag ne postoji.
```

## M7b · isti testovi sa setUp (svaki test pravi svoj raspored)

```
$ for s in 1..100: dart test --test-randomize-ordering-seed=$s test/redosled_ispravljen_test.dart
ispravljen, semena 1..100, pada: 0
```

## M8b · ista kartica sa fontom Ahem, širina 360, uvećanje 1,0 (lokalno)

```
$ flutter test test/ahem_sirina_test.dart
A RenderFlex overflowed by 144 pixels on the right.
00:00 +0 -1: Some tests failed.
Isti ekran sa fontom Roboto (M8, uvećanje 1,0) ne preliva.
```

## M6b i M10b · ista trajanja, 10 pokretanja (lokalno, toplo: build u kešu, emulator i chromedriver rade)

Komanda se meri cela, sa prevođenjem; jedan red po pokretanju (Python time.perf_counter). Zajednički kôd: 6 testova (3 primera i 3 iz redosled_ispravljen_test.dart); widget: 3 testa.

```
dart test -x demo -p vm (1): 0.82 s, izlaz 0, +6: All tests passed!
dart test -x demo -p vm (2): 0.67 s, izlaz 0, +6: All tests passed!
dart test -x demo -p vm (3): 0.69 s, izlaz 0, +6: All tests passed!
dart test -x demo -p vm (4): 0.64 s, izlaz 0, +6: All tests passed!
dart test -x demo -p vm (5): 0.66 s, izlaz 0, +6: All tests passed!
dart test -x demo -p vm (6): 0.70 s, izlaz 0, +6: All tests passed!
dart test -x demo -p vm (7): 0.65 s, izlaz 0, +6: All tests passed!
dart test -x demo -p vm (8): 0.64 s, izlaz 0, +6: All tests passed!
dart test -x demo -p vm (9): 0.68 s, izlaz 0, +6: All tests passed!
dart test -x demo -p vm (10): 0.72 s, izlaz 0, +6: All tests passed!
== dart test -x demo -p vm: medijana 0.67 s, najmanje 0.64, najviše 0.82, n=10
dart test -x demo -p chrome (1): 2.86 s, izlaz 0, +6: All tests passed!
dart test -x demo -p chrome (2): 2.64 s, izlaz 0, +6: All tests passed!
dart test -x demo -p chrome (3): 2.68 s, izlaz 0, +6: All tests passed!
dart test -x demo -p chrome (4): 2.74 s, izlaz 0, +6: All tests passed!
dart test -x demo -p chrome (5): 2.75 s, izlaz 0, +6: All tests passed!
dart test -x demo -p chrome (6): 2.69 s, izlaz 0, +6: All tests passed!
dart test -x demo -p chrome (7): 2.62 s, izlaz 0, +6: All tests passed!
dart test -x demo -p chrome (8): 2.59 s, izlaz 0, +6: All tests passed!
dart test -x demo -p chrome (9): 2.57 s, izlaz 0, +6: All tests passed!
dart test -x demo -p chrome (10): 2.57 s, izlaz 0, +6: All tests passed!
== dart test -x demo -p chrome: medijana 2.66 s, najmanje 2.57, najviše 2.86, n=10
dart test -x demo -p chrome -c dart2wasm (1): 2.02 s, izlaz 0, +6: All tests passed!
dart test -x demo -p chrome -c dart2wasm (2): 2.00 s, izlaz 0, +6: All tests passed!
dart test -x demo -p chrome -c dart2wasm (3): 1.98 s, izlaz 0, +6: All tests passed!
dart test -x demo -p chrome -c dart2wasm (4): 1.99 s, izlaz 0, +6: All tests passed!
dart test -x demo -p chrome -c dart2wasm (5): 2.01 s, izlaz 0, +6: All tests passed!
dart test -x demo -p chrome -c dart2wasm (6): 2.00 s, izlaz 0, +6: All tests passed!
dart test -x demo -p chrome -c dart2wasm (7): 2.61 s, izlaz 0, +6: All tests passed!
dart test -x demo -p chrome -c dart2wasm (8): 2.04 s, izlaz 0, +6: All tests passed!
dart test -x demo -p chrome -c dart2wasm (9): 2.02 s, izlaz 0, +6: All tests passed!
dart test -x demo -p chrome -c dart2wasm (10): 2.02 s, izlaz 0, +6: All tests passed!
== dart test -x demo -p chrome -c dart2wasm: medijana 2.01 s, najmanje 1.98, najviše 2.61, n=10
flutter test -x "demo || golden" (1): 2.51 s, izlaz 0, 00:00 +3: All tests passed!
flutter test -x "demo || golden" (2): 1.85 s, izlaz 0, 00:00 +3: All tests passed!
flutter test -x "demo || golden" (3): 1.86 s, izlaz 0, 00:00 +3: All tests passed!
flutter test -x "demo || golden" (4): 1.89 s, izlaz 0, 00:00 +3: All tests passed!
flutter test -x "demo || golden" (5): 1.85 s, izlaz 0, 00:00 +3: All tests passed!
flutter test -x "demo || golden" (6): 1.86 s, izlaz 0, 00:00 +3: All tests passed!
flutter test -x "demo || golden" (7): 1.77 s, izlaz 0, 00:00 +3: All tests passed!
flutter test -x "demo || golden" (8): 2.04 s, izlaz 0, 00:00 +3: All tests passed!
flutter test -x "demo || golden" (9): 1.85 s, izlaz 0, 00:00 +3: All tests passed!
flutter test -x "demo || golden" (10): 1.83 s, izlaz 0, 00:00 +3: All tests passed!
== flutter test -x "demo || golden": medijana 1.86 s, najmanje 1.77, najviše 2.51, n=10
flutter test integration_test/tok_test.dart -d macos (1): 16.97 s, izlaz 0, 00:00 +1: All tests passed!
flutter test integration_test/tok_test.dart -d macos (2): 14.53 s, izlaz 0, 00:00 +1: All tests passed!
flutter test integration_test/tok_test.dart -d macos (3): 14.50 s, izlaz 0, 00:00 +1: All tests passed!
flutter test integration_test/tok_test.dart -d macos (4): 15.13 s, izlaz 0, 00:00 +1: All tests passed!
flutter test integration_test/tok_test.dart -d macos (5): 17.09 s, izlaz 0, 00:00 +1: All tests passed!
flutter test integration_test/tok_test.dart -d macos (6): 13.39 s, izlaz 0, 00:00 +1: All tests passed!
flutter test integration_test/tok_test.dart -d macos (7): 13.92 s, izlaz 0, 00:00 +1: All tests passed!
flutter test integration_test/tok_test.dart -d macos (8): 14.46 s, izlaz 0, 00:00 +1: All tests passed!
flutter test integration_test/tok_test.dart -d macos (9): 14.73 s, izlaz 0, 00:00 +1: All tests passed!
flutter test integration_test/tok_test.dart -d macos (10): 14.01 s, izlaz 0, 00:00 +1: All tests passed!
== flutter test integration_test/tok_test.dart -d macos: medijana 14.51 s, najmanje 13.39, najviše 17.09, n=10
flutter drive … -d web-server (chromedriver --port=4444) (1): 14.32 s, izlaz 0, All tests passed.
flutter drive … -d web-server (chromedriver --port=4444) (2): 14.49 s, izlaz 0, All tests passed.
flutter drive … -d web-server (chromedriver --port=4444) (3): 14.40 s, izlaz 0, All tests passed.
flutter drive … -d web-server (chromedriver --port=4444) (4): 14.82 s, izlaz 0, All tests passed.
flutter drive … -d web-server (chromedriver --port=4444) (5): 14.11 s, izlaz 0, All tests passed.
flutter drive … -d web-server (chromedriver --port=4444) (6): 17.38 s, izlaz 0, All tests passed.
flutter drive … -d web-server (chromedriver --port=4444) (7): 13.99 s, izlaz 0, All tests passed.
flutter drive … -d web-server (chromedriver --port=4444) (8): 13.95 s, izlaz 0, All tests passed.
flutter drive … -d web-server (chromedriver --port=4444) (9): 13.98 s, izlaz 0, All tests passed.
flutter drive … -d web-server (chromedriver --port=4444) (10): 13.86 s, izlaz 0, All tests passed.
== flutter drive … -d web-server (chromedriver --port=4444): medijana 14.22 s, najmanje 13.86, najviše 17.38, n=10
flutter drive … -d emulator-5580 (1): 9.01 s, izlaz 0, All tests passed.
flutter drive … -d emulator-5580 (2): 8.98 s, izlaz 0, All tests passed.
flutter drive … -d emulator-5580 (3): 7.54 s, izlaz 0, All tests passed.
flutter drive … -d emulator-5580 (4): 7.92 s, izlaz 0, All tests passed.
flutter drive … -d emulator-5580 (5): 9.60 s, izlaz 0, All tests passed.
flutter drive … -d emulator-5580 (6): 9.35 s, izlaz 0, All tests passed.
flutter drive … -d emulator-5580 (7): 9.20 s, izlaz 0, All tests passed.
flutter drive … -d emulator-5580 (8): 9.29 s, izlaz 0, I/flutter (10717): 00:01 +2: All tests passed!
flutter drive … -d emulator-5580 (9): 8.38 s, izlaz 0, All tests passed.
flutter drive … -d emulator-5580 (10): 8.13 s, izlaz 0, All tests passed.
== flutter drive … -d emulator-5580: medijana 8.99 s, najmanje 7.54, najviše 9.60, n=10
```

## M5c · koji font crta flutter test (lokalno, 19. 12. 2026, MacBook Pro, Flutter 3.47.6)

Privremeni test u `testovi_demo/test/` (posle merenja obrisan): `TextPainter` sa slovom „A“, `fontSize: 100`, osnovna linija (`computeDistanceToActualBaseline`).

```
00:00 +0: font testa
fontFamily: null -> osnovna linija 75.0
fontFamily: Roboto -> osnovna linija 75.0
fontFamily: FlutterTest -> osnovna linija 75.0
fontFamily: Ahem -> osnovna linija 80.00030517578125
00:00 +1: All tests passed!
```

Bez zadate porodice i sa neučitanim „Roboto“ crta se FlutterTest (ascent 0,75 em), ne Ahem (0,8 em). Golden i preliv iz M5 i M8 izmereni su tim fontom; u izlazima do 19. 12. 2026. isti testovi i fajlovi nose stari naziv „Ahem“ (`kartica_ahem.png`, `ahem_sirina_test.dart`), a sada se zovu `kartica_flutter_test.png` i `sirina_test.dart`.

## M11 · ručni mutanti u paketu rezervacija (lokalno, 23. 12. 2026, MacBook Pro, Dart 3.13.5)

Skripta `mutanti/mutanti.py` kopira `rezervacije` u radni direktorijum, ugradi ispravku sa slajda „Svojstvo niza operacija“ (`otkazi` traži ključ u `_aktivne`) kao ispravan kôd, pa za svaki mutant zameni jedan red i pokrene `dart test -p vm` za svaki fajl testova. Test „ubija“ mutanta kada padne.

Prvo pokretanje, testovi `test/primeri_test.dart` (3 primera) i `test/raspored_test.dart` (svojstvo, 1000 nizova, seme 13):

```
$ python3 mutanti/mutanti.py /tmp/mut1
ispravljen kôd: primeri prolazi, svojstvo prolazi
mutant 1 (bez provere zauzetog stola): ubio ga je: primeri, svojstvo
mutant 2 (id počinje od 2): ubio ga je: primeri
mutant 3 (otkazivanje ne oslobađa sto): ubio ga je: primeri
mutant 4 (otkazivanje traži i među otkazanim): ubio ga je: svojstvo
mutant 5 (otkazana ostaje aktivna): ubio ga je: svojstvo
mutant 6 (termin se ne gleda): preživeo
ubijeno 5 od 6
python3 mutanti/mutanti.py  9.36s user 4.70s system 32% cpu 42.867 total
```

Mutanti (jedan red u `lib/src/raspored.dart`):

| # | Original | Mutant |
|---|---|---|
| 1 | `if (!_zauzeto.add(kljuc)) return null;` | `_zauzeto.add(kljuc);` |
| 2 | `final id = _sledeciId++;` | `final id = ++_sledeciId;` |
| 3 | `_zauzeto.remove(kljuc);` | red obrisan |
| 4 | `final kljuc = _aktivne[id];` | `final kljuc = _sve[id];` (greška iz M1, slučaj 424) |
| 5 | `_aktivne.remove(id);` | red obrisan |
| 6 | `final kljuc = 'sto $sto, $termin';` | `final kljuc = 'sto $sto';` |

Posle dodatog primera `test/termin_test.dart` („isti sto se daje u drugom terminu“: `rezervisi(1, '19:00')` je 1, `rezervisi(1, '21:00')` je 2):

```
$ dart test -p vm test/termin_test.dart
+1: All tests passed!
$ python3 mutanti/mutanti.py /tmp/mut2
ispravljen kôd: primeri prolazi, svojstvo prolazi, primer: isti sto u drugom terminu prolazi
mutant 1 (bez provere zauzetog stola): ubio ga je: primeri, svojstvo
mutant 2 (id počinje od 2): ubio ga je: primeri, primer: isti sto u drugom terminu
mutant 3 (otkazivanje ne oslobađa sto): ubio ga je: primeri
mutant 4 (otkazivanje traži i među otkazanim): ubio ga je: svojstvo
mutant 5 (otkazana ostaje aktivna): ubio ga je: svojstvo
mutant 6 (termin se ne gleda): ubio ga je: primer: isti sto u drugom terminu
ubijeno 6 od 6
python3 mutanti/mutanti.py  12.77s user 5.39s system 52% cpu 34.305 total
```

## M13 · test arhitekture: dart:io samo u lib/platforma/ (lokalno, 23. 12. 2026, MacBook Pro, Flutter 3.47.6)

Test `testovi_demo/test/arhitektura_test.dart` (oznaka `demo`) čita svaki fajl u `lib/` van `lib/platforma/` i traži red koji počinje sa `import 'dart:io'`. Putanja se uzima iz `fajl.uri.path`. Izlaz ispod je iz konačne verzije testa (pokrenuto u 16:18, bez provere nastavka `.dart`, jer `lib/` ima samo `.dart` fajlove); prva verzija, sa tom proverom, dala je isti izlaz.

Sadašnji kôd demoa (`lib/ekran.dart` uvozi `dart:io` zbog `Platform.isWindows`):

```
$ flutter test test/arhitektura_test.dart
00:00 +0: arhitektura: dart:io samo u lib/platforma/
00:00 +0 -1: arhitektura: dart:io samo u lib/platforma/ [E]
  Expected: empty
    Actual: ['lib/ekran.dart: import \'dart:io\' show Platform;']
  
  package:matcher                                     expect
  package:flutter_test/src/widget_tester.dart 473:18  expect
  test/arhitektura_test.dart 16:5                     main.<fn>
  
00:00 +0 -1: Some tests failed.
```

Ispravka (fajlovi u `arhitektura/ispravka/`): `lib/platforma/putanje.dart` daje `razdvajac` (`r'\'` na Windows-u, inače `/`) i jedini uvozi `dart:io`; `MestoPotvrde` dobija `razdvajac` kao parametar; test sa varijantom Windows prosleđuje `r'\'`.

```
$ flutter test test/arhitektura_test.dart test/platforma_test.dart
00:00 +0: …/test/arhitektura_test.dart: arhitektura: dart:io samo u lib/platforma/
00:00 +1: …/test/platforma_test.dart: platforma u testu
defaultTargetPlatform: TargetPlatform.android
00:00 +2: …/test/platforma_test.dart: kao Windows: potvrda se čuva u Dokumenti\Rezervacije (variant: TargetPlatform.windows)
00:00 +3: All tests passed!
```

Isti test sa varijantom Windows pre ispravke prolazi samo na runner-u sa Windows-om (M4, GitHub Actions); posle ispravke prolazi na macOS-u.

**Ponovo 23. 12. u 16:45**, test prepisan običnim petljama (`for` sa `continue`, `prekrsaji.add`), kako je na slajdu 23:
```
$ flutter test test/arhitektura_test.dart
00:00 +0 -1: arhitektura: dart:io samo u lib/platforma/ [E]
  Expected: empty
    Actual: ['lib/ekran.dart: import \'dart:io\' show Platform;']
…
00:00 +0 -1: Some tests failed.
$ flutter test test/arhitektura_test.dart test/platforma_test.dart   # sa ispravkom
00:00 +3: All tests passed!
```
