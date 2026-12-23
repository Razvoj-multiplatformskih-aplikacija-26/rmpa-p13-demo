import 'package:rezervacije/rezervacije.dart';
import 'package:test/test.dart';

void main() {
  test('primer: isti sto se daje u drugom terminu', () {
    final raspored = Raspored();
    expect(raspored.rezervisi(1, '19:00'), 1);
    expect(raspored.rezervisi(1, '21:00'), 2);
  });
}
