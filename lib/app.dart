import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:paintone/core/theme/app_theme.dart';
import 'package:paintone/features/auth/presentation/splash_screen.dart';
import 'package:paintone/features/auth/presentation/login_screen.dart';
import 'package:paintone/features/catalog/presentation/home_screen.dart';
import 'package:paintone/features/editor/presentation/editor_screen.dart';
import 'package:paintone/features/settings/presentation/settings_screen.dart';

/// Root application widget with GoRouter navigation.
///
/// Routes defined per SPEC.md §6.1:
/// - `/`               → SplashScreen
/// - `/auth`           → LoginScreen
/// - `/home`           → HomeScreen
/// - `/editor/:catalogItemId` → EditorScreen
/// - `/settings`       → SettingsScreen
class PaintOneApp extends StatelessWidget {
  const PaintOneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'PaintOne',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      routerConfig: _router,
    );
  }
}

/// GoRouter configuration — SPEC.md §6.1
final GoRouter _router = GoRouter(
  initialLocation: '/',
  routes: [
    GoRoute(
      path: '/',
      builder: (context, state) => const SplashScreen(),
    ),
    GoRoute(
      path: '/auth',
      builder: (context, state) => const LoginScreen(),
    ),
    GoRoute(
      path: '/home',
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      path: '/editor/:catalogItemId',
      builder: (context, state) => EditorScreen(
        catalogItemId: state.pathParameters['catalogItemId']!,
      ),
    ),
    GoRoute(
      path: '/settings',
      builder: (context, state) => const SettingsScreen(),
    ),
  ],
);
