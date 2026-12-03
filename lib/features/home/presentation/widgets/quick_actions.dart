import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import 'cards/quick_action_card.dart';

class QuickActions extends StatelessWidget {
  final VoidCallback onNewSale;
  final VoidCallback onProducts;
  final VoidCallback onInventory;
  final VoidCallback onReports;

  const QuickActions({
    super.key,
    required this.onNewSale,
    required this.onProducts,
    required this.onInventory,
    required this.onReports,
  });

  @override
  Widget build(BuildContext context) {
    final actions = [
      QuickActionCard(
        title: 'بيع جديد',
        icon: Icons.point_of_sale_rounded,
        color: AppColors.primary,
        onTap: onNewSale,
      ),
      QuickActionCard(
        title: 'المنتجات',
        icon: Icons.inventory_2_outlined,
        color: AppColors.info,
        onTap: onProducts,
      ),
      QuickActionCard(
        title: 'المخزون',
        icon: Icons.warehouse_outlined,
        color: AppColors.warning,
        onTap: onInventory,
      ),
      QuickActionCard(
        title: 'التقارير',
        icon: Icons.bar_chart_rounded,
        color: AppColors.secondary,
        onTap: onReports,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        const spacing = 12.0;
        final columns = constraints.maxWidth >= 760 ? 4 : 2;
        final itemWidth =
            (constraints.maxWidth - spacing * (columns - 1)) / columns;

        return Wrap(
          spacing: spacing,
          runSpacing: spacing,
          children: actions
              .map(
                (action) => SizedBox(
                  width: itemWidth,
                  height: 72,
                  child: action,
                ),
              )
              .toList(),
        );
      },
    );
  }
}
