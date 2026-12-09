import 'package:flutter/material.dart';

import '../bloc/products_state.dart';

class ProductsSectionHeader extends StatelessWidget {
  final ProductsState state;

  const ProductsSectionHeader({super.key, required this.state});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'قائمة المنتجات',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
            ),
          ),
          Text(
            '${state.productsCount} منتج',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
          ),
          if (state.isWatching) ...[
            const SizedBox(width: 8),
            Icon(Icons.sync_rounded, size: 16, color: colors.primary),
          ],
        ],
      ),
    );
  }
}
