import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:calcumate/features/home_diy/data/home_diy_calc.dart';
import 'package:calcumate/core/widgets/number_input_field.dart';
import 'package:calcumate/core/widgets/result_display.dart';

class HomeDiyScreen extends StatefulWidget {
  const HomeDiyScreen({super.key});

  @override
  State<HomeDiyScreen> createState() => _HomeDiyScreenState();
}

class _HomeDiyScreenState extends State<HomeDiyScreen> {
  String _selectedCalc = 'paint';
  Map<String, String> _results = {};

  final _lengthCtrl = TextEditingController();
  final _widthCtrl = TextEditingController();
  final _heightCtrl = TextEditingController();
  final _tileLengthCtrl = TextEditingController();
  final _tileWidthCtrl = TextEditingController();

  @override
  void dispose() {
    _lengthCtrl.dispose();
    _widthCtrl.dispose();
    _heightCtrl.dispose();
    _tileLengthCtrl.dispose();
    _tileWidthCtrl.dispose();
    super.dispose();
  }

  void _calculate() {
    final length = double.tryParse(_lengthCtrl.text) ?? 0;
    final width = double.tryParse(_widthCtrl.text) ?? 0;
    final height = double.tryParse(_heightCtrl.text) ?? 0;

    setState(() {
      switch (_selectedCalc) {
        case 'paint':
          _results = HomeDiyCalc.paintCalculator(
            length: length,
            width: width,
            height: height,
          );
          break;
        case 'flooring':
          _results = HomeDiyCalc.flooringCalculator(
            length: length,
            width: width,
          );
          break;
        case 'wallpaper':
          _results = HomeDiyCalc.wallpaperCalculator(
            length: length,
            width: width,
            height: height,
          );
          break;
        case 'tiles':
          final tileL = double.tryParse(_tileLengthCtrl.text) ?? 0;
          final tileW = double.tryParse(_tileWidthCtrl.text) ?? 0;
          _results = HomeDiyCalc.tileCalculator(
            areaLength: length,
            areaWidth: width,
            tileLength: tileL,
            tileWidth: tileW,
          );
          break;
      }
    });
  }

  void _clear() {
    _lengthCtrl.clear();
    _widthCtrl.clear();
    _heightCtrl.clear();
    _tileLengthCtrl.clear();
    _tileWidthCtrl.clear();
    setState(() => _results = {});
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final needsHeight = _selectedCalc == 'paint' || _selectedCalc == 'wallpaper';
    final needsTileSize = _selectedCalc == 'tiles';

    return Scaffold(
      appBar: AppBar(
        title: const Text('Home & DIY'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'paint', label: Text('Paint'), icon: Icon(Icons.format_paint)),
                ButtonSegment(value: 'flooring', label: Text('Floor'), icon: Icon(Icons.grid_on)),
                ButtonSegment(value: 'wallpaper', label: Text('Wall'), icon: Icon(Icons.wallpaper)),
                ButtonSegment(value: 'tiles', label: Text('Tiles'), icon: Icon(Icons.apps)),
              ],
              selected: {_selectedCalc},
              onSelectionChanged: (v) {
                _clear();
                setState(() => _selectedCalc = v.first);
              },
            ),
            const SizedBox(height: 24),
            NumberInputField(
              label: 'Room length',
              controller: _lengthCtrl,
              suffix: 'm',
            ),
            const SizedBox(height: 12),
            NumberInputField(
              label: 'Room width',
              controller: _widthCtrl,
              suffix: 'm',
            ),
            if (needsHeight) ...[
              const SizedBox(height: 12),
              NumberInputField(
                label: 'Room height',
                controller: _heightCtrl,
                suffix: 'm',
              ),
            ],
            if (needsTileSize) ...[
              const SizedBox(height: 12),
              NumberInputField(
                label: 'Tile length',
                controller: _tileLengthCtrl,
                suffix: 'cm',
              ),
              const SizedBox(height: 12),
              NumberInputField(
                label: 'Tile width',
                controller: _tileWidthCtrl,
                suffix: 'cm',
              ),
            ],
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
