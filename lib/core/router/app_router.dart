import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:calcumate/features/home_diy/presentation/screens/home_screen.dart';
import 'package:calcumate/features/home_diy/presentation/screens/home_diy_screen.dart';
import 'package:calcumate/features/math_science/presentation/screens/math_science_screen.dart';
import 'package:calcumate/features/electrical/presentation/screens/electrical_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => const HomeScreen(),
      ),
      GoRoute(
        path: '/home-diy',
        builder: (context, state) => const HomeDiyScreen(),
      ),
      GoRoute(
        path: '/math-science',
        builder: (context, state) => const MathScienceScreen(),
      ),
      GoRoute(
        path: '/electrical',
        builder: (context, state) => const ElectricalScreen(),
      ),
    ],
    errorBuilder: (context, state) => Scaffold(
      body: Center(
        child: Text('Page not found: ${state.uri}'),
      ),
    ),
  );
});
