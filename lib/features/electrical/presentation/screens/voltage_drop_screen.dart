import 'package:flutter/material.dart';
import 'package:calcumate/features/electrical/data/electrical_calc.dart';
import 'package:calcumate/features/electrical/presentation/widgets/labeled_dropdown.dart';
import 'package:calcumate/core/widgets/number_input_field.dart';
import 'package:calcumate/core/widgets/result_display.dart';

class VoltageDropScreen extends StatefulWidget {
  const VoltageDropScreen({super.key});

  @override
  State<VoltageDropScreen> createState() => _VoltageDropScreenState();
}

class _VoltageDropScreenState extends State<VoltageDropScreen> {
  double _crossSection = 2.5;
  bool _threePhase = true;
  double _allowedDrop = 3.0;
  final _currentCtrl = TextEditingController();
  final _lengthCtrl = TextEditingController();
  Map<String, String> _results = {};

  @override
  void dispose() {
    _currentCtrl.dispose();
    _lengthCtrl.dispose();
    super.dispose();
  }

  void _calculate() {
    final current = double.tryParse(_currentCtrl.text) ?? 0;
    final length = double.tryParse(_lengthCtrl.text) ?? 0;
    if (current <= 0 || length <= 0) return;

    setState(() {
      _results = ElectricalCalc.voltageDrop(
        crossSection: _crossSection,
        operatingCurrent: current,
        cableLength: length,
        allowedDropPercent: _allowedDrop,
        threePhase: _threePhase,
        voltage: _threePhase ? 400 : 230,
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
            items: {for (var cs in ElectricalCalc.crossSections) cs: '${cs} mm²'},
            onChanged: (v) => setState(() => _crossSection = v!),
          ),
          const SizedBox(height: 12),
          NumberInputField(label: 'Operating current Ib', controller: _currentCtrl, suffix: 'A'),
          const SizedBox(height: 12),
          NumberInputField(label: 'Cable length', controller: _lengthCtrl, suffix: 'm'),
          const SizedBox(height: 12),
          LabeledDropdown<bool>(
            label: 'Circuit type',
            value: _threePhase,
            items: {true: '3-phase (400V)', false: '1-phase (230V)'},
            onChanged: (v) => setState(() => _threePhase = v!),
          ),
          const SizedBox(height: 12),
          LabeledDropdown<double>(
            label: 'Allowed voltage drop',
            value: _allowedDrop,
            items: {1.0: '1%', 1.5: '1.5%', 2.0: '2%', 3.0: '3%', 4.0: '4%', 5.0: '5%'},
            onChanged: (v) => setState(() => _allowedDrop = v!),
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: _calculate,
            icon: const Icon(Icons.calculate),
            label: const Text('Calculate'),
          ),
          const SizedBox(height: 16),
          ResultDisplay(results: _results),
        ],
      ),
    );
  }
}
