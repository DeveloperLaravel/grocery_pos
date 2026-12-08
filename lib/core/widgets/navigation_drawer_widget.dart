
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../app/router/navigation_config.dart';
import 'navigation_header.dart';

class NavigationDrawerWidget extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;

  const NavigationDrawerWidget({
    super.key,
    required this.selectedIndex,
    required this.onDestinationSelected,
  });

  @override
  Widget build(BuildContext context) {
    final destinations = NavigationConfig.destinations;
    final actions = NavigationConfig.actions;

    return Material(
      color: Theme.of(context).colorScheme.surface,
      child: SafeArea(
        child: Column(
          children: [
            const NavigationHeader(),
            const Divider(height: 1),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 12,
                ),
                children: [
                  for (var index = 0;
                      index < destinations.length;
                      index++)
                    _NavigationTile(
                      title: destinations[index].title,
                      icon: destinations[index].icon,
                      selected: selectedIndex == index,
                      onTap: () => onDestinationSelected(index),
                    ),

                  const Padding(
                    padding: EdgeInsets.fromLTRB(14, 20, 14, 10),
                    child: Text(
                      'إدارة النظام',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  for (final action in actions)
                    _NavigationTile(
                      title: action.title,
                      icon: action.icon,
                      selected: false,
                      onTap: () => context.pushNamed(
                        action.routeName,
                      ),
                    ),
                ],
              ),
            ),

            const Divider(height: 1),

            const Padding(
              padding: EdgeInsets.all(14),
              child: Text(
                'Grocery POS',
                style: TextStyle(fontSize: 11),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavigationTile extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _NavigationTile({
    required this.title,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: ListTile(
        selected: selected,
        selectedTileColor: colors.primary.withValues(alpha: 0.10),
        selectedColor: colors.primary,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        leading: Icon(icon),
        title: Text(
          title,
          style: TextStyle(
            fontWeight:
                selected ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        onTap: onTap,
      ),
    );
  }
}
