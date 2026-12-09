import 'package:flutter/material.dart';
import '../../../../../app/theme/app_colors.dart';
import '../../domain/entities/product/product.dart';
import 'statistic_card.dart';

class ProductsStatistics extends StatelessWidget {
  final List<Product> products;

  const ProductsStatistics({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    final activeCount = products.where((p) => p.isActive).length;
    final lowStockCount =
        products.where((p) => p.quantity <= p.minStock).length;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: Row(
        children: [
          Expanded(
            child: StatisticCard(
              title: 'المنتجات',
              value: products.length.toString(),
              icon: Icons.inventory_2_outlined,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: StatisticCard(
              title: 'نشطة',
              value: activeCount.toString(),
              icon: Icons.check_circle_outline_rounded,
              color: Colors.green,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: StatisticCard(
              title: 'مخزون منخفض',
              value: lowStockCount.toString(),
              icon: Icons.warning_amber_rounded,
              color: Colors.orange,
            ),
          ),
        ],
      ),
    );
  }
}
