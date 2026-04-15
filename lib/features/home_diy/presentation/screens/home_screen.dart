import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:calcumate/core/widgets/calc_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('CalcuMate'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'What would you like to calculate?',
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Choose a category to get started',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.textTheme.bodyMedium?.color
                      ?.withValues(alpha: 0.6),
                ),
              ),
              const SizedBox(height: 24),
              CalcCard(
                title: 'Home & DIY',
                subtitle: 'Paint, flooring, wallpaper, and more',
                icon: Icons.home_outlined,
                color: const Color(0xFF4CAF50),
                onTap: () => context.push('/home-diy'),
              ).animate().fadeIn(duration: 400.ms).slideX(begin: -0.1),
              const SizedBox(height: 12),
              CalcCard(
                title: 'Math & Science',
                subtitle: 'Physics, geometry, conversions',
                icon: Icons.science_outlined,
                color: const Color(0xFF2196F3),
                onTap: () => context.push('/math-science'),
              ).animate().fadeIn(duration: 400.ms, delay: 100.ms).slideX(begin: -0.1),
              const SizedBox(height: 12),
              CalcCard(
                title: 'Electrical',
                subtitle: 'Cable sizing, voltage drop, fault protection',
                icon: Icons.electrical_services_outlined,
                color: const Color(0xFFFF9800),
                onTap: () => context.push('/electrical'),
              ).animate().fadeIn(duration: 400.ms, delay: 200.ms).slideX(begin: -0.1),
            ],
          ),
        ),
      ),
    );
  }
}
