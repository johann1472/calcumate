import 'package:flutter/material.dart';
import 'package:calcumate/features/electrical/data/electrical_calc.dart';
import 'package:calcumate/features/electrical/presentation/widgets/labeled_dropdown.dart';
import 'package:calcumate/core/widgets/result_display.dart';

class CurrentCapacityScreen extends StatefulWidget {
  const CurrentCapacityScreen({super.key});

  @override
  State<CurrentCapacityScreen> createState() => _CurrentCapacityScreenState();
}

class _CurrentCapacityScreenState extends State<CurrentCapacityScreen> {
  double _crossSection = 2.5;
  String _installMethod = 'C';
  int _cores = 3;
  int _ambientTemp = 30;
  String _grouping = 'bundled';
  int _circuits = 1;
  Map<String, String> _results = {};

  void _calculate() {
    setState(() {
      _results = ElectricalCalc.currentCapacity(
        crossSection: _crossSection,
        installMethod: _installMethod,
        loadedCores: _cores,
        ambientTemp: _ambientTemp,
        groupingType: _grouping,
        numberOfCircuits: _circuits,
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
          LabeledDropdown<String>(
            label: 'Installation method',
            value: _installMethod,
            items: ElectricalCalc.installMethodLabels,
            onChanged: (v) => setState(() => _installMethod = v!),
          ),
          const SizedBox(height: 12),
          LabeledDropdown<int>(
            label: 'Loaded cores',
            value: _cores,
            items: {2: '2 cores (single-phase)', 3: '3 cores (three-phase)'},
            onChanged: (v) => setState(() => _cores = v!),
          ),
          const SizedBox(height: 12),
          LabeledDropdown<int>(
            label: 'Ambient temperature',
            value: _ambientTemp,
            items: {for (var t in [10, 15, 20, 25, 30, 35, 40, 45, 50, 55, 60]) t: '$t °C'},
            onChanged: (v) => setState(() => _ambientTemp = v!),
          ),
          const SizedBox(height: 12),
          LabeledDropdown<String>(
            label: 'Grouping arrangement',
            value: _grouping,
            items: ElectricalCalc.groupingLabels,
            onChanged: (v) => setState(() => _grouping = v!),
          ),
          const SizedBox(height: 12),
          LabeledDropdown<int>(
            label: 'Number of circuits',
            value: _circuits,
            items: {for (var n in [1, 2, 3, 4, 5, 6, 8, 10, 12, 14]) n: '$n'},
            onChanged: (v) => setState(() => _circuits = v!),
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: _calculate,
            icon: const Icon(Icons.calculate),
            label: const Text('Calculate Iz'),
          ),
          const SizedBox(height: 16),
          ResultDisplay(results: _results),
        ],
      ),
    );
  }
}
