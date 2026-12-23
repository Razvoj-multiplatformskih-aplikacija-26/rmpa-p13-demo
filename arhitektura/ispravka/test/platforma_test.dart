import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:testovi_demo/ekran.dart';

void main() {
  test('platforma u testu', () {
    debugPrint('defaultTargetPlatform: $defaultTargetPlatform');
  });

  testWidgets('kao Windows: potvrda se čuva u Dokumenti\\Rezervacije', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: Scaffold(body: MestoPotvrde(razdvajac: r'\'))));
    expect(find.text(r'Potvrda: Dokumenti\Rezervacije'), findsOneWidget);
  }, variant: TargetPlatformVariant.only(TargetPlatform.windows), tags: 'demo');
}
