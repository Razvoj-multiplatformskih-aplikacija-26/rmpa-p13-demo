import 'package:flutter_test/flutter_test.dart';

import 'pomocno.dart';

void main() {
  testWidgets('kartica sa fontom FlutterTest na ekranu širokom 360', (tester) async {
    await tester.pumpWidget(kartica(sirina: 360));
  }, tags: 'demo');
}
