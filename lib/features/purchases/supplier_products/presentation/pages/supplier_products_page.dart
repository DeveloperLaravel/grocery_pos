import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../master_data/products/presentation/bloc/products_bloc.dart';
import '../../../../master_data/products/presentation/bloc/products_state.dart';
import '../../domain/entities/supplier_product.dart';
import '../bloc/supplier_products_bloc.dart';
import '../bloc/supplier_products_event.dart';
import '../bloc/supplier_products_state.dart';
import 'widgets/supplier_product_card.dart';
import 'widgets/supplier_product_empty_state.dart';
import 'widgets/supplier_product_search.dart';

class SupplierProductsPage extends StatefulWidget {
  final int supplierId;

  const SupplierProductsPage({
    super.key,
    required this.supplierId,
  });

  @override
  State<SupplierProductsPage> createState() => _SupplierProductsPageState();
}

class _SupplierProductsPageState extends State<SupplierProductsPage> {
  String _searchQuery = '';

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _watchSupplierProducts();
    });
  }

  @override
  void didUpdateWidget(covariant SupplierProductsPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.supplierId != widget.supplierId) {
      _watchSupplierProducts();
    }
  }

  void _watchSupplierProducts() {
    context.read<SupplierProductsBloc>().add(
          SupplierProductsEvent.watchBySupplier(
            supplierId: widget.supplierId,
          ),
        );
  }

  void _addProduct() {
    context.pushNamed(
      'supplierProductAdd',
      pathParameters: {
        'supplierId': widget.supplierId.toString(),
      },
    );
  }

  void _editProduct(SupplierProduct product) {
    context.pushNamed(
      'supplierProductEdit',
      pathParameters: {
        'supplierId': widget.supplierId.toString(),
        'id': product.id.toString(),
      },
      extra: product,
    );
  }

  void _showDetails(SupplierProduct product) {
    context.pushNamed(
      'supplierProductDetails',
      pathParameters: {
        'supplierId': widget.supplierId.toString(),
        'id': product.id.toString(),
      },
      extra: product,
    );
  }

  Future<void> _deleteProduct(SupplierProduct product) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('حذف المنتج'),
        content: const Text(
          'هل أنت متأكد من حذف ارتباط المنتج بهذا المورد؟',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
            ),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('حذف'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      context.read<SupplierProductsBloc>().add(
            SupplierProductsEvent.delete(id: product.id),
          );
    }
  }

  void _archiveProduct(SupplierProduct product) {
    context.read<SupplierProductsBloc>().add(
          SupplierProductsEvent.archive(id: product.id),
        );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('منتجات المورد'),
        actions: [
          IconButton(
            tooltip: 'تحديث',
            onPressed: () {
              context.read<SupplierProductsBloc>().add(
                    SupplierProductsEvent.watchBySupplier(
                      supplierId: widget.supplierId,
                    ),
                  );
            },
            icon: const Icon(Icons.refresh),
          ),
          const SizedBox(width: 8),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addProduct,
        icon: const Icon(Icons.add),
        label: const Text('إضافة منتج'),
      ),
      body: BlocConsumer<SupplierProductsBloc, SupplierProductsState>(
        listenWhen: (previous, current) =>
            previous.successMessage != current.successMessage ||
            previous.errorMessage != current.errorMessage,
        listener: (context, state) {
          final message = state.successMessage ?? state.errorMessage;

          if (message == null || message.isEmpty) return;

          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(message),
                backgroundColor:
                    state.errorMessage != null ? colors.error : colors.primary,
              ),
            );

          context.read<SupplierProductsBloc>().add(
                const SupplierProductsEvent.clearMessages(),
              );
        },
        builder: (context, state) {
          return BlocBuilder<ProductsBloc, ProductsState>(
            builder: (context, productsState) {
              final productNames = {
                for (final product in productsState.products)
                  product.id: product.name,
              };

              return Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        SupplierProductSearch(
                          onChanged: (value) =>
                              setState(() => _searchQuery = value.trim()),
                        ),
                        const SizedBox(height: 14),
                        Row(
                          children: [
                            _SummaryItem(
                              title: 'إجمالي المنتجات',
                              value: state.products.length.toString(),
                              icon: Icons.inventory_2_outlined,
                            ),
                            const SizedBox(width: 10),
                            _SummaryItem(
                              title: 'المفضلة',
                              value: state.products
                                  .where((e) => e.isPreferred)
                                  .length
                                  .toString(),
                              icon: Icons.star_outline,
                            ),
                            const SizedBox(width: 10),
                            _SummaryItem(
                              title: 'النشطة',
                              value: state.products
                                  .where((e) => e.isActive)
                                  .length
                                  .toString(),
                              icon: Icons.check_circle_outline,
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: _buildBody(state, productNames),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildBody(
    SupplierProductsState state,
    Map<int, String> productNames,
  ) {
    final query = _searchQuery.toLowerCase();
    final products = state.products.where((product) {
      return query.isEmpty ||
          productNames[product.productId]?.toLowerCase().contains(query) ==
              true ||
          product.productId.toString().contains(query) ||
          product.supplierProductCode?.toLowerCase().contains(query) == true ||
          product.supplierBarcode?.toLowerCase().contains(query) == true;
    }).toList();

    if (state.isLoading && state.products.isEmpty) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (state.status == SupplierProductsStatus.failure &&
        state.products.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.error_outline,
                size: 55,
                color: Colors.red,
              ),
              const SizedBox(height: 12),
              Text(
                state.errorMessage ?? 'حدث خطأ أثناء تحميل البيانات',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              FilledButton.icon(
                onPressed: () {
                  context.read<SupplierProductsBloc>().add(
                        SupplierProductsEvent.watchBySupplier(
                          supplierId: widget.supplierId,
                        ),
                      );
                },
                icon: const Icon(Icons.refresh),
                label: const Text('إعادة المحاولة'),
              ),
            ],
          ),
        ),
      );
    }

    if (products.isEmpty) {
      return SupplierProductEmptyState(
        searching: _searchQuery.isNotEmpty,
        onAdd: _addProduct,
      );
    }

    return RefreshIndicator(
      onRefresh: () async {
        context.read<SupplierProductsBloc>().add(
              SupplierProductsEvent.watchBySupplier(
                supplierId: widget.supplierId,
              ),
            );
        await Future<void>.delayed(const Duration(milliseconds: 300));
      },
      child: ListView.separated(
        padding: const EdgeInsetsDirectional.fromSTEB(
          16,
          4,
          16,
          100,
        ),
        itemCount: products.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final product = products[index];

          return SupplierProductCard(
            product: product,
            productName: productNames[product.productId] ??
                'المنتج رقم ${product.productId}',
            onTap: () => _showDetails(product),
            onEdit: () => _editProduct(product),
            onDelete: () => _deleteProduct(product),
            onArchive: () => _archiveProduct(product),
          );
        },
      ),
    );
  }
}

class _SummaryItem extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const _SummaryItem({
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 8,
          vertical: 12,
        ),
        decoration: BoxDecoration(
          color: colors.surface,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: colors.outlineVariant,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              size: 20,
              color: colors.primary,
            ),
            const SizedBox(height: 6),
            Text(
              value,
              style: const TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 10,
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
