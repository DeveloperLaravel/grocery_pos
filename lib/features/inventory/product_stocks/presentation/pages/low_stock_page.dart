import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/product_stock.dart';
import '../bloc/product_stocks_bloc.dart';
import '../bloc/product_stocks_event.dart';
import '../bloc/product_stocks_state.dart';

class LowStockPage extends StatefulWidget {
  const LowStockPage({super.key});

  @override
  State<LowStockPage> createState() => _LowStockPageState();
}

class _LowStockPageState extends State<LowStockPage> {
  @override
  void initState() {
    super.initState();
    _watchLowStocks();
  }

  void _watchLowStocks() {
    final bloc = context.read<ProductStocksBloc>();
    bloc
      ..add(const ProductStocksEvent.loadLowStocks())
      ..add(const ProductStocksEvent.watchLowStocks());
  }

  void _refresh() {
    context.read<ProductStocksBloc>().add(
          const ProductStocksEvent.loadLowStocks(),
        );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('المنتجات منخفضة المخزون'),
        actions: [
          IconButton(
            tooltip: 'تحديث',
            onPressed: _refresh,
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: BlocBuilder<ProductStocksBloc, ProductStocksState>(
        builder: (context, state) {
          if (state.isLoading && state.lowStocks.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state.errorMessage != null && state.lowStocks.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      state.errorMessage!,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: _refresh,
                      icon: const Icon(Icons.refresh_rounded),
                      label: const Text('إعادة المحاولة'),
                    ),
                  ],
                ),
              ),
            );
          }

          if (state.lowStocks.isEmpty) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.inventory_2_outlined,
                      size: 52,
                      color: colors.onSurfaceVariant,
                    ),
                    const SizedBox(height: 12),
                    const Text('لا توجد منتجات منخفضة المخزون'),
                  ],
                ),
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async => _refresh(),
            child: ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: state.lowStocks.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                return _LowStockTile(stock: state.lowStocks[index]);
              },
            ),
          );
        },
      ),
    );
  }
}

class _LowStockTile extends StatelessWidget {
  final ProductStock stock;

  const _LowStockTile({required this.stock});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final isOutOfStock = stock.isOutOfStock;

    return Card(
      child: ListTile(
        leading: Icon(
          isOutOfStock ? Icons.remove_shopping_cart : Icons.warning_amber,
          color: isOutOfStock ? colors.error : colors.tertiary,
        ),
        title: Text('المنتج رقم ${stock.productId}'),
        subtitle: Text('المخزن ${stock.storeId} • حد التنبيه ${stock.minStock}'),
        trailing: Text(
          stock.availableQuantity.toStringAsFixed(2),
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: isOutOfStock ? colors.error : colors.tertiary,
                fontWeight: FontWeight.bold,
              ),
        ),
      ),
    );
  }
}
