import 'package:flutter_test/flutter_test.dart';
import '../lib/calc.dart';

void main() {

  group('Calc tests', () {
    late Calc calculator;

    setUp(() {
      calculator = Calc();
    });

    test('Перевірка класу калькулятора', () {
      expect(calculator.getvalue(0), 0);
      expect(calculator.getvalue(1), -1);
      expect(calculator.getvalue(2), -12);
    });
  });
}
