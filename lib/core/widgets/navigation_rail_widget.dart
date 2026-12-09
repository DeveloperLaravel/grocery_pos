import 'package:flutter/material.dart';

import '../../app/router/navigation_config.dart';

class NavigationRailWidget extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;

  const NavigationRailWidget({
    super.key,
    required this.selectedIndex,
    required this.onDestinationSelected,
  });

  @override
  Widget build(BuildContext context) {
    final branchIndexes = NavigationConfig.mobileBranchIndexes;
    final selectedDestination = branchIndexes.indexOf(selectedIndex);

    return NavigationRail(
      selectedIndex: selectedDestination < 0 ? 0 : selectedDestination,
      onDestinationSelected: (index) =>
          onDestinationSelected(branchIndexes[index]),
      labelType: NavigationRailLabelType.all,
      minWidth: 76,
      destinations: branchIndexes.map((branchIndex) {
        final item = NavigationConfig.destinations[branchIndex];
        return NavigationRailDestination(
          icon: Icon(item.icon),
          selectedIcon: Icon(item.selectedIcon),
          label: Text(item.title),
        );
      }).toList(),
    );
  }
}
