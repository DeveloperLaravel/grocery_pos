
import 'package:flutter/material.dart';

import '../../app/router/navigation_config.dart';

class NavigationBottomBar extends StatelessWidget {
  final int currentBranchIndex;
  final ValueChanged<int> onDestinationSelected;

  const NavigationBottomBar({
    super.key,
    required this.currentBranchIndex,
    required this.onDestinationSelected,
  });

  @override
  Widget build(BuildContext context) {
    final indexes = NavigationConfig.mobileBranchIndexes;

    final selectedIndex = indexes.indexOf(currentBranchIndex);

    return NavigationBar(
      selectedIndex: selectedIndex < 0 ? 0 : selectedIndex,
      onDestinationSelected: (index) {
        onDestinationSelected(indexes[index]);
      },
      destinations: List.generate(indexes.length, (index) {
        return NavigationDestination(
          icon: Icon(NavigationConfig.mobileIcons[index]),
          selectedIcon: Icon(
            NavigationConfig.mobileSelectedIcons[index],
          ),
          label: NavigationConfig.mobileLabels[index],
        );
      }),
    );
  }
}
