@Tags(['demo'])
library;

import 'package:rezervacije/rezervacije.dart';
import 'package:test/test.dart';

final raspored = Raspored();

void main() {
  test('prvi gost dobija id 1', () {
    expect(raspored.rezervisi(1, '19:00'), 1);
  });

  test('zauzet sto se ne daje drugom gostu', () {
    raspored.rezervisi(2, '21:00');
    expect(raspored.rezervisi(2, '21:00'), isNull);
  });

  test('slobodan sto se daje', () {
    expect(raspored.rezervisi(3, '19:00'), isNotNull);
  });
}
