import 'package:flutter/material.dart';
import 'package:calcumate/features/electrical/presentation/screens/current_capacity_screen.dart';
import 'package:calcumate/features/electrical/presentation/screens/voltage_drop_screen.dart';
import 'package:calcumate/features/electrical/presentation/screens/fault_length_screen.dart';
import 'package:calcumate/features/electrical/presentation/screens/wizard_screen.dart';

class ElectricalScreen extends StatelessWidget {
  const ElectricalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Electrical'),
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(icon: Icon(Icons.electric_bolt), text: 'Iz Capacity'),
              Tab(icon: Icon(Icons.trending_down), text: 'Voltage Drop'),
              Tab(icon: Icon(Icons.shield), text: 'Fault Length'),
              Tab(icon: Icon(Icons.auto_fix_high), text: 'Wizard'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            CurrentCapacityScreen(),
            VoltageDropScreen(),
            FaultLengthScreen(),
            WizardScreen(),
          ],
        ),
      ),
    );
  }
}
