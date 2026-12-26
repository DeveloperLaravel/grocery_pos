import 'package:flutter/material.dart';

import 'package:grocery_pos/app/router/app_routes.dart';

class NavigationConfig {
  NavigationConfig._();

  // يجب أن يطابق هذا الترتيب فروع StatefulShellRoute حرفياً.
  static const destinations = <NavigationDestinationItem>[
    NavigationDestinationItem(
      title: 'الرئيسية',
      routeName: AppRoutes.home,
      icon: Icons.home_outlined,
      selectedIcon: Icons.home_rounded,
    ),
    NavigationDestinationItem(
      title: 'نقطة البيع',
      routeName: AppRoutes.pos,
      icon: Icons.point_of_sale_outlined,
      selectedIcon: Icons.point_of_sale_rounded,
    ),
    NavigationDestinationItem(
      title: 'المخازن',
      routeName: AppRoutes.stores,
      icon: Icons.store_outlined,
      selectedIcon: Icons.store_rounded,
    ),
    NavigationDestinationItem(
      title: 'إدارة المنتجات',
      routeName: AppRoutes.products,
      icon: Icons.inventory_2_outlined,
      selectedIcon: Icons.inventory_2_rounded,
    ),
    NavigationDestinationItem(
      title: 'طرق الدفع',
      routeName: AppRoutes.paymentMethods,
      icon: Icons.credit_card_outlined,
      selectedIcon: Icons.credit_card_rounded,
    ),
    NavigationDestinationItem(
      title: 'العملاء',
      routeName: AppRoutes.customers,
      icon: Icons.people_outline,
      selectedIcon: Icons.people_rounded,
    ),
    NavigationDestinationItem(
      title: 'الموردون',
      routeName: AppRoutes.suppliers,
      icon: Icons.local_shipping_outlined,
      selectedIcon: Icons.local_shipping_rounded,
    ),
    NavigationDestinationItem(
      title: 'المشتريات',
      routeName: AppRoutes.purchaseOrders,
      icon: Icons.shopping_bag_outlined,
      selectedIcon: Icons.shopping_bag_rounded,
    ),
    NavigationDestinationItem(
      title: 'المخزون',
      routeName: AppRoutes.inventory,
      icon: Icons.warehouse_outlined,
      selectedIcon: Icons.warehouse_rounded,
    ),
    NavigationDestinationItem(
      title: 'المبيعات',
      routeName: AppRoutes.sales,
      icon: Icons.receipt_long_outlined,
      selectedIcon: Icons.receipt_long_rounded,
    ),
    NavigationDestinationItem(
      title: 'المصروفات',
      routeName: AppRoutes.expenses,
      icon: Icons.payments_outlined,
      selectedIcon: Icons.payments_rounded,
    ),
    NavigationDestinationItem(
      title: 'تصنيفات المصروفات',
      routeName: AppRoutes.expenseCategories,
      icon: Icons.category_outlined,
      selectedIcon: Icons.category_rounded,
    ),
  ];

  // خمسة اختصارات فقط للهاتف.
  // الأرقام هي فهارس الفروع الحقيقية وليست فهارس قائمة جديدة.
  static const mobileBranchIndexes = <int>[
    0, // Home
    1, // POS
    3, // Products
    8, // Inventory
    9, // Sales
  ];

  static const mobileLabels = <String>[
    'الرئيسية',
    'البيع',
    'إدارة المنتجات',
    'المخزون',
    'المبيعات',
  ];

  static const mobileIcons = <IconData>[
    Icons.home_outlined,
    Icons.point_of_sale_outlined,
    Icons.inventory_2_outlined,
    Icons.warehouse_outlined,
    Icons.receipt_long_outlined,
  ];

  static const mobileSelectedIcons = <IconData>[
    Icons.home_rounded,
    Icons.point_of_sale_rounded,
    Icons.inventory_2_rounded,
    Icons.warehouse_rounded,
    Icons.receipt_long_rounded,
  ];

  // صفحات خارج الفروع الرئيسية.
  static const actions = <NavigationActionItem>[
    NavigationActionItem(
      title: 'المرتجعات',
      routeName: AppRoutes.returns,
      icon: Icons.assignment_return_outlined,
    ),
    NavigationActionItem(
      title: 'التقارير',
      routeName: AppRoutes.reports,
      icon: Icons.analytics_outlined,
    ),
    NavigationActionItem(
      title: 'الإعدادات',
      routeName: AppRoutes.settings,
      icon: Icons.settings_outlined,
    ),
    NavigationActionItem(
      title: 'النسخ الاحتياطي',
      routeName: AppRoutes.backup,
      icon: Icons.backup_outlined,
    ),
  ];
}

class NavigationDestinationItem {
  final String title;
  final String routeName;
  final IconData icon;
  final IconData selectedIcon;

  const NavigationDestinationItem({
    required this.title,
    required this.routeName,
    required this.icon,
    required this.selectedIcon,
  });
}

class NavigationActionItem {
  final String title;
  final String routeName;
  final IconData icon;

  const NavigationActionItem({
    required this.title,
    required this.routeName,
    required this.icon,
  });
}
