import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:calcumate/features/math_science/data/math_science_calc.dart';
import 'package:calcumate/core/widgets/number_input_field.dart';
import 'package:calcumate/core/widgets/result_display.dart';

class MathScienceScreen extends StatefulWidget {
  const MathScienceScreen({super.key});

  @override
  State<MathScienceScreen> createState() => _MathScienceScreenState();
}

class _MathScienceScreenState extends State<MathScienceScreen> {
  String _selectedCalc = 'freefall';
  Map<String, String> _results = {};

  final _aCtrl = TextEditingController();
  final _bCtrl = TextEditingController();
  final _cCtrl = TextEditingController();
  String _tempUnit = 'C';

  @override
  void dispose() {
    _aCtrl.dispose();
    _bCtrl.dispose();
    _cCtrl.dispose();
    super.dispose();
  }

  void _calculate() {
    final a = double.tryParse(_aCtrl.text) ?? 0;
    final b = double.tryParse(_bCtrl.text) ?? 0;
    final c = double.tryParse(_cCtrl.text) ?? 0;

    setState(() {
      switch (_selectedCalc) {
        case 'freefall':
          _results = MathScienceCalc.freeFall(height: a);
          break;
        case 'projectile':
          _results = MathScienceCalc.projectile(velocity: a, angleDeg: b);
          break;
        case 'ohms':
          _results = MathScienceCalc.ohmsLaw(
            voltage: a > 0 ? a : null,
            current: b > 0 ? b : null,
            resistance: c > 0 ? c : null,
          );
          break;
        case 'temperature':
          _results = MathScienceCalc.temperatureConvert(
            value: a,
            fromUnit: _tempUnit,
          );
          break;
        case 'quadratic':
          _results = MathScienceCalc.quadratic(a: a, b: b, c: c);
          break;
      }
    });
  }

  void _clear() {
    _aCtrl.clear();
    _bCtrl.clear();
    _cCtrl.clear();
    setState(() => _results = {});
  }

  List<Widget> _buildInputs() {
    switch (_selectedCalc) {
      case 'freefall':
        return [
          NumberInputField(label: 'Height', controller: _aCtrl, suffix: 'm'),
        ];
      case 'projectile':
        return [
          NumberInputField(label: 'Initial velocity', controller: _aCtrl, suffix: 'm/s'),
          const SizedBox(height: 12),
          NumberInputField(label: 'Launch angle', controller: _bCtrl, suffix: '°'),
        ];
      case 'ohms':
        return [
          NumberInputField(label: 'Voltage (optional)', controller: _aCtrl, suffix: 'V'),
          const SizedBox(height: 12),
          NumberInputField(label: 'Current (optional)', controller: _bCtrl, suffix: 'A'),
          const SizedBox(height: 12),
          NumberInputField(label: 'Resistance (optional)', controller: _cCtrl, suffix: 'Ω'),
        ];
      case 'temperature':
        return [
          NumberInputField(label: 'Temperature', controller: _aCtrl),
          const SizedBox(height: 12),
          SegmentedButton<String>(
            segments: const [
              ButtonSegment(value: 'C', label: Text('°C')),
              ButtonSegment(value: 'F', label: Text('°F')),
              ButtonSegment(value: 'K', label: Text('K')),
            ],
            selected: {_tempUnit},
            onSelectionChanged: (v) => setState(() => _tempUnit = v.first),
          ),
        ];
      case 'quadratic':
        return [
          NumberInputField(label: 'a (x² coefficient)', controller: _aCtrl),
          const SizedBox(height: 12),
          NumberInputField(label: 'b (x coefficient)', controller: _bCtrl),
          const SizedBox(height: 12),
          NumberInputField(label: 'c (constant)', controller: _cCtrl),
        ];
      default:
        return [];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Math & Science'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SegmentedButton<String>(
                segments: const [
                  ButtonSegment(value: 'freefall', label: Text('Free Fall')),
                  ButtonSegment(value: 'projectile', label: Text('Projectile')),
                  ButtonSegment(value: 'ohms', label: Text("Ohm's Law")),
                  ButtonSegment(value: 'temperature', label: Text('Temp')),
                  ButtonSegment(value: 'quadratic', label: Text('Quadratic')),
                ],
                selected: {_selectedCalc},
                onSelectionChanged: (v) {
                  _clear();
                  setState(() => _selectedCalc = v.first);
                },
              ),
            ),
            const SizedBox(height: 24),
            ..._buildInputs(),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: FilledButton.icon(
                    onPressed: _calculate,
                    icon: const Icon(Icons.calculate),
                    label: const Text('Calculate'),
                  ),
                ),
                const SizedBox(width: 12),
                OutlinedButton(
                  onPressed: _clear,
                  child: const Text('Clear'),
                ),
              ],
            ),
            const SizedBox(height: 20),
            ResultDisplay(results: _results)
                .animate(target: _results.isNotEmpty ? 1 : 0)
                .fadeIn(duration: 300.ms)
                .slideY(begin: 0.1),
          ],
        ),
      ),
    );
  }
}
