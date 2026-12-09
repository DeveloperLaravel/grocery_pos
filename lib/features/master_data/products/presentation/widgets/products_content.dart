import 'package:flutter/material.dart';
import '../../domain/entities/product/product.dart';
import '../bloc/products_state.dart';
import 'product_grid_card.dart';
import 'product_list_card.dart';
import 'products_error_view.dart';
import 'package:grocery_pos/core/widgets/products_empty_state.dart';

class ProductsContent extends StatelessWidget {
  final ProductsState state;
  final VoidCallback onRetry;
  final VoidCallback onClear;
  final VoidCallback onAdd;
  final ValueChanged<Product> onProductTap;
  final ValueChanged<Product> onProductMore;

  const ProductsContent({
    super.key,
    required this.state,
    required this.onRetry,
    required this.onClear,
    required this.onAdd,
    required this.onProductTap,
    required this.onProductMore,
  });

  @override
  Widget build(BuildContext context) {
    if (state.isLoading && state.products.isEmpty) {
      return const SliverFillRemaining(
        hasScrollBody: false,
        child: Center(child: CircularProgressIndicator()),
      );
    }

    if (state.status == ProductsStatus.failure && state.products.isEmpty) {
      return SliverFillRemaining(
        hasScrollBody: false,
        child: ProductsErrorView(
          message: state.errorMessage ?? 'حدث خطأ أثناء تحميل المنتجات',
          onRetry: onRetry,
        ),
      );
    }

    if (state.products.isEmpty) {
      return SliverFillRemaining(
        hasScrollBody: false,
        child: ProductsEmptyState(
          searching: state.searchQuery.isNotEmpty,
          onClear: onClear,
          onAdd: onAdd,
        ),
      );
    }

    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      sliver: SliverLayoutBuilder(
        builder: (context, constraints) {
          final width = constraints.crossAxisExtent;
          final count = width >= 1100
              ? 4
              : width >= 700
                  ? 3
                  : width >= 450
                      ? 2
                      : 1;

          if (count == 1) {
            return SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final product = state.products[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: ProductListCard(
                      product: product,
                      onTap: () => onProductTap(product),
                      onMore: () => onProductMore(product),
                    ),
                  );
                },
                childCount: state.products.length,
              ),
            );
          }

          return SliverGrid(
            delegate: SliverChildBuilderDelegate(
              (context, index) {
                final product = state.products[index];
                return ProductGridCard(
                  product: product,
                  onTap: () => onProductTap(product),
                  onMore: () => onProductMore(product),
                );
              },
              childCount: state.products.length,
            ),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: count,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              mainAxisExtent: 270,
            ),
          );
        },
      ),
    );
  }
}
