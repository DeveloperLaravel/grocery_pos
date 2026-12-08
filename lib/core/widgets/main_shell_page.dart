
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'navigation_bottom_bar.dart';
import 'navigation_drawer_widget.dart';
import 'navigation_rail_widget.dart';

class MainShellPage extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const MainShellPage({
    super.key,
    required this.navigationShell,
  });

  void _goToBranch(int branchIndex) {
    navigationShell.goBranch(
      branchIndex,
      initialLocation: branchIndex == navigationShell.currentIndex,
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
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
    );
  }
}
