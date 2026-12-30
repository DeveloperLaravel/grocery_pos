import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../app/navigation/sections.dart';
import 'workspace_banner.dart';

class StoreSidebar extends StatelessWidget {
  static const double width = 232;
  final ValueChanged<String>? onNavigate;
  final bool english;
  String _label(Section section) {
    if (!english) return section.title;
    return const {
          'الرئيسية': 'Home',
          'نقطة البيع': 'Point of sale',
          'المبيعات والعملاء': 'Sales and customers',
          'المنتجات والتسعير': 'Products and pricing',
          'المشتريات والموردون': 'Purchases and suppliers',
          'المخزون': 'Inventory',
          'المصروفات والدفع': 'Expenses and payments',
          'المحاسبة والتقارير': 'Accounting and reports',
          'إعدادات النظام': 'System settings',
        }[section.title] ??
        section.title;
  }

  final Section current;
  final bool drawer;
  const StoreSidebar({
    super.key,
    required this.current,
    this.drawer = false,
    this.english = false,
    this.onNavigate,
  });

  @override
  Widget build(BuildContext context) {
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
                    english ? 'Store management' : 'إدارة المتجر',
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
          for (final section in sections)
            Padding(
              padding: const EdgeInsets.only(bottom: 5),
              child: ListTile(
                selected: section == current,
                selectedColor: c.onPrimary,
                selectedTileColor: c.primary,
                contentPadding: const EdgeInsets.symmetric(horizontal: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(13),
                ),
                leading: Icon(section.items.first.icon),
                horizontalTitleGap: 10,
                title: Text(
                  _label(section),
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                onTap: () {
                  final path = section.items.first.path;
                  final navigate = onNavigate;
                  if (navigate != null) {
                    navigate(path);
                    return;
                  }
                  final router = GoRouter.of(context);
                  if (drawer) Navigator.pop(context);
                  router.go(path);
                },
              ),
            ),
        ],
      ),
    );
  }
}
