import 'package:flutter/material.dart';
import 'package:calcumate/features/electrical/data/electrical_calc.dart';
import 'package:calcumate/features/electrical/presentation/widgets/labeled_dropdown.dart';
import 'package:calcumate/core/widgets/number_input_field.dart';
import 'package:calcumate/core/widgets/result_display.dart';

class FaultLengthScreen extends StatefulWidget {
  const FaultLengthScreen({super.key});

  @override
  State<FaultLengthScreen> createState() => _FaultLengthScreenState();
}

class _FaultLengthScreenState extends State<FaultLengthScreen> {
  double _crossSection = 2.5;
  int _breakerIn = 16;
  String _characteristic = 'B';
  final _zvCtrl = TextEditingController(text: '300');
  Map<String, String> _results = {};

  static const _breakerRatings = [6, 10, 13, 16, 20, 25, 32, 40, 50, 63];

  @override
  void dispose() {
    _zvCtrl.dispose();
    super.dispose();
  }

  void _calculate() {
    final zv = double.tryParse(_zvCtrl.text) ?? 300;
    setState(() {
      _results = ElectricalCalc.maxFaultLength(
        crossSection: _crossSection,
        breakerIn: _breakerIn,
        characteristic: _characteristic,
        zvActual: zv,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          LabeledDropdown<double>(
            label: 'Cross-section (mm²)',
            value: _crossSection,
            items: {for (var cs in [1.5, 2.5, 4.0, 6.0, 10.0, 16.0]) cs: '${cs} mm²'},
            onChanged: (v) => setState(() => _crossSection = v!),
          ),
          const SizedBox(height: 12),
          LabeledDropdown<int>(
            label: 'Breaker rated current In',
            value: _breakerIn,
            items: {for (var r in _breakerRatings) r: '$r A'},
            onChanged: (v) => setState(() => _breakerIn = v!),
          ),
          const SizedBox(height: 12),
          LabeledDropdown<String>(
            label: 'Breaker characteristic',
            value: _characteristic,
            items: ElectricalCalc.charLabels,
            onChanged: (v) => setState(() => _characteristic = v!),
          ),
          const SizedBox(height: 12),
          NumberInputField(
            label: 'Impedance Zv before breaker',
            controller: _zvCtrl,
            suffix: 'mΩ',
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: _calculate,
            icon: const Icon(Icons.calculate),
            label: const Text('Calculate lmax'),
          ),
          const SizedBox(height: 16),
          ResultDisplay(results: _results),
        ],
      ),
    );
  }
}
