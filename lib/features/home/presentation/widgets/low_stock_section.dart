import 'dart:io';
import 'motion.dart';

import 'package:flutter/material.dart';

import '../../../../app/router/app_navigation.dart';
import '../../../../app/theme/app_colors.dart';
import '../../domain/entities/home_dashboard.dart';

class LowStockSection extends StatelessWidget {
  final List<HomeLowStockProduct> products;

  const LowStockSection({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    if (products.isEmpty) {
      return Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.check_circle_outline_rounded,
                color: AppColors.success,
              ),
              const SizedBox(width: 10),
              Flexible(
                child: Text(
                  'جميع المنتجات متوفرة بمستوى مخزون جيد',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    }

    return Column(
      children: products.map((product) {
        final isOutOfStock = product.quantity <= 0;
        final indicatorColor = isOutOfStock ? colors.error : AppColors.warning;

        return Card(
          margin: const EdgeInsets.only(bottom: 10),
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            onTap: () => AppNavigation.productDetails(context, product.id),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              child: Row(
                children: [
                  Container(
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: indicatorColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: _ProductImage(
                      path: product.imagePath,
                      fallback: Icon(
                        isOutOfStock
                            ? Icons.remove_shopping_cart_outlined
                            : Icons.inventory_2_outlined,
                        color: indicatorColor,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          product.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: colors.onSurface,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        TweenAnimationBuilder<double>(
                          duration: motionTime(context, 950),
                          curve: Curves.easeOutCubic,
                          tween: Tween(begin: 0.0, end: product.minStock <= 0
                              ? 0.0 : (product.quantity / product.minStock).clamp(0.0, 1.0).toDouble()),
                          builder: (_, v, child) => LinearProgressIndicator(
                            value: v, minHeight: 6, color: indicatorColor,
                            backgroundColor: colors.surfaceContainerHighest,
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        if (product.barcode.isNotEmpty) ...[
                          const SizedBox(height: 4),
                          Text(
                            product.barcode,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: colors.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  SizedBox(
                    width: MediaQuery.sizeOf(context).width < 420 ? 78 : 110,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          isOutOfStock ? 'نفد' : _formatQuantity(product.quantity),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.titleSmall?.copyWith(
                            color: indicatorColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'الحد الأدنى ${_formatQuantity(product.minStock)}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 4),
                  Icon(
                    Icons.chevron_left_rounded,
                    color: colors.onSurfaceVariant,
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  String _formatQuantity(double quantity) {
    return quantity == quantity.truncateToDouble()
        ? quantity.toInt().toString()
        : quantity.toStringAsFixed(2);
  }
}

class _ProductImage extends StatelessWidget {
  final String? path;
  final Widget fallback;

  const _ProductImage({required this.path, required this.fallback});

  @override
  Widget build(BuildContext context) {
    final imagePath = path?.trim();
    if (imagePath == null || imagePath.isEmpty) {
      return Center(child: fallback);
    }

    final image =
        imagePath.startsWith('http://') || imagePath.startsWith('https://')
        ? Image.network(imagePath, fit: BoxFit.cover)
        : Image.file(File(imagePath), fit: BoxFit.cover);

    return Image(
      image: image.image,
      fit: BoxFit.cover,
      errorBuilder: (_, _, _) => Center(child: fallback),
    );
  }
}
