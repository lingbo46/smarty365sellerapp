import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../features/auth/auth_controller.dart';
import '../features/auth/login_screen.dart';
import '../features/copilot/copilot_screen.dart';
import '../features/scanner/scanner_screen.dart';
import '../features/service_center/service_center_screen.dart';
import '../features/settings/printer_settings_screen.dart';
import '../features/settings/settings_screen.dart';
import '../features/shipment/shipment_screen.dart';
import '../features/workbench/workbench_screen.dart';
import 'app_shell.dart';

final rootNavigatorKey = GlobalKey<NavigatorState>();

final appRouterProvider = Provider<GoRouter>((ref) {
  final auth = ref.watch(authControllerProvider);
  return GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: '/workbench',
    redirect: (context, state) {
      final path = state.uri.path;
      if (!auth.initialized) return path == '/splash' ? null : '/splash';
      if (!auth.signedIn) return path == '/login' ? null : '/login';
      if (path == '/login' || path == '/splash') return '/workbench';
      return null;
    },
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const _SplashScreen(),
      ),
      GoRoute(path: '/login', builder: (context, state) => const LoginScreen()),
      ShellRoute(
        builder: (context, state, child) => AppShell(child: child),
        routes: [
          GoRoute(
            path: '/workbench',
            builder: (context, state) => const WorkbenchScreen(),
          ),
          GoRoute(
            path: '/shipments',
            builder: (context, state) => const ShipmentScreen(),
          ),
          GoRoute(
            path: '/copilot',
            builder: (context, state) => const CopilotScreen(),
          ),
          GoRoute(
            path: '/services',
            builder: (context, state) => const ServiceCenterScreen(),
          ),
          GoRoute(
            path: '/settings',
            builder: (context, state) => const SettingsScreen(),
          ),
        ],
      ),
      GoRoute(
        path: '/scanner',
        builder: (context, state) => const ScannerScreen(),
      ),
      GoRoute(
        path: '/settings/printers',
        builder: (context, state) => const PrinterSettingsScreen(),
      ),
    ],
  );
});

class _SplashScreen extends StatelessWidget {
  const _SplashScreen();

  @override
  Widget build(BuildContext context) {
    return const Scaffold(body: Center(child: CircularProgressIndicator()));
  }
}
