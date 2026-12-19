import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:testovi_demo/ekran.dart';

void main() {
  testWidgets('dugmad imaju cilj od bar 48 × 48', (tester) async {
    final semantika = tester.ensureSemantics();
    await tester.pumpWidget(const MaterialApp(home: EkranRezervacije()));
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    semantika.dispose();
  });

  testWidgets('kao Windows: dugmad imaju cilj od bar 48 × 48', (tester) async {
    final semantika = tester.ensureSemantics();
    await tester.pumpWidget(const MaterialApp(home: EkranRezervacije()));
    await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
    semantika.dispose();
  }, variant: TargetPlatformVariant.only(TargetPlatform.windows), tags: 'demo');

  testWidgets('cilj po platformi: 48 × 48 na mobilnom, 24 × 24 na desktopu', (tester) async {
    final semantika = tester.ensureSemantics();
    await tester.pumpWidget(const MaterialApp(home: EkranRezervacije()));
    final desktop = {TargetPlatform.windows, TargetPlatform.macOS, TargetPlatform.linux}
        .contains(defaultTargetPlatform);
    await expectLater(
      tester,
      meetsGuideline(desktop
          ? const MinimumTapTargetGuideline(
              size: Size(24, 24), link: 'https://www.w3.org/TR/WCAG22/#target-size-minimum')
          : androidTapTargetGuideline),
    );
    semantika.dispose();
  }, variant: TargetPlatformVariant.only(TargetPlatform.windows));
}
