import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../app/router/app_navigation.dart';
import '../../domain/entities/product/product.dart';
import '../bloc/products_bloc.dart';
import '../bloc/products_event.dart';
import '../bloc/products_state.dart';
import '../widgets/products_active_filters.dart';
import '../widgets/products_content.dart';
import '../widgets/products_header.dart';
import '../widgets/products_search.dart';
import '../widgets/products_section_header.dart';
import '../widgets/products_statistics.dart';

class ProductsPage extends StatefulWidget {
  const ProductsPage({super.key});

  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final bloc = context.read<ProductsBloc>();
      bloc.add(const ProductsEvent.load());
      bloc.add(const ProductsEvent.watch());
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _search(String value) {
    context.read<ProductsBloc>().add(ProductsEvent.search(value));
  }

  Future<void> _refresh() async {
    final bloc = context.read<ProductsBloc>();
    bloc.add(const ProductsEvent.load());
    await bloc.stream.firstWhere(
      (state) => state.status != ProductsStatus.loading,
    );
  }

  void _clearFilters() {
    _searchController.clear();
    context.read<ProductsBloc>().add(const ProductsEvent.clearFilters());
    setState(() {});
  }

  void _openCategories() {
    AppNavigation.categories(context);
  }

  Future<void> _confirmDelete(Product product) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(
          Icons.delete_outline_rounded,
          color: Colors.red,
          size: 34,
        ),
        title: const Text('حذف المنتج'),
        content: Text(
          'هل أنت متأكد من حذف المنتج "${product.name}"؟',
          textAlign: TextAlign.center,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('حذف'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      context.read<ProductsBloc>().add(ProductsEvent.delete(product.id));
    }
  }

  void _showProductActions(Product product) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (sheetContext) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.visibility_outlined),
                title: const Text('عرض التفاصيل'),
                onTap: () {
                  Navigator.pop(sheetContext);
                  AppNavigation.productDetails(context, product.id);
                },
              ),
              ListTile(
                leading: const Icon(Icons.edit_outlined),
                title: const Text('تعديل المنتج'),
                onTap: () {
                  Navigator.pop(sheetContext);
                  AppNavigation.productEdit(context, product.id);
                },
              ),
              ListTile(
                leading: const Icon(Icons.straighten_outlined),
                title: const Text('إدارة وحدات المنتج'),
                onTap: () {
                  Navigator.pop(sheetContext);
                  AppNavigation.productUnits(
                    context,
                    productName: product.name,
                    productId: product.id,
                  );
                },
              ),
              ListTile(
                leading: const Icon(
                  Icons.delete_outline_rounded,
                  color: Colors.red,
                ),
                title: const Text(
                  'حذف المنتج',
                  style: TextStyle(color: Colors.red),
                ),
                onTap: () {
                  Navigator.pop(sheetContext);
                  _confirmDelete(product);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return BlocConsumer<ProductsBloc, ProductsState>(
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
              behavior: SnackBarBehavior.floating,
              backgroundColor:
                  state.errorMessage != null ? colors.error : colors.primary,
            ),
          );
      },
      builder: (context, state) {
        return Scaffold(
          backgroundColor: colors.surface,
          body: SafeArea(
            child: RefreshIndicator(
              onRefresh: _refresh,
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverToBoxAdapter(
                    child: ProductsHeader(
                      onCategories: _openCategories,
                      onRefresh: () => context
                          .read<ProductsBloc>()
                          .add(const ProductsEvent.load()),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: ProductsStatistics(products: state.products),
                  ),
                  SliverToBoxAdapter(
                    child: ProductsSearch(
                      controller: _searchController,
                      onSearch: _search,
                      onCategories: () => AppNavigation.categories(context),
                      onClearFilters: _clearFilters,
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: ProductsActiveFilters(
                      state: state,
                      onClearAll: _clearFilters,
                      onClearSearch: () {
                        _searchController.clear();
                        _search('');
                        setState(() {});
                      },
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: ProductsSectionHeader(state: state),
                  ),
                  ProductsContent(
                    state: state,
                    onRetry: () => context
                        .read<ProductsBloc>()
                        .add(const ProductsEvent.load()),
                    onClear: _clearFilters,
                    onAdd: () => AppNavigation.productAdd(context),
                    onProductTap: (product) =>
                        AppNavigation.productDetails(context, product.id),
                    onProductMore: _showProductActions,
                  ),
                  const SliverToBoxAdapter(child: SizedBox(height: 100)),
                ],
              ),
            ),
          ),
          floatingActionButton: FloatingActionButton.extended(
            heroTag: 'products-add',
            onPressed: () => AppNavigation.productAdd(context),
            icon: const Icon(Icons.add_rounded),
            label: const Text('إضافة منتج'),
          ),
        );
      },
    );
  }
}
