import 'package:flutter/material.dart';

/// One entry in the application's grouped navigation menu.
///
/// Entries with children are section headings; leaf entries navigate to a
/// named GoRouter route. [branchIndex] is set for the primary shell branches
/// so the drawer can preserve their selected state.
class NavigationItem {
  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final String? routeName;
  final int? branchIndex;
  final List<NavigationItem> children;

  const NavigationItem({
    required this.label,
    required this.icon,
    IconData? selectedIcon,
    this.routeName,
    this.branchIndex,
    this.children = const [],
  }) : selectedIcon = selectedIcon ?? icon;

  bool get isSection => children.isNotEmpty;
}

/// Keep the branch indexes aligned with StatefulShellRoute in app_route.dart.
const navigationItems = <NavigationItem>[
  NavigationItem(
    label: 'لوحة التحكم',
    icon: Icons.dashboard_outlined,
    selectedIcon: Icons.dashboard_rounded,
    routeName: 'home',
    branchIndex: 0,
  ),
  NavigationItem(
    label: 'نقطة البيع',
    icon: Icons.point_of_sale_outlined,
    selectedIcon: Icons.point_of_sale_rounded,
    routeName: 'pos',
    branchIndex: 1,
  ),
  NavigationItem(
    label: 'إدارة المنتجات',
    icon: Icons.inventory_2_outlined,
    selectedIcon: Icons.inventory_2,
    routeName: 'products',
    branchIndex: 3,
  ),
  NavigationItem(
    label: 'البيانات الأساسية',
    icon: Icons.dataset_outlined,
    selectedIcon: Icons.dataset_rounded,
    children: [
      NavigationItem(
        label: 'باركود المنتجات والطباعة',
        icon: Icons.barcode_reader,
        routeName: 'barcodeProducts',
      ),
      NavigationItem(
        label: 'العملاء',
        icon: Icons.people_outline,
        routeName: 'customers',
        branchIndex: 5,
      ),
      NavigationItem(
        label: 'الموردون',
        icon: Icons.local_shipping_outlined,
        routeName: 'suppliers',
        branchIndex: 6,
      ),
    ],
  ),
  NavigationItem(
    label: 'المشتريات',
    icon: Icons.shopping_bag_outlined,
    selectedIcon: Icons.shopping_bag_rounded,
    children: [
      NavigationItem(
        label: 'طلبات الشراء والاستلام',
        icon: Icons.shopping_cart_outlined,
        routeName: 'purchaseOrders',
        branchIndex: 7,
      ),
      NavigationItem(
        label: 'مدفوعات الموردين',
        icon: Icons.payments_outlined,
        routeName: 'purchaseOrders',
        branchIndex: 7,
      ),
      NavigationItem(
        label: 'منتجات الموردين',
        icon: Icons.inventory_outlined,
        routeName: 'suppliers',
        branchIndex: 6,
      ),
    ],
  ),
  NavigationItem(
    label: 'المخزون',
    icon: Icons.warehouse_outlined,
    selectedIcon: Icons.warehouse_rounded,
    routeName: 'inventory',
    branchIndex: 8,
    children: [
      NavigationItem(
        label: 'المخازن وأرصدة المنتجات',
        icon: Icons.store_outlined,
        routeName: 'stores',
        branchIndex: 2,
      ),
      NavigationItem(
        label: 'حركات المخزون',
        icon: Icons.swap_vert_outlined,
        routeName: 'stockMovements',
        branchIndex: 8,
      ),
      NavigationItem(
        label: 'التحويلات',
        icon: Icons.sync_alt_outlined,
        routeName: 'stockTransfers',
        branchIndex: 8,
      ),
      NavigationItem(
        label: 'الجرد',
        icon: Icons.fact_check_outlined,
        routeName: 'stockCounts',
        branchIndex: 8,
      ),
      NavigationItem(
        label: 'التسويات',
        icon: Icons.tune_outlined,
        routeName: 'stockAdjustments',
        branchIndex: 8,
      ),
    ],
  ),
  NavigationItem(
    label: 'إدارة نقاط البيع',
    icon: Icons.storefront_outlined,
    children: [
      NavigationItem(
        label: 'أجهزة البيع',
        icon: Icons.point_of_sale_outlined,
        routeName: 'posTerminals',
        branchIndex: 1,
      ),
      NavigationItem(
        label: 'الصناديق والورديات',
        icon: Icons.point_of_sale_outlined,
        routeName: 'pos',
        branchIndex: 1,
      ),
      NavigationItem(
        label: 'حركات النقدية',
        icon: Icons.attach_money_outlined,
        routeName: 'pos',
        branchIndex: 1,
      ),
      NavigationItem(
        label: 'الإعدادات والمبيعات المعلقة',
        icon: Icons.settings_outlined,
        routeName: 'pos',
        branchIndex: 1,
      ),
    ],
  ),
  NavigationItem(
    label: 'المالية والمصروفات',
    icon: Icons.account_balance_wallet_outlined,
    children: [
      NavigationItem(
        label: 'طرق الدفع',
        icon: Icons.credit_card_outlined,
        routeName: 'paymentMethods',
        branchIndex: 4,
      ),
      NavigationItem(
        label: 'تصنيفات المصروفات',
        icon: Icons.account_tree_outlined,
        routeName: 'expenseCategories',
        branchIndex: 11,
      ),
      NavigationItem(
        label: 'المصروفات',
        icon: Icons.payments_outlined,
        routeName: 'expenses',
        branchIndex: 10,
      ),
      NavigationItem(
        label: 'تحصيلات العملاء',
        icon: Icons.price_check_outlined,
        routeName: 'customers',
        branchIndex: 5,
      ),
    ],
  ),
  NavigationItem(
    label: 'التسعير والضرائب',
    icon: Icons.sell_outlined,
    children: [
      NavigationItem(
        label: 'الضرائب والخصومات',
        icon: Icons.percent_outlined,
        routeName: 'products',
        branchIndex: 3,
      ),
      NavigationItem(
        label: 'الكوبونات وقوائم الأسعار',
        icon: Icons.local_offer_outlined,
        routeName: 'products',
        branchIndex: 3,
      ),
    ],
  ),
  NavigationItem(
    label: 'المرتجعات',
    icon: Icons.assignment_return_outlined,
    routeName: 'returns',
  ),
  NavigationItem(
    label: 'المحاسبة',
    icon: Icons.account_balance_outlined,
    children: [
      NavigationItem(
        label: 'دليل الحسابات والقيود اليومية',
        icon: Icons.menu_book_outlined,
        routeName: 'reports',
      ),
      NavigationItem(
        label: 'تفاصيل القيود',
        icon: Icons.receipt_long_outlined,
        routeName: 'reports',
      ),
    ],
  ),
  NavigationItem(
    label: 'حسابات العملاء والموردين',
    icon: Icons.account_balance_wallet_outlined,
    routeName: 'reports',
  ),
  NavigationItem(
    label: 'التقارير والإحصائيات',
    icon: Icons.analytics_outlined,
    routeName: 'reports',
  ),
  NavigationItem(
    label: 'إعدادات النظام',
    icon: Icons.settings_outlined,
    children: [
      NavigationItem(
        label: 'الأجهزة والترقيم وسجل العمليات',
        icon: Icons.devices_outlined,
        routeName: 'settings',
      ),
      NavigationItem(
        label: 'المزامنة والنسخ الاحتياطي والترخيص',
        icon: Icons.backup_outlined,
        routeName: 'backup',
      ),
    ],
  ),
];

class NavigationItemWidget extends StatelessWidget {
  final NavigationItem item;
  final bool selected;
  final bool compact;
  final VoidCallback onTap;

  const NavigationItemWidget({
    super.key,
    required this.item,
    required this.selected,
    required this.onTap,
    this.compact = false,
  });

  @override
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    final primary = colors.primary;
    final foreground = selected ? primary : colors.onSurfaceVariant;

    return Tooltip(
      message: item.label,
      waitDuration: const Duration(milliseconds: 500),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          splashColor: primary.withValues(alpha: 0.08),
          highlightColor: primary.withValues(alpha: 0.04),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOutCubic,
            margin: const EdgeInsets.symmetric(vertical: 3, horizontal: 5),
            padding: EdgeInsets.symmetric(
              horizontal: compact ? 8 : 14,
              vertical: 12,
            ),
            decoration: BoxDecoration(
              color: selected
                  ? primary.withValues(alpha: isDark ? 0.22 : 0.10)
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: selected
                    ? primary.withValues(alpha: 0.18)
                    : Colors.transparent,
              ),
            ),
            child: Row(
              mainAxisAlignment: compact
                  ? MainAxisAlignment.center
                  : MainAxisAlignment.start,
              children: [
                // Icon
                AnimatedContainer(
                  duration: const Duration(milliseconds: 250),
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: selected
                        ? primary.withValues(alpha: 0.13)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Icon(
                    selected ? item.selectedIcon : item.icon,
                    size: 21,
                    color: foreground,
                  ),
                ),

                if (!compact) ...[
                  const SizedBox(width: 12),

                  Expanded(
                    child: AnimatedDefaultTextStyle(
                      duration: const Duration(milliseconds: 200),
                      style: theme.textTheme.bodyMedium!.copyWith(
                        fontWeight: selected
                            ? FontWeight.w700
                            : FontWeight.w500,
                        color: selected ? primary : colors.onSurface,
                      ),
                      child: Text(
                        item.label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ),

                  // Active indicator
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    child: selected
                        ? Container(
                            key: const ValueKey('selected'),
                            width: 4,
                            height: 24,
                            decoration: BoxDecoration(
                              color: primary,
                              borderRadius: BorderRadius.circular(10),
                            ),
                          )
                        : const SizedBox(key: ValueKey('unselected'), width: 4),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
