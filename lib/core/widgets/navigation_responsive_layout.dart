import 'package:flutter/material.dart';

import 'navigation_bottom_bar.dart';
import 'navigation_drawer_widget.dart';
import 'navigation_rail_widget.dart';

class NavigationResponsiveLayout extends StatelessWidget {
  final Widget child;
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;

  const NavigationResponsiveLayout({
    super.key,
    required this.child,
    required this.selectedIndex,
    required this.onDestinationSelected,
  });

  static const double mobileBreakpoint = 600;
  static const double desktopBreakpoint = 1024;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < mobileBreakpoint) {
          return Scaffold(
            body: child,
            bottomNavigationBar: NavigationBottomBar(
              currentBranchIndex: selectedIndex,
              onDestinationSelected: onDestinationSelected,
            ),
          );
        }

        if (constraints.maxWidth < desktopBreakpoint) {
          return Scaffold(
            body: Row(
              children: [
                NavigationRailWidget(
                  selectedIndex: selectedIndex,
                  onDestinationSelected: onDestinationSelected,
                ),
                Expanded(child: child),
              ],
            ),
          );
        }

        return Scaffold(
          body: Row(
            children: [
              NavigationDrawerWidget(
                selectedIndex: selectedIndex,
                onDestinationSelected: onDestinationSelected,
              ),
              Expanded(child: child),
            ],
          ),
        );
      },
    );
  }
}
