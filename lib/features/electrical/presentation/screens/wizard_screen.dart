import 'package:flutter/material.dart';
import 'package:calcumate/features/electrical/data/electrical_calc.dart';
import 'package:calcumate/features/electrical/presentation/widgets/labeled_dropdown.dart';
import 'package:calcumate/core/widgets/number_input_field.dart';
import 'package:calcumate/core/widgets/result_display.dart';

class WizardScreen extends StatefulWidget {
  const WizardScreen({super.key});

  @override
  State<WizardScreen> createState() => _WizardScreenState();
}

class _WizardScreenState extends State<WizardScreen> {
  int _step = 0;
  Map<String, String> _results = {};

  // Wizard answers
  final _currentCtrl = TextEditingController();
  final _lengthCtrl = TextEditingController();
  final _zvCtrl = TextEditingController(text: '300');
  String _installMethod = 'C';
  int _cores = 3;
  int _ambientTemp = 30;
  String _grouping = 'bundled';
  int _circuits = 1;
  int _breakerIn = 16;
  String _characteristic = 'B';
  double _allowedDrop = 3.0;
  bool _threePhase = true;

  static const _breakerRatings = [6, 10, 13, 16, 20, 25, 32, 40, 50, 63];

  @override
  void dispose() {
    _currentCtrl.dispose();
    _lengthCtrl.dispose();
    _zvCtrl.dispose();
    super.dispose();
  }

  void _next() {
    if (_step < 4) {
      setState(() => _step++);
    } else {
      _runWizard();
    }
  }

  void _back() {
    if (_step > 0) setState(() => _step--);
  }

  void _reset() {
    _currentCtrl.clear();
    _lengthCtrl.clear();
    _zvCtrl.text = '300';
    setState(() {
      _step = 0;
      _results = {};
    });
  }

  void _runWizard() {
    final current = double.tryParse(_currentCtrl.text) ?? 0;
    final length = double.tryParse(_lengthCtrl.text) ?? 0;
    final zv = double.tryParse(_zvCtrl.text) ?? 300;

    if (current <= 0) {
      setState(() => _results = {'Error': 'Enter a valid operating current'});
      return;
    }

    setState(() {
      _results = ElectricalCalc.fullSizing(
        operatingCurrent: current,
        installMethod: _installMethod,
        loadedCores: _cores,
        cableLength: length,
        breakerIn: _breakerIn,
        characteristic: _characteristic,
        ambientTemp: _ambientTemp,
        groupingType: _grouping,
        numberOfCircuits: _circuits,
        allowedDropPercent: _allowedDrop,
        threePhase: _threePhase,
        voltage: _threePhase ? 400 : 230,
        zvActual: zv,
      );
      _step = 5; // results step
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Progress indicator
          if (_step < 5) ...[
            LinearProgressIndicator(value: (_step + 1) / 5),
            const SizedBox(height: 8),
            Text(
              'Step ${_step + 1} of 5',
              style: theme.textTheme.bodySmall,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
          ],

          // Step content
          _buildStepContent(),

          const SizedBox(height: 24),

          // Navigation
          if (_step < 5)
            Row(
              children: [
                if (_step > 0)
                  OutlinedButton(
                    onPressed: _back,
                    child: const Text('Back'),
                  ),
                const Spacer(),
                FilledButton(
                  onPressed: _next,
                  child: Text(_step < 4 ? 'Next' : 'Calculate'),
                ),
              ],
            ),

          if (_step == 5) ...[
            ResultDisplay(results: _results),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: _reset,
              icon: const Icon(Icons.refresh),
              label: const Text('Start over'),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildStepContent() {
    switch (_step) {
      case 0:
        return _buildStep0();
      case 1:
        return _buildStep1();
      case 2:
        return _buildStep2();
      case 3:
        return _buildStep3();
      case 4:
        return _buildStep4();
      default:
        return const SizedBox.shrink();
    }
  }

  Widget _buildStep0() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('What is your circuit?',
            style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 16),
        NumberInputField(
          label: 'Max operating current (Ib)',
          controller: _currentCtrl,
          suffix: 'A',
        ),
        const SizedBox(height: 12),
        NumberInputField(
          label: 'Cable length',
          controller: _lengthCtrl,
          suffix: 'm',
        ),
        const SizedBox(height: 12),
        LabeledDropdown<bool>(
          label: 'Circuit type',
          value: _threePhase,
          items: {true: '3-phase (400V)', false: '1-phase (230V)'},
          onChanged: (v) => setState(() => _threePhase = v!),
        ),
      ],
    );
  }

  Widget _buildStep1() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('How is the cable installed?',
            style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 16),
        LabeledDropdown<String>(
          label: 'Installation method',
          value: _installMethod,
          items: ElectricalCalc.installMethodLabels,
          onChanged: (v) => setState(() => _installMethod = v!),
        ),
        const SizedBox(height: 12),
        LabeledDropdown<int>(
          label: 'Number of loaded cores',
          value: _cores,
          items: {2: '2 cores (single-phase)', 3: '3 cores (three-phase)'},
          onChanged: (v) => setState(() => _cores = v!),
        ),
      ],
    );
  }

  Widget _buildStep2() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('What are the conditions?',
            style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 16),
        LabeledDropdown<int>(
          label: 'Ambient temperature',
          value: _ambientTemp,
          items: {for (var t in [10, 15, 20, 25, 30, 35, 40, 45, 50]) t: '$t °C'},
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
          label: 'Number of grouped circuits',
          value: _circuits,
          items: {for (var n in [1, 2, 3, 4, 5, 6, 8, 10]) n: '$n'},
          onChanged: (v) => setState(() => _circuits = v!),
        ),
      ],
    );
  }

  Widget _buildStep3() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Protection device',
            style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 16),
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
      ],
    );
  }

  Widget _buildStep4() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Final parameters',
            style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 16),
        LabeledDropdown<double>(
          label: 'Allowed voltage drop',
          value: _allowedDrop,
          items: {1.0: '1%', 2.0: '2%', 3.0: '3% (standard)', 4.0: '4%', 5.0: '5%'},
          onChanged: (v) => setState(() => _allowedDrop = v!),
        ),
        const SizedBox(height: 12),
        NumberInputField(
          label: 'Impedance Zv before breaker',
          controller: _zvCtrl,
          suffix: 'mΩ',
          hint: '300 mΩ typical',
        ),
      ],
    );
  }
}
