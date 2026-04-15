import 'dart:math';

class MathScienceCalc {
  MathScienceCalc._();

  static const double _g = 9.80665; // m/s²

  /// Free fall calculator.
  /// Given [height] in meters, calculates time and final speed.
  static Map<String, String> freeFall({required double height}) {
    if (height <= 0) return {'Error': 'Height must be positive'};
    final time = sqrt(2 * height / _g);
    final speed = _g * time;
    final speedKmh = speed * 3.6;

    return {
      'Fall time': '${time.toStringAsFixed(3)} s',
      'Final speed (m/s)': '${speed.toStringAsFixed(2)} m/s',
      'Final speed (km/h)': '${speedKmh.toStringAsFixed(2)} km/h',
    };
  }

  /// Projectile motion calculator.
  static Map<String, String> projectile({
    required double velocity,
    required double angleDeg,
  }) {
    if (velocity <= 0) return {'Error': 'Velocity must be positive'};
    final angleRad = angleDeg * pi / 180.0;
    final timeOfFlight = 2 * velocity * sin(angleRad) / _g;
    final maxHeight = pow(velocity * sin(angleRad), 2) / (2 * _g);
    final range = pow(velocity, 2) * sin(2 * angleRad) / _g;

    return {
      'Time of flight': '${timeOfFlight.toStringAsFixed(3)} s',
      'Maximum height': '${(maxHeight as double).toStringAsFixed(2)} m',
      'Range': '${(range as double).toStringAsFixed(2)} m',
    };
  }

  /// Ohm's law calculator. Provide any two of voltage, current, resistance.
  static Map<String, String> ohmsLaw({
    double? voltage,
    double? current,
    double? resistance,
  }) {
    final provided = [voltage, current, resistance]
        .where((v) => v != null && v > 0)
        .length;
    if (provided < 2) {
      return {'Error': 'Provide at least two values'};
    }

    final v = voltage ?? (current! * resistance!);
    final i = current ?? (v / resistance!);
    final r = resistance ?? (v / i);
    final power = v * i;

    return {
      'Voltage': '${v.toStringAsFixed(3)} V',
      'Current': '${i.toStringAsFixed(3)} A',
      'Resistance': '${r.toStringAsFixed(3)} Ω',
      'Power': '${power.toStringAsFixed(3)} W',
    };
  }

  /// Unit conversion: temperature.
  static Map<String, String> temperatureConvert({
    required double value,
    required String fromUnit,
  }) {
    double celsius;
    switch (fromUnit) {
      case 'C':
        celsius = value;
        break;
      case 'F':
        celsius = (value - 32) * 5.0 / 9.0;
        break;
      case 'K':
        celsius = value - 273.15;
        break;
      default:
        return {'Error': 'Unknown unit: $fromUnit'};
    }
    final fahrenheit = celsius * 9.0 / 5.0 + 32;
    final kelvin = celsius + 273.15;

    return {
      'Celsius': '${celsius.toStringAsFixed(2)} °C',
      'Fahrenheit': '${fahrenheit.toStringAsFixed(2)} °F',
      'Kelvin': '${kelvin.toStringAsFixed(2)} K',
    };
  }

  /// Simple interest calculator.
  static Map<String, String> simpleInterest({
    required double principal,
    required double rate,
    required double years,
  }) {
    final interest = principal * (rate / 100.0) * years;
    final total = principal + interest;

    return {
      'Interest': '${interest.toStringAsFixed(2)}',
      'Total amount': '${total.toStringAsFixed(2)}',
    };
  }

  /// Quadratic equation solver: ax² + bx + c = 0.
  static Map<String, String> quadratic({
    required double a,
    required double b,
    required double c,
  }) {
    if (a == 0) return {'Error': 'Coefficient a must not be zero'};
    final discriminant = b * b - 4 * a * c;

    if (discriminant > 0) {
      final x1 = (-b + sqrt(discriminant)) / (2 * a);
      final x2 = (-b - sqrt(discriminant)) / (2 * a);
      return {
        'Discriminant': discriminant.toStringAsFixed(4),
        'Root x₁': x1.toStringAsFixed(4),
        'Root x₂': x2.toStringAsFixed(4),
      };
    } else if (discriminant == 0) {
      final x = -b / (2 * a);
      return {
        'Discriminant': '0',
        'Root x': x.toStringAsFixed(4),
      };
    } else {
      final realPart = -b / (2 * a);
      final imagPart = sqrt(-discriminant) / (2 * a);
      return {
        'Discriminant': discriminant.toStringAsFixed(4),
        'Root x₁': '${realPart.toStringAsFixed(4)} + ${imagPart.toStringAsFixed(4)}i',
        'Root x₂': '${realPart.toStringAsFixed(4)} - ${imagPart.toStringAsFixed(4)}i',
      };
    }
  }
}
