import 'dart:math';

/// Cable sizing and overcurrent protection calculations
/// based on DIN VDE 0298-4 / DIN VDE 0100-410.
/// Reference: ABB Technical Information 2CDC400027D0104 Rev. E (10/23)
class ElectricalCalc {
  ElectricalCalc._();

  static const List<double> crossSections = [
    1.5, 2.5, 4, 6, 10, 16, 25, 35, 50, 70, 95, 120
  ];

  static const List<String> crossSectionKeys = [
    '1.5', '2.5', '4', '6', '10', '16', '25', '35', '50', '70', '95', '120'
  ];

  // Table 2 — Iz at 30 °C, Cu, PVC 70 °C (String keys)
  static const Map<String, Map<String, double>> _izTable30 = {
    '1.5':  {'A1_2': 15.5, 'A1_3': 13.5, 'A2_2': 15.5, 'A2_3': 13.0, 'B1_2': 17.5, 'B1_3': 15.5, 'B2_2': 16.5, 'B2_3': 15.0, 'C_2': 19.5, 'C_3': 17.5, 'E_2': 22.0, 'E_3': 18.5},
    '2.5':  {'A1_2': 19.5, 'A1_3': 18.0, 'A2_2': 18.5, 'A2_3': 17.5, 'B1_2': 24.0, 'B1_3': 21.0, 'B2_2': 23.0, 'B2_3': 20.0, 'C_2': 27.0, 'C_3': 24.0, 'E_2': 30.0, 'E_3': 25.0},
    '4':    {'A1_2': 26.0, 'A1_3': 24.0, 'A2_2': 25.0, 'A2_3': 23.0, 'B1_2': 32.0, 'B1_3': 28.0, 'B2_2': 30.0, 'B2_3': 27.0, 'C_2': 36.0, 'C_3': 32.0, 'E_2': 40.0, 'E_3': 34.0},
    '6':    {'A1_2': 34.0, 'A1_3': 31.0, 'A2_2': 32.0, 'A2_3': 29.0, 'B1_2': 41.0, 'B1_3': 36.0, 'B2_2': 38.0, 'B2_3': 34.0, 'C_2': 46.0, 'C_3': 41.0, 'E_2': 51.0, 'E_3': 43.0},
    '10':   {'A1_2': 46.0, 'A1_3': 42.0, 'A2_2': 43.0, 'A2_3': 39.0, 'B1_2': 57.0, 'B1_3': 50.0, 'B2_2': 52.0, 'B2_3': 46.0, 'C_2': 63.0, 'C_3': 57.0, 'E_2': 70.0, 'E_3': 60.0},
    '16':   {'A1_2': 61.0, 'A1_3': 56.0, 'A2_2': 57.0, 'A2_3': 52.0, 'B1_2': 76.0, 'B1_3': 68.0, 'B2_2': 69.0, 'B2_3': 62.0, 'C_2': 85.0, 'C_3': 76.0, 'E_2': 94.0, 'E_3': 80.0},
    '25':   {'A1_2': 80.0, 'A1_3': 73.0, 'A2_2': 75.0, 'A2_3': 68.0, 'B1_2':101.0, 'B1_3': 89.0, 'B2_2': 90.0, 'B2_3': 80.0, 'C_2':112.0, 'C_3': 96.0, 'E_2':119.0, 'E_3':101.0},
    '35':   {'A1_2': 99.0, 'A1_3': 89.0, 'A2_2': 92.0, 'A2_3': 83.0, 'B1_2':125.0, 'B1_3':110.0, 'B2_2':111.0, 'B2_3': 99.0, 'C_2':138.0, 'C_3':119.0, 'E_2':148.0, 'E_3':126.0},
    '50':   {'A1_2':119.0, 'A1_3':108.0, 'A2_2':110.0, 'A2_3': 99.0, 'B1_2':151.0, 'B1_3':134.0, 'B2_2':133.0, 'B2_3':118.0, 'C_2':168.0, 'C_3':144.0, 'E_2':180.0, 'E_3':153.0},
    '70':   {'A1_2':151.0, 'A1_3':136.0, 'A2_2':139.0, 'A2_3':125.0, 'B1_2':192.0, 'B1_3':171.0, 'B2_2':168.0, 'B2_3':149.0, 'C_2':213.0, 'C_3':184.0, 'E_2':232.0, 'E_3':196.0},
    '95':   {'A1_2':182.0, 'A1_3':164.0, 'A2_2':167.0, 'A2_3':150.0, 'B1_2':232.0, 'B1_3':207.0, 'B2_2':201.0, 'B2_3':179.0, 'C_2':258.0, 'C_3':223.0, 'E_2':282.0, 'E_3':238.0},
    '120':  {'A1_2':210.0, 'A1_3':188.0, 'A2_2':192.0, 'A2_3':172.0, 'B1_2':269.0, 'B1_3':239.0, 'B2_2':232.0, 'B2_3':206.0, 'C_2':299.0, 'C_3':259.0, 'E_2':328.0, 'E_3':276.0},
  };

  // Table 5 — Temperature derating (base 30 °C, PVC 70 °C)
  static const Map<int, double> _tempDeratingPVC70 = {
    10: 1.22, 15: 1.17, 20: 1.12, 25: 1.06, 30: 1.00,
    35: 0.94, 40: 0.87, 45: 0.79, 50: 0.71, 55: 0.61,
    60: 0.50, 65: 0.35,
  };

  // Table 7 — Grouping derating
  static const Map<String, List<double>> _groupingFactors = {
    'bundled':                 [1.00, 0.80, 0.70, 0.65, 0.60, 0.57, 0.52, 0.48, 0.45, 0.43],
    'single_layer_touching':   [1.00, 0.85, 0.79, 0.75, 0.73, 0.72, 0.71, 0.70, 0.70, 0.70],
    'single_layer_spaced':     [1.00, 0.94, 0.90, 0.90, 0.90, 0.90, 0.90, 0.90, 0.90, 0.90],
    'ceiling_touching':        [0.95, 0.81, 0.72, 0.68, 0.66, 0.64, 0.62, 0.61, 0.61, 0.61],
    'ceiling_spaced':          [0.95, 0.85, 0.85, 0.85, 0.85, 0.85, 0.85, 0.85, 0.85, 0.85],
  };

  static const List<int> _groupingCounts = [1, 2, 3, 4, 5, 6, 8, 10, 12, 14];

  // Table 13 — Fault protection max lengths
  static const Map<String, double> _faultLengths = {
    '1.5_10_B': 137, '1.5_10_C': 64, '1.5_13_B': 103, '1.5_13_C': 47,
    '1.5_16_B': 82,  '1.5_16_C': 37, '1.5_20_B': 64,  '1.5_20_C': 27,
    '2.5_10_B': 227, '2.5_10_C': 106, '2.5_13_B': 172, '2.5_13_C': 78,
    '2.5_16_B': 137, '2.5_16_C': 61,  '2.5_20_B': 106, '2.5_20_C': 45,
    '2.5_25_B': 82,  '2.5_25_C': 33,
    '4_16_B': 218,  '4_16_C': 97,  '4_20_B': 170, '4_20_C': 73,
    '4_25_B': 131,  '4_25_C': 53,  '4_32_B': 97,  '4_32_C': 36,
    '6_16_B': 329,  '6_16_C': 146, '6_20_B': 256, '6_20_C': 109,
    '6_25_B': 197,  '6_25_C': 80,  '6_32_B': 146, '6_32_C': 54,
    '6_40_B': 109,  '6_40_C': 35,
    '10_25_B': 330, '10_25_C': 134, '10_32_B': 245, '10_32_C': 90,
    '10_40_B': 183, '10_40_C': 59,  '10_50_B': 134, '10_50_C': 34,
    '10_63_B': 93,  '10_63_C': 12,
    '16_32_B': 389, '16_32_C': 144, '16_40_B': 291, '16_40_C': 94,
    '16_50_B': 213, '16_50_C': 53,  '16_63_B': 147, '16_63_C': 19,
  };

  // Length correction factor fL (m per 10 mΩ)
  static const Map<String, double> _lengthCorrectionFactor = {
    '0.14': 0.03, '0.25': 0.05, '0.34': 0.07, '0.5': 0.11, '0.75': 0.16,
    '1': 0.21, '1.5': 0.31, '2.5': 0.50, '4': 0.81, '6': 1.22,
    '10': 2.11, '16': 3.54,
  };

  static const double rhocu70 = 0.0225;

  // ═══ LABELS ═══

  static const Map<String, String> installMethodLabels = {
    'A1': 'A1 — Insulated wall (conduit)',
    'A2': 'A2 — Insulated wall (direct)',
    'B1': 'B1 — Conduit on wall',
    'B2': 'B2 — Conduit in wall',
    'C':  'C  — Direct on wall/ceiling',
    'E':  'E  — Free air (cable tray)',
  };

  static const Map<String, String> charLabels = {
    'B': 'B — General (3–5×In)',
    'C': 'C — Motor start (5–10×In)',
    'K': 'K — Motor/Trafo (10–14×In)',
    'Z': 'Z — Control circuits (2–3×In)',
  };

  static const Map<String, String> groupingLabels = {
    'bundled': 'Bundled on wall / in conduit',
    'single_layer_touching': 'Single layer, touching',
    'single_layer_spaced': 'Single layer, spaced (d)',
    'ceiling_touching': 'Under ceiling, touching',
    'ceiling_spaced': 'Under ceiling, spaced (d)',
  };

  // ═══ HELPERS ═══

  static String _csKey(double cs) {
    if (cs == cs.roundToDouble() && cs >= 1) return cs.toInt().toString();
    return cs.toString();
  }

  static double _getTempFactor(int tempC) {
    if (_tempDeratingPVC70.containsKey(tempC)) return _tempDeratingPVC70[tempC]!;
    final temps = _tempDeratingPVC70.keys.toList()..sort();
    if (tempC < temps.first) return _tempDeratingPVC70[temps.first]!;
    if (tempC > temps.last) return _tempDeratingPVC70[temps.last]!;
    for (int i = 0; i < temps.length - 1; i++) {
      if (tempC >= temps[i] && tempC <= temps[i + 1]) {
        final t0 = temps[i], t1 = temps[i + 1];
        final f0 = _tempDeratingPVC70[t0]!, f1 = _tempDeratingPVC70[t1]!;
        return f0 + (f1 - f0) * (tempC - t0) / (t1 - t0);
      }
    }
    return 1.0;
  }

  static double _getGroupingFactor(String type, int count) {
    final factors = _groupingFactors[type];
    if (factors == null) return 1.0;
    if (count <= 1) return factors[0];
    for (int i = 0; i < _groupingCounts.length; i++) {
      if (count <= _groupingCounts[i]) return factors[i];
    }
    return factors.last;
  }

  static double _tripMultiplier(String char) {
    switch (char) {
      case 'B': return 5;
      case 'C': return 10;
      case 'K': return 14;
      case 'Z': return 3;
      default: return 5;
    }
  }

  // ═══ PUBLIC API ═══

  static double? getBaseIz(double crossSection, String method, int cores) {
    return _izTable30[_csKey(crossSection)]?['${method}_$cores'];
  }

  static Map<String, String> currentCapacity({
    required double crossSection, required String installMethod,
    required int loadedCores, int ambientTemp = 30,
    String groupingType = 'bundled', int numberOfCircuits = 1,
  }) {
    final baseIz = getBaseIz(crossSection, installMethod, loadedCores);
    if (baseIz == null) return {'Error': 'No data for this combination'};
    final tf = _getTempFactor(ambientTemp);
    final gf = _getGroupingFactor(groupingType, numberOfCircuits);
    final iz = baseIz * tf * gf;
    return {
      'Base Iz (30°C)': '${baseIz.toStringAsFixed(1)} A',
      'Temp factor (${ambientTemp}°C)': tf.toStringAsFixed(3),
      'Grouping factor ($numberOfCircuits cct)': gf.toStringAsFixed(2),
      'Effective Iz': '${iz.toStringAsFixed(1)} A',
      'Max breaker In': '${iz.floor()} A',
    };
  }

  static Map<String, String> voltageDrop({
    required double crossSection, required double operatingCurrent,
    required double cableLength, double allowedDropPercent = 3.0,
    bool threePhase = true, double voltage = 400,
  }) {
    final k = threePhase ? sqrt(3) : 2.0;
    final dv = (rhocu70 * cableLength * operatingCurrent * k) / crossSection;
    final dp = (dv / voltage) * 100;
    final ml = (allowedDropPercent / 100 * voltage * crossSection) / (rhocu70 * operatingCurrent * k);
    return {
      'Circuit': threePhase ? '3-ph ${voltage.toInt()}V' : '1-ph ${voltage.toInt()}V',
      'Voltage drop': '${dv.toStringAsFixed(2)} V (${dp.toStringAsFixed(2)}%)',
      'Status': dp <= allowedDropPercent ? '✓ OK' : '✗ Exceeds ${allowedDropPercent}%',
      'Max length for ${allowedDropPercent}%': '${ml.toStringAsFixed(1)} m',
    };
  }

  static Map<String, String> maxFaultLength({
    required double crossSection, required int breakerIn,
    required String characteristic, double zvActual = 300,
  }) {
    final csKey = _csKey(crossSection);
    final bl = _faultLengths['${csKey}_${breakerIn}_$characteristic'];
    if (bl == null) return {'Error': 'No data for this combination'};
    final fL = _lengthCorrectionFactor[csKey] ?? 0;
    final corr = (300 - zvActual) * fL / 10;
    final tm = _tripMultiplier(characteristic);
    return {
      'Breaker': '$characteristic$breakerIn',
      'Trip current Ia': '${(breakerIn * tm).toInt()} A (${tm.toInt()}×In)',
      'Base lmax (Zv=300mΩ)': '${bl.toStringAsFixed(0)} m',
      'Zv actual': '${zvActual.toStringAsFixed(0)} mΩ',
      'Correction': '${corr >= 0 ? "+" : ""}${corr.toStringAsFixed(1)} m',
      'Adjusted lmax': '${(bl + corr).toStringAsFixed(1)} m',
    };
  }

  static Map<String, String> fullSizing({
    required double operatingCurrent, required String installMethod,
    required int loadedCores, required double cableLength,
    required int breakerIn, required String characteristic,
    int ambientTemp = 30, String groupingType = 'bundled',
    int numberOfCircuits = 1, double allowedDropPercent = 3.0,
    bool threePhase = true, double voltage = 400, double zvActual = 300,
  }) {
    final tf = _getTempFactor(ambientTemp);
    final gf = _getGroupingFactor(groupingType, numberOfCircuits);
    final reqIz = operatingCurrent / (tf * gf);
    double? sel; double? eIz;
    for (final cs in crossSections) {
      final biz = getBaseIz(cs, installMethod, loadedCores);
      if (biz != null && biz >= reqIz && biz * tf * gf >= breakerIn) {
        sel = cs; eIz = biz * tf * gf; break;
      }
    }
    if (sel == null) return {'Error': 'No suitable cross-section found'};
    final ok = operatingCurrent <= breakerIn && breakerIn <= eIz!;
    final k = threePhase ? sqrt(3) : 2.0;
    final dv = (rhocu70 * cableLength * operatingCurrent * k) / sel;
    final dp = (dv / voltage) * 100;
    final mld = (allowedDropPercent / 100 * voltage * sel) / (rhocu70 * operatingCurrent * k);
    final csKey = _csKey(sel);
    final bf = _faultLengths['${csKey}_${breakerIn}_$characteristic'];
    double? af;
    if (bf != null) { af = bf + (300 - zvActual) * (_lengthCorrectionFactor[csKey] ?? 0) / 10; }
    final lim = <String, double>{'Voltage drop': mld};
    if (af != null) lim['Fault protection'] = af;
    final lf = lim.entries.reduce((a, b) => a.value < b.value ? a : b);
    return {
      'Cable': '${sel.toStringAsFixed(1)} mm² Cu',
      'Effective Iz': '${eIz!.toStringAsFixed(1)} A',
      'Ib≤In≤Iz': ok ? '✓ ${operatingCurrent}A ≤ ${breakerIn}A ≤ ${eIz.toStringAsFixed(0)}A' : '✗ FAILED',
      'Voltage drop': '${dp.toStringAsFixed(2)}% ${dp <= allowedDropPercent ? "✓" : "✗"}',
      'Max len (V-drop)': '${mld.toStringAsFixed(1)} m',
      'Max len (fault)': af != null ? '${af.toStringAsFixed(1)} m' : 'N/A',
      'Limiting': '${lf.key}: ${lf.value.toStringAsFixed(1)} m',
      'Your length': '${cableLength.toStringAsFixed(1)} m',
      'Result': cableLength <= lf.value ? '✓ Within limits' : '✗ Too long!',
    };
  }
}
