@Tags(['demo'])
library;

import 'dart:convert';

import 'package:test/test.dart';

void main() {
  test('int na ovoj meti', () {
    const n = 9007199254740992;
    print('2^53 + 1 = ${n + 1}');
    print('jsonDecode("9007199254740993") = ${jsonDecode('9007199254740993')}');
    print('1 is double: ${1 is double}');
  });
}
