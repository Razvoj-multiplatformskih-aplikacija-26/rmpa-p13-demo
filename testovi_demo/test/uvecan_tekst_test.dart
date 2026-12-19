import 'package:flutter_test/flutter_test.dart';

import 'pomocno.dart';

final uvecanje = ValueVariant<double>({1.0, 1.3, 2.0});

void main() {
  testWidgets('kartica stane na ekran širok 360', (tester) async {
    await ucitajRoboto();
    await tester.pumpWidget(kartica(sirina: 360, font: 'Roboto', uvecanje: uvecanje.currentValue!));
  }, variant: uvecanje, tags: 'demo');
}
