import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'navigation_header.dart';
import 'navigation_item.dart';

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
    final colors = Theme.of(context).colorScheme;

    return Material(
      color: colors.surface,
      child: SafeArea(
        child: Column(
          children: [
            const NavigationHeader(),
            const Divider(height: 1),
            Expanded(
              child: ListView.builder(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10, vertical: 12),
                itemCount: navigationItems.length,
                itemBuilder: (context, index) => _NavigationEntry(
                  item: navigationItems[index],
                  selectedIndex: selectedIndex,
                  onDestinationSelected: onDestinationSelected,
                ),
              ),
            ),
            const Divider(height: 1),
            const Padding(
              padding: EdgeInsets.all(14),
              child: Text('Grocery POS', style: TextStyle(fontSize: 11)),
            ),
          ],
        ),
      ),
    );
  }
}

class _NavigationEntry extends StatelessWidget {
  final NavigationItem item;
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;

  const _NavigationEntry({
    required this.item,
    required this.selectedIndex,
    required this.onDestinationSelected,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final selected = item.branchIndex == selectedIndex;

    if (item.isSection) {
      final containsSelectedBranch = item.children.any(
        (child) => child.branchIndex == selectedIndex,
      );
      return Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          initiallyExpanded: containsSelectedBranch,
          tilePadding: const EdgeInsets.symmetric(horizontal: 12),
          childrenPadding: const EdgeInsetsDirectional.only(start: 12),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          collapsedShape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          leading: Icon(item.icon,
              color: containsSelectedBranch
                  ? colors.primary
                  : colors.onSurfaceVariant),
          title: Text(
            item.label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
                fontWeight:
                    containsSelectedBranch ? FontWeight.w700 : FontWeight.w600),
          ),
          children: [
            for (final child in item.children)
              _NavigationEntry(
                item: child,
                selectedIndex: selectedIndex,
                onDestinationSelected: onDestinationSelected,
              ),
          ],
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: ListTile(
        selected: selected,
        selectedTileColor: colors.primary.withValues(alpha: 0.10),
        selectedColor: colors.primary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        leading: Icon(selected ? item.selectedIcon : item.icon),
        title: Text(
          item.label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
              fontWeight: selected ? FontWeight.bold : FontWeight.normal),
        ),
        onTap: () {
          final branchIndex = item.branchIndex;
          if (branchIndex != null) {
            if (item.routeName != null) {
              context.goNamed(item.routeName!);
            } else {
              onDestinationSelected(branchIndex);
            }
          } else if (item.routeName != null) {
            context.goNamed(item.routeName!);
          }
        },
      ),
    );
  }
}
