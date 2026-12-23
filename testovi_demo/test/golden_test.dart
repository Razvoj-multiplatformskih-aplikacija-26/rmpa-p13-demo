import 'package:flutter_test/flutter_test.dart';
import 'package:testovi_demo/ekran.dart';

import 'pomocno.dart';

void main() {
  testWidgets('kartica sa podrazumevanim fontom testa (FlutterTest)', (tester) async {
    await tester.pumpWidget(kartica(sirina: 560));
    await expectLater(find.byType(KarticaRezervacije), matchesGoldenFile('goldens/kartica_flutter_test.png'));
  }, tags: 'golden');

  testWidgets('kartica sa fontom Roboto', (tester) async {
    await ucitajRoboto();
    await tester.pumpWidget(kartica(sirina: 560, font: 'Roboto'));
    await expectLater(find.byType(KarticaRezervacije), matchesGoldenFile('goldens/kartica_roboto.png'));
  }, tags: ['demo', 'golden']);
}
