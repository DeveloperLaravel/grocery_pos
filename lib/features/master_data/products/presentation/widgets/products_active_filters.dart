import 'package:flutter/material.dart';

import '../bloc/products_state.dart';

class ProductsActiveFilters extends StatelessWidget {
  final ProductsState state;
  final VoidCallback onClearAll;
  final VoidCallback onClearSearch;

  const ProductsActiveFilters({
    super.key,
    required this.state,
    required this.onClearAll,
    required this.onClearSearch,
  });

  @override
  Widget build(BuildContext context) {
    final hasCategory = state.selectedCategoryId != null;
    final hasBrand = state.selectedBrandId != null;
    final hasSearch = state.searchQuery.isNotEmpty;

    if (!hasCategory && !hasBrand && !hasSearch) {
      return const SizedBox(height: 8);
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          if (hasSearch)
            InputChip(
              label: Text('البحث: ${state.searchQuery}'),
              onDeleted: onClearSearch,
            ),
          if (hasCategory)
            InputChip(
              label: Text('التصنيف رقم ${state.selectedCategoryId}'),
              onDeleted: onClearAll,
            ),
          if (hasBrand)
            InputChip(
              label: Text('العلامة التجارية رقم ${state.selectedBrandId}'),
              onDeleted: onClearAll,
            ),
        ],
      ),
    );
  }
}
