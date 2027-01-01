import '../../app/navigation/menu_order.dart';
import 'package:grocery_pos/core/l10n/store_strings.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../app/navigation/sections.dart';
import 'workspace_banner.dart';

class StoreSidebar extends StatelessWidget {
  static const double width = 232;
  final ValueChanged<String>? onNavigate;
  final bool? english;
  final Section current;
  final bool drawer;
  const StoreSidebar({
    super.key,
    required this.current,
    this.drawer = false,
    this.english,
    this.onNavigate,
  });

  @override
  Widget build(BuildContext context) => MenuBuilder(_ordered);

  Widget _ordered(BuildContext context, MenuOrder order) {
    final useEnglish = english ?? context.storeEnglish;
    final c = Theme.of(context).colorScheme;
    return Material(
      color: Theme.of(context).colorScheme.surface,
      child: ListView(
        padding: const EdgeInsets.all(12),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(19),
              gradient: workspaceGradient(c),
            ),
            child: Row(
              children: [
                Icon(Icons.storefront_rounded, color: c.onPrimary, size: 30),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    useEnglish ? 'Store management' : 'إدارة المتجر',
                    style: TextStyle(
                      color: c.onPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          for (final section in order.groups)
            Padding(
              padding: const EdgeInsets.only(bottom: 5),
              child: ListTile(
                selected: section.title == current.title,
                selectedColor: c.onPrimary,
                selectedTileColor: c.primary,
                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
                leading: Icon(
                  sections
                      .firstWhere((s) => s.title == section.title)
                      .items
                      .first
                      .icon,
                ),
                horizontalTitleGap: 10,
                title: Text(
                  useEnglish ? storeEnglishLabel(section.title) : section.title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                onTap: () {
                  final path = sectionKey(section) == '/pos'
                      ? '/pos'
                      : section.items.first.path;
                  final navigate = onNavigate;
                  if (navigate != null) {
                    navigate(path);
                    return;
                  }
                  final router = GoRouter.of(context);
                  if (drawer) Navigator.pop(context);
                  if (sectionKey(section) == '/pos') {
                    router.push<void>('/pos/start');
                    return;
                  }
                  if (section.title != current.title ||
                      router.routeInformationProvider.value.uri.path != path) {
                    router.go(path);
                  }
                },
              ),
            ),
        ],
      ),
    );
  }
}
