import 'package:flutter/material.dart';

import '../../app/router/app_navigation.dart';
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

  void _openReports(BuildContext context) {
    AppNavigation.reports(context);
  }

  void _openSettings(BuildContext context) {
    AppNavigation.settings(context);
  }

  void _openBackup(BuildContext context) {
    AppNavigation.backup(context);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: 260,
      decoration: BoxDecoration(
        color: colors.surface,
        border: BorderDirectional(
          end: BorderSide(
            color: colors.outlineVariant.withValues(alpha: 0.5),
          ),
        ),
      ),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const NavigationHeader(),
            Padding(
              padding: const EdgeInsetsDirectional.only(
                start: 18,
                bottom: 12,
              ),
              child: Text(
                'القائمة الرئيسية',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: colors.onSurfaceVariant,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                itemCount: navigationItems.length,
                separatorBuilder: (_, __) => const SizedBox(height: 5),
                itemBuilder: (context, index) {
                  return NavigationItemWidget(
                    item: navigationItems[index],
                    selected: selectedIndex == index,
                    onTap: () => onDestinationSelected(index),
                  );
                },
              ),
            ),
            Divider(
              color: colors.outlineVariant,
              height: 1,
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  _DrawerAction(
                    icon: Icons.analytics_outlined,
                    label: 'التقارير',
                    onTap: () => _openReports(context),
                  ),
                  _DrawerAction(
                    icon: Icons.settings_outlined,
                    label: 'الإعدادات',
                    onTap: () => _openSettings(context),
                  ),
                  _DrawerAction(
                    icon: Icons.backup_outlined,
                    label: 'النسخ الاحتياطي',
                    onTap: () => _openBackup(context),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DrawerAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _DrawerAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: ListTile(
        dense: true,
        leading: Icon(icon),
        title: Text(label),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        onTap: onTap,
      ),
    );
  }
}
