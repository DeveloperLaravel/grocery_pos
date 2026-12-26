import '../../app/di/injection.dart';
import '../../features/developer/domain/developer.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'navigation_bottom_bar.dart';
import 'navigation_drawer_widget.dart';
import 'navigation_rail_widget.dart';

class MainShellPage extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const MainShellPage({super.key, required this.navigationShell});

  void _goToBranch(int branchIndex) {
    navigationShell.goBranch(
      branchIndex,
      initialLocation: branchIndex == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (const bool.fromEnvironment('DEVELOPER_BUILD'))
          FutureBuilder<bool>(
            future: getIt<DeveloperGuard>().allows(Permission.dashboard),
            builder: (context, result) => result.data == true
                ? Material(
                    child: SafeArea(
                      bottom: false,
                      child: TextButton.icon(
                        onPressed: () => context.go('/developer'),
                        icon: const Icon(Icons.developer_mode),
                        label: const Text('العودة إلى لوحة المطور'),
                      ),
                    ),
                  )
                : const SizedBox.shrink(),
          ),
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final width = constraints.maxWidth;

              if (width < 600) {
                return Scaffold(
                  body: navigationShell,
                  bottomNavigationBar: NavigationBottomBar(
                    currentBranchIndex: navigationShell.currentIndex,
                    onDestinationSelected: _goToBranch,
                  ),
                );
              }

              if (width < 1024) {
                return Scaffold(
                  body: Row(
                    children: [
                      NavigationRailWidget(
                        selectedIndex: navigationShell.currentIndex,
                        onDestinationSelected: _goToBranch,
                      ),
                      const VerticalDivider(width: 1),
                      Expanded(child: navigationShell),
                    ],
                  ),
                );
              }

              return Scaffold(
                body: Row(
                  children: [
                    SizedBox(
                      width: 270,
                      child: NavigationDrawerWidget(
                        selectedIndex: navigationShell.currentIndex,
                        onDestinationSelected: _goToBranch,
                      ),
                    ),
                    const VerticalDivider(width: 1),
                    Expanded(child: navigationShell),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
