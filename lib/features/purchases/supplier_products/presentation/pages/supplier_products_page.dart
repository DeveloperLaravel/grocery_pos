
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../app/router/app_navigation.dart';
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
  State<SupplierProductsPage> createState() =>
      _SupplierProductsPageState();
}

class _SupplierProductsPageState
    extends State<SupplierProductsPage> {
  String _searchQuery = '';

  // =====================================================
  // Lifecycle
  // =====================================================

  @override
  void initState() {
    super.initState();

    _watchSupplierProducts();
  }

  @override
  void didUpdateWidget(
    covariant SupplierProductsPage oldWidget,
  ) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.supplierId != widget.supplierId) {
      _searchQuery = '';
      _watchSupplierProducts();
    }
  }

  // =====================================================
  // Load Supplier Products
  // =====================================================

  void _watchSupplierProducts() {
    context.read<SupplierProductsBloc>().add(
          SupplierProductsEvent.watchBySupplier(
            supplierId: widget.supplierId,
          ),
        );
  }

  // =====================================================
  // Search
  // =====================================================

  void _onSearchChanged(String value) {
    setState(() {
      _searchQuery = value.trim();
    });
  }

  // =====================================================
  // Navigation
  // =====================================================

  void _addProduct() {
    AppNavigation.supplierProductAdd(
      context,
      widget.supplierId,
    );
  }

  void _editProduct(SupplierProduct product) {
    AppNavigation.supplierProductEdit(
      context,
      supplierId: widget.supplierId,
      product: product,
    );
  }

  void _showDetails(SupplierProduct product) {
    AppNavigation.supplierProductDetails(
      context,
      supplierId: widget.supplierId,
      productId: product.productId,
      product: product,
    );
  }

  // =====================================================
  // Delete
  // =====================================================

  Future<void> _deleteProduct(
    SupplierProduct product,
  ) async {
    final colors = Theme.of(context).colorScheme;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          icon: Icon(
            Icons.delete_outline_rounded,
            color: colors.error,
            size: 32,
          ),
          title: const Text('حذف المنتج'),
          content: const Text(
            'هل أنت متأكد من حذف ارتباط المنتج بهذا المورد؟',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(dialogContext).pop(false);
              },
              child: const Text('إلغاء'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: colors.error,
              ),
              onPressed: () {
                Navigator.of(dialogContext).pop(true);
              },
              child: const Text('حذف'),
            ),
          ],
        );
      },
    );

    if (!mounted || confirmed != true) return;

    context.read<SupplierProductsBloc>().add(
          SupplierProductsEvent.delete(
            id: product.id,
          ),
        );
  }

  // =====================================================
  // Archive
  // =====================================================

  void _archiveProduct(SupplierProduct product) {
    context.read<SupplierProductsBloc>().add(
          SupplierProductsEvent.archive(
            id: product.id,
          ),
        );
  }

  // =====================================================
  // Refresh
  // =====================================================

  Future<void> _refresh() async {
    final bloc = context.read<SupplierProductsBloc>();

    // الاستماع قبل إرسال الحدث حتى لا نفقد نتيجة التحميل.
    final completed = bloc.stream.firstWhere(
      (state) => !state.isLoading,
    );

    bloc.add(
      SupplierProductsEvent.watchBySupplier(
        supplierId: widget.supplierId,
      ),
    );

    await completed;
  }

  // =====================================================
  // Messages
  // =====================================================

  void _showMessage(
    BuildContext context,
    SupplierProductsState state,
  ) {
    final message = state.errorMessage ?? state.successMessage;

    if (message == null || message.isEmpty) return;

    final colors = Theme.of(context).colorScheme;
    final isError = state.errorMessage != null;

    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: isError
              ? colors.error
              : colors.primary,
          behavior: SnackBarBehavior.floating,
        ),
      );

    context.read<SupplierProductsBloc>().add(
          const SupplierProductsEvent.clearMessages(),
        );
  }

  // =====================================================
  // Build
  // =====================================================

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('منتجات المورد'),
        actions: [
          IconButton(
            tooltip: 'تحديث',
            onPressed: _watchSupplierProducts,
            icon: const Icon(Icons.refresh_rounded),
          ),
          const SizedBox(width: 8),
        ],
      ),

      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'supplier-products-add',
        onPressed: _addProduct,
        icon: const Icon(Icons.add_rounded),
        label: const Text('إضافة منتج'),
      ),

      body: BlocConsumer<
          SupplierProductsBloc,
          SupplierProductsState>(
        listenWhen: (previous, current) {
          return previous.successMessage !=
                  current.successMessage ||
              previous.errorMessage !=
                  current.errorMessage;
        },
        listener: _showMessage,
        builder: (context, state) {
          return BlocBuilder<ProductsBloc, ProductsState>(
            builder: (context, productsState) {
              final productNames = {
                for (final product in productsState.products)
                  product.id: product.name,
              };

              return Column(
                children: [
                  _buildHeader(
                    state: state,
                  ),

                  Expanded(
                    child: _buildBody(
                      state: state,
                      productNames: productNames,
                    ),
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }

  // =====================================================
  // Header
  // =====================================================

  Widget _buildHeader({
    required SupplierProductsState state,
  }) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          SupplierProductSearch(
            onChanged: _onSearchChanged,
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
                    .where((item) => item.isPreferred)
                    .length
                    .toString(),
                icon: Icons.star_outline_rounded,
              ),

              const SizedBox(width: 10),

              _SummaryItem(
                title: 'النشطة',
                value: state.products
                    .where((item) => item.isActive)
                    .length
                    .toString(),
                icon: Icons.check_circle_outline_rounded,
              ),
            ],
          ),
        ],
      ),
    );
  }

  // =====================================================
  // Body
  // =====================================================

  Widget _buildBody({
    required SupplierProductsState state,
    required Map<int, String> productNames,
  }) {
    final query = _searchQuery.toLowerCase();

    final products = state.products.where((product) {
      if (query.isEmpty) return true;

      final productName =
          productNames[product.productId]?.toLowerCase() ?? '';

      final supplierCode =
          product.supplierProductCode?.toLowerCase() ?? '';

      final barcode =
          product.supplierBarcode?.toLowerCase() ?? '';

      return productName.contains(query) ||
          product.productId.toString().contains(query) ||
          supplierCode.contains(query) ||
          barcode.contains(query);
    }).toList();

    // Initial Loading
    if (state.isLoading && state.products.isEmpty) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    // Failure
    if (state.status == SupplierProductsStatus.failure &&
        state.products.isEmpty) {
      return _buildErrorState(state);
    }

    // Empty
    if (products.isEmpty) {
      return SupplierProductEmptyState(
        searching: _searchQuery.isNotEmpty,
        onAdd: _addProduct,
      );
    }

    // Products List
    return RefreshIndicator(
      onRefresh: _refresh,
      child: ListView.separated(
        physics: const AlwaysScrollableScrollPhysics(),

        padding: const EdgeInsetsDirectional.fromSTEB(
          16,
          4,
          16,
          100,
        ),

        itemCount: products.length,

        separatorBuilder: (_, __) {
          return const SizedBox(height: 10);
        },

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

  // =====================================================
  // Error State
  // =====================================================

  Widget _buildErrorState(
    SupplierProductsState state,
  ) {
    final colors = Theme.of(context).colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline_rounded,
              size: 55,
              color: colors.error,
            ),

            const SizedBox(height: 12),

            Text(
              state.errorMessage ??
                  'حدث خطأ أثناء تحميل منتجات المورد',
              textAlign: TextAlign.center,
            ),

            const SizedBox(height: 16),

            FilledButton.icon(
              onPressed: _watchSupplierProducts,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('إعادة المحاولة'),
            ),
          ],
        ),
      ),
    );
  }
}

// =========================================================
// Summary Item
// =========================================================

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

            const SizedBox(height: 3),

            Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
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
