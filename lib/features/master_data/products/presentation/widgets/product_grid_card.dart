
import 'package:flutter/material.dart';

import '../../../../../app/theme/app_colors.dart';
import '../../domain/entities/product/product.dart';
import 'product_image.dart';
import 'product_status_badge.dart';
import 'product_type_label.dart';

class ProductGridCard extends StatelessWidget {
  final Product product;
  final VoidCallback onTap;
  final VoidCallback onMore;

  const ProductGridCard({
    super.key,
    required this.product,
    required this.onTap,
    required this.onMore,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    final isLowStock = product.quantity <= product.minStock;
    final isOutOfStock = product.quantity <= 0;

    final stockColor = isOutOfStock
        ? AppColors.stockOut
        : isLowStock
            ? AppColors.stockLow
            : AppColors.stockAvailable;

    return Material(
      color: colors.surfaceContainerLow,
      borderRadius: BorderRadius.circular(18),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Container(
                      color: colors.surfaceContainerHighest,
                      child: ProductImage(
                        productId: product.id,
                        fallback: Icon(
                          Icons.inventory_2_outlined,
                          size: 34,
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),

                  // Product Status
                  Positioned(
                    top: 10,
                    right: 10,
                    child: ProductStatusBadge(
                      label: product.isActive ? 'نشط' : 'غير نشط',
                      color: product.isActive
                          ? AppColors.success
                          : colors.onSurfaceVariant,
                    ),
                  ),

                  // More Actions
                  Positioned(
                    top: 4,
                    left: 4,
                    child: Material(
                      color: colors.surface.withValues(alpha: 0.9),
                      shape: const CircleBorder(),
                      child: IconButton(
                        tooltip: 'المزيد',
                        onPressed: onMore,
                        icon: Icon(
                          Icons.more_vert_rounded,
                          color: colors.onSurface,
                        ),
                      ),
                    ),
                  ),

                  // Stock Status
                  if (isOutOfStock || isLowStock)
                    Positioned(
                      bottom: 10,
                      right: 10,
                      child: ProductStatusBadge(
                        label: isOutOfStock
                            ? 'نفد المخزون'
                            : 'مخزون منخفض',
                        color: stockColor,
                      ),
                    ),
                ],
              ),
            ),

            // Product Information
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: colors.onSurface,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    productTypeLabel(product.productType),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: colors.onSurfaceVariant,
                    ),
                  ),

                  const SizedBox(height: 9),

                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${product.salePrice.toStringAsFixed(2)} د.ل',
                          style: theme.textTheme.titleMedium?.copyWith(
                            color: AppColors.revenue,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),

                      Flexible(
                        child: Text(
                          '${product.quantity} ${product.baseUnit}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.end,
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: stockColor,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ],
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
