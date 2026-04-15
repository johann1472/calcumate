import 'package:flutter_test/flutter_test.dart';
import 'package:calcumate/features/home_diy/data/home_diy_calc.dart';
import 'package:calcumate/features/math_science/data/math_science_calc.dart';

void main() {
  group('HomeDiyCalc', () {
    test('paintCalculator returns correct keys', () {
      final result = HomeDiyCalc.paintCalculator(
        length: 5,
        width: 4,
        height: 2.5,
      );
      expect(result.containsKey('Wall area'), isTrue);
      expect(result.containsKey('Paint needed'), isTrue);
    });

    test('flooringCalculator computes area', () {
      final result = HomeDiyCalc.flooringCalculator(length: 5, width: 4);
      expect(result['Room area'], '20.00 m²');
    });
  });

  group('MathScienceCalc', () {
    test('freeFall returns no duplicate keys', () {
      final result = MathScienceCalc.freeFall(height: 100);
      expect(result.keys.toSet().length, result.keys.length);
    });

    test('temperatureConvert boiling point', () {
      final result = MathScienceCalc.temperatureConvert(value: 100, fromUnit: 'C');
      expect(result['Fahrenheit'], '212.00 °F');
    });

    test('quadratic real roots', () {
      final result = MathScienceCalc.quadratic(a: 1, b: -3, c: 2);
      expect(result.containsKey('Root x₁'), isTrue);
      expect(result.containsKey('Root x₂'), isTrue);
    });
  });
}
