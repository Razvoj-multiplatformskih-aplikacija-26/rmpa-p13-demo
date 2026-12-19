import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:testovi_demo/ekran.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('gost potvrđuje rezervaciju', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: EkranRezervacije()));
    await tester.tap(find.text('Potvrdi'));
    await tester.pumpAndSettle();
    expect(find.text('Potvrđeno'), findsOneWidget);
    debugPrint('platforma: ${Theme.of(tester.element(find.text('Potvrđeno'))).platform}, '
        'mesto: ${tester.widget<Text>(find.descendant(of: find.byType(MestoPotvrde), matching: find.byType(Text))).data}');
  });
}
