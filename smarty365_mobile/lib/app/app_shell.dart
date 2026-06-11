import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../core/theme/app_colors.dart';

class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.child});

  final Widget child;

  static const _tabs = [
    _ShellTab('/workbench', '工作台', Icons.dashboard_outlined),
    _ShellTab('/shipments', '寄件', Icons.local_shipping_outlined),
    _ShellTab('/copilot', 'Copilot', Icons.auto_awesome_outlined),
    _ShellTab('/services', '服务', Icons.business_center_outlined),
    _ShellTab('/settings', '我的', Icons.person_outline_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    final path = GoRouterState.of(context).uri.path;
    final index = _tabs.indexWhere((tab) => path.startsWith(tab.path));
    return Scaffold(
      body: child,
      bottomNavigationBar: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: AppColors.border)),
        ),
        child: NavigationBar(
          selectedIndex: index < 0 ? 0 : index,
          onDestinationSelected: (i) => context.go(_tabs[i].path),
          destinations: [
            for (final tab in _tabs)
              NavigationDestination(
                icon: Icon(tab.icon),
                selectedIcon: Icon(tab.icon, color: AppColors.primary),
                label: tab.label,
              ),
          ],
        ),
      ),
    );
  }
}

class _ShellTab {
  const _ShellTab(this.path, this.label, this.icon);

  final String path;
  final String label;
  final IconData icon;
}
