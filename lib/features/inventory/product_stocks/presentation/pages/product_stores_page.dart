import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/product_stock.dart';
import '../bloc/product_stocks_bloc.dart';
import '../bloc/product_stocks_event.dart';
import '../bloc/product_stocks_state.dart';

enum StockFilter {
  all,
  low,
  out,
  inactive,
}

class ProductStocksPage extends StatefulWidget {
  final int storeId;
  final String? storeName;

  const ProductStocksPage({
    super.key,
    required this.storeId,
    this.storeName,
  });

  @override
  State<ProductStocksPage> createState() => _ProductStocksPageState();
}

class _ProductStocksPageState extends State<ProductStocksPage> {
  final TextEditingController _searchController = TextEditingController();

  StockFilter _filter = StockFilter.all;

  @override
  void initState() {
    super.initState();

    _loadStocks();
  }

  void _loadStocks() {
    final bloc = context.read<ProductStocksBloc>();

    bloc.add(
      ProductStocksEvent.loadByStore(
        storeId: widget.storeId,
      ),
    );

    bloc.add(
      ProductStocksEvent.loadStatistics(
        storeId: widget.storeId,
      ),
    );

    bloc.add(
      ProductStocksEvent.watchByStore(
        storeId: widget.storeId,
      ),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();

    super.dispose();
  }

  void _refresh() {
    final bloc = context.read<ProductStocksBloc>();

    bloc.add(
      ProductStocksEvent.loadByStore(
        storeId: widget.storeId,
      ),
    );

    bloc.add(
      ProductStocksEvent.loadStatistics(
        storeId: widget.storeId,
      ),
    );
  }

  // =====================================================
  // Filtering
  // =====================================================

  List<ProductStock> _filterStocks(
    List<ProductStock> stocks,
  ) {
    final query = _searchController.text.trim().toLowerCase();

    return stocks.where((stock) {
      final matchesSearch = query.isEmpty ||
          stock.productId.toString().contains(query) ||
          stock.id.toString().contains(query);

      if (!matchesSearch) return false;

      switch (_filter) {
        case StockFilter.all:
          return true;

        case StockFilter.low:
          return stock.isLowStock && !stock.isOutOfStock;

        case StockFilter.out:
          return stock.isOutOfStock;

        case StockFilter.inactive:
          return !stock.isActive;
      }
    }).toList();
  }

  // =====================================================
  // Activation
  // =====================================================

  Future<void> _toggleStatus(
    ProductStock stock,
  ) async {
    final action = stock.isActive ? 'إيقاف' : 'تفعيل';

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text('$action رصيد المنتج'),
          content: Text(
            'هل تريد $action سجل رصيد المنتج رقم '
            '${stock.productId}؟',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('إلغاء'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: Text(action),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !mounted) return;

    final bloc = context.read<ProductStocksBloc>();

    if (stock.isActive) {
      bloc.add(
        ProductStocksEvent.deactivate(id: stock.id),
      );
    } else {
      bloc.add(
        ProductStocksEvent.activate(id: stock.id),
      );
    }
  }

  // =====================================================
  // Details
  // =====================================================

  void _showDetails(ProductStock stock) {
    context.read<ProductStocksBloc>().add(
          ProductStocksEvent.selectStock(stock: stock),
        );

    showDialog<void>(
      context: context,
      builder: (context) {
        return ProductStockDetailsDialog(
          stock: stock,
          onToggleStatus: () {
            Navigator.pop(context);
            _toggleStatus(stock);
          },
        );
      },
    );
  }

  // =====================================================
  // Build
  // =====================================================

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ProductStocksBloc, ProductStocksState>(
      listenWhen: (previous, current) =>
          previous.errorMessage != current.errorMessage ||
          previous.successMessage != current.successMessage,
      listener: (context, state) {
        if (state.errorMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.errorMessage!),
              backgroundColor: Colors.red.shade700,
            ),
          );
        }

        if (state.successMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.successMessage!),
              backgroundColor: Colors.green.shade700,
            ),
          );
        }
      },
      builder: (context, state) {
        final stocks = _filterStocks(state.stocks);

        final totalValue =
            state.stocks.where((stock) => stock.isActive).fold<double>(
                  0,
                  (sum, stock) => sum + stock.stockValue,
                );

        return Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                // Header
                ProductStocksHeader(
                  storeId: widget.storeId,
                  storeName: widget.storeName,
                  onRefresh: _refresh,
                  isLoading: state.isLoading,
                ),

                Expanded(
                  child: RefreshIndicator(
                    onRefresh: () async {
                      _refresh();
                    },
                    child: CustomScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      slivers: [
                        SliverPadding(
                          padding: const EdgeInsets.all(20),
                          sliver: SliverList(
                            delegate: SliverChildListDelegate([
                              // Statistics
                              ProductStocksStatistics(
                                totalProducts: state.totalProducts,
                                lowStockCount: state.lowStockCount,
                                outOfStockCount: state.outOfStockCount,
                                totalValue: totalValue,
                              ),

                              const SizedBox(height: 24),

                              // Search
                              ProductStocksSearchBar(
                                controller: _searchController,
                                onChanged: (_) {
                                  setState(() {});
                                },
                                onClear: () {
                                  _searchController.clear();
                                  setState(() {});
                                },
                              ),

                              const SizedBox(height: 16),

                              // Filters
                              ProductStocksFilterBar(
                                selected: _filter,
                                total: state.stocks.length,
                                low: state.stocks
                                    .where(
                                        (e) => e.isLowStock && !e.isOutOfStock)
                                    .length,
                                out: state.stocks
                                    .where((e) => e.isOutOfStock)
                                    .length,
                                inactive: state.stocks
                                    .where((e) => !e.isActive)
                                    .length,
                                onChanged: (value) {
                                  setState(() {
                                    _filter = value;
                                  });
                                },
                              ),

                              const SizedBox(height: 20),

                              // List header
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      'أرصدة المنتجات',
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium
                                          ?.copyWith(
                                            fontWeight: FontWeight.bold,
                                          ),
                                    ),
                                  ),
                                  Text(
                                    '${stocks.length} منتج',
                                    style:
                                        Theme.of(context).textTheme.bodySmall,
                                  ),
                                ],
                              ),

                              const SizedBox(height: 14),
                            ]),
                          ),
                        ),

                        // Loading
                        if (state.isLoading && state.stocks.isEmpty)
                          const SliverFillRemaining(
                            hasScrollBody: false,
                            child: Center(
                              child: CircularProgressIndicator(),
                            ),
                          )

                        // Error
                        else if (state.errorMessage != null &&
                            state.stocks.isEmpty)
                          SliverFillRemaining(
                            hasScrollBody: false,
                            child: _ErrorState(
                              onRetry: _refresh,
                            ),
                          )

                        // Empty
                        else if (stocks.isEmpty)
                          SliverFillRemaining(
                            hasScrollBody: false,
                            child: ProductStocksEmptyState(
                              searching: _searchController.text.isNotEmpty ||
                                  _filter != StockFilter.all,
                            ),
                          )

                        // Responsive list
                        else
                          SliverPadding(
                            padding: const EdgeInsetsDirectional.fromSTEB(
                                20, 0, 20, 24),
                            sliver: SliverLayoutBuilder(
                              builder: (context, constraints) {
                                final width = MediaQuery.sizeOf(context).width;

                                if (width >= 1100) {
                                  return SliverToBoxAdapter(
                                    child: ProductStockTable(
                                      stocks: stocks,
                                      onTap: _showDetails,
                                      onToggleStatus: _toggleStatus,
                                    ),
                                  );
                                }

                                return SliverList.separated(
                                  itemCount: stocks.length,
                                  separatorBuilder: (_, __) =>
                                      const SizedBox(height: 12),
                                  itemBuilder: (context, index) {
                                    final stock = stocks[index];

                                    return ProductStockCard(
                                      stock: stock,
                                      onTap: () => _showDetails(stock),
                                      onToggleStatus: () =>
                                          _toggleStatus(stock),
                                    );
                                  },
                                );
                              },
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

// =========================================================
// Header
// =========================================================

class ProductStocksHeader extends StatelessWidget {
  final int storeId;
  final String? storeName;
  final VoidCallback onRefresh;
  final bool isLoading;

  const ProductStocksHeader({
    super.key,
    required this.storeId,
    this.storeName,
    required this.onRefresh,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(
        20,
        18,
        20,
        12,
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: theme.colorScheme.primaryContainer,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(
              Icons.inventory_2_rounded,
              color: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'أرصدة المنتجات',
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  storeName ?? 'المخزن رقم $storeId',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          IconButton.filledTonal(
            tooltip: 'تحديث',
            onPressed: isLoading ? null : onRefresh,
            icon: isLoading
                ? const SizedBox(
                    width: 19,
                    height: 19,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                    ),
                  )
                : const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
    );
  }
}

// =========================================================
// Statistics
// =========================================================

class ProductStocksStatistics extends StatelessWidget {
  final int totalProducts;
  final int lowStockCount;
  final int outOfStockCount;
  final double totalValue;

  const ProductStocksStatistics({
    super.key,
    required this.totalProducts,
    required this.lowStockCount,
    required this.outOfStockCount,
    required this.totalValue,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 850
            ? 4
            : constraints.maxWidth >= 500
                ? 2
                : 2;

        return GridView.count(
          crossAxisCount: columns,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: constraints.maxWidth < 400 ? 1.55 : 1.9,
          children: [
            _StatisticsCard(
              title: 'إجمالي المنتجات',
              value: totalProducts.toString(),
              icon: Icons.inventory_2_outlined,
              color: const Color(0xFF087F5B),
            ),
            _StatisticsCard(
              title: 'مخزون منخفض',
              value: lowStockCount.toString(),
              icon: Icons.warning_amber_rounded,
              color: const Color(0xFFE5A43B),
            ),
            _StatisticsCard(
              title: 'نفد المخزون',
              value: outOfStockCount.toString(),
              icon: Icons.remove_shopping_cart_outlined,
              color: const Color(0xFFD94F55),
            ),
            _StatisticsCard(
              title: 'قيمة المخزون',
              value: totalValue.toStringAsFixed(2),
              subtitle: 'د.ل',
              icon: Icons.account_balance_wallet_outlined,
              color: const Color(0xFF4285D4),
            ),
          ],
        );
      },
    );
  }
}

class _StatisticsCard extends StatelessWidget {
  final String title;
  final String value;
  final String? subtitle;
  final IconData icon;
  final Color color;

  const _StatisticsCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(
          color: theme.colorScheme.outlineVariant,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(icon, color: color, size: 19),
              const SizedBox(width: 7),
              Expanded(
                child: Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall,
                ),
              ),
            ],
          ),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Row(
              children: [
                Text(
                  value,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(width: 5),
                  Text(
                    subtitle!,
                    style: theme.textTheme.bodySmall,
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// =========================================================
// Search
// =========================================================

class ProductStocksSearchBar extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  const ProductStocksSearchBar({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.onClear,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      onChanged: onChanged,
      decoration: InputDecoration(
        hintText: 'ابحث برقم المنتج أو رقم الرصيد...',
        prefixIcon: const Icon(Icons.search_rounded),
        suffixIcon: controller.text.isNotEmpty
            ? IconButton(
                onPressed: onClear,
                icon: const Icon(Icons.close_rounded),
              )
            : null,
      ),
    );
  }
}

// =========================================================
// Filters
// =========================================================

class ProductStocksFilterBar extends StatelessWidget {
  final StockFilter selected;
  final int total;
  final int low;
  final int out;
  final int inactive;
  final ValueChanged<StockFilter> onChanged;

  const ProductStocksFilterBar({
    super.key,
    required this.selected,
    required this.total,
    required this.low,
    required this.out,
    required this.inactive,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final filters = [
      (StockFilter.all, 'الكل', total),
      (StockFilter.low, 'منخفض', low),
      (StockFilter.out, 'نافد', out),
      (StockFilter.inactive, 'غير نشط', inactive),
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: filters.map((filter) {
          return Padding(
            padding: const EdgeInsetsDirectional.only(end: 8),
            child: ChoiceChip(
              selected: selected == filter.$1,
              label: Text('${filter.$2} (${filter.$3})'),
              onSelected: (_) => onChanged(filter.$1),
            ),
          );
        }).toList(),
      ),
    );
  }
}

// =========================================================
// Stock Card
// =========================================================

class ProductStockCard extends StatelessWidget {
  final ProductStock stock;
  final VoidCallback onTap;
  final VoidCallback onToggleStatus;

  const ProductStockCard({
    super.key,
    required this.stock,
    required this.onTap,
    required this.onToggleStatus,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final statusColor = _stockColor(stock);

    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: theme.colorScheme.primaryContainer,
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: Icon(
                      Icons.inventory_2_outlined,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'المنتج #${stock.productId}',
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'رقم الرصيد: ${stock.id}',
                          style: theme.textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  _StockStatusBadge(stock: stock),
                  PopupMenuButton<String>(
                    onSelected: (value) {
                      if (value == 'toggle') {
                        onToggleStatus();
                      } else if (value == 'details') {
                        onTap();
                      }
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: 'details',
                        child: Text('التفاصيل'),
                      ),
                      PopupMenuItem(
                        value: 'toggle',
                        child: Text(
                          stock.isActive ? 'تعطيل' : 'تفعيل',
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: _StockMetric(
                      title: 'الكمية',
                      value: _number(stock.quantity),
                    ),
                  ),
                  Expanded(
                    child: _StockMetric(
                      title: 'المحجوز',
                      value: _number(stock.reservedQuantity),
                    ),
                  ),
                  Expanded(
                    child: _StockMetric(
                      title: 'المتاح',
                      value: _number(stock.availableQuantity),
                      color: statusColor,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: LinearProgressIndicator(
                  minHeight: 7,
                  value: stock.maxStock != null && stock.maxStock! > 0
                      ? (stock.availableQuantity / stock.maxStock!)
                          .clamp(0.0, 1.0)
                      : null,
                  backgroundColor: theme.colorScheme.surfaceContainerHighest,
                  color: statusColor,
                ),
              ),
              const SizedBox(height: 13),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'حد التنبيه: ${_number(stock.minStock)}',
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                  Text(
                    '${stock.stockValue.toStringAsFixed(2)} د.ل',
                    style: theme.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StockMetric extends StatelessWidget {
  final String title;
  final String value;
  final Color? color;

  const _StockMetric({
    required this.title,
    required this.value,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: color,
              ),
        ),
      ],
    );
  }
}

// =========================================================
// Status Badge
// =========================================================

Color _stockColor(ProductStock stock) {
  if (!stock.isActive) return Colors.grey;
  if (stock.isOutOfStock) return const Color(0xFFD94F55);
  if (stock.isLowStock) return const Color(0xFFE5A43B);
  return const Color(0xFF159B68);
}

class _StockStatusBadge extends StatelessWidget {
  final ProductStock stock;

  const _StockStatusBadge({
    required this.stock,
  });

  @override
  Widget build(BuildContext context) {
    final color = _stockColor(stock);

    final label = !stock.isActive
        ? 'غير نشط'
        : stock.isOutOfStock
            ? 'نافد'
            : stock.isLowStock
                ? 'منخفض'
                : 'متوفر';

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

// =========================================================
// Desktop Table
// =========================================================

class ProductStockTable extends StatelessWidget {
  final List<ProductStock> stocks;
  final ValueChanged<ProductStock> onTap;
  final ValueChanged<ProductStock> onToggleStatus;

  const ProductStockTable({
    super.key,
    required this.stocks,
    required this.onTap,
    required this.onToggleStatus,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          columnSpacing: 28,
          horizontalMargin: 18,
          columns: const [
            DataColumn(label: Text('المنتج')),
            DataColumn(label: Text('الكمية')),
            DataColumn(label: Text('المحجوز')),
            DataColumn(label: Text('المتاح')),
            DataColumn(label: Text('الحد الأدنى')),
            DataColumn(label: Text('متوسط التكلفة')),
            DataColumn(label: Text('قيمة المخزون')),
            DataColumn(label: Text('الحالة')),
            DataColumn(label: Text('الإجراءات')),
          ],
          rows: stocks.map((stock) {
            return DataRow(
              onSelectChanged: (_) => onTap(stock),
              cells: [
                DataCell(
                  Text('منتج #${stock.productId}'),
                ),
                DataCell(Text(_number(stock.quantity))),
                DataCell(Text(_number(stock.reservedQuantity))),
                DataCell(
                  Text(
                    _number(stock.availableQuantity),
                    style: TextStyle(
                      color: _stockColor(stock),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                DataCell(Text(_number(stock.minStock))),
                DataCell(
                  Text('${stock.averageCost.toStringAsFixed(2)} د.ل'),
                ),
                DataCell(
                  Text('${stock.stockValue.toStringAsFixed(2)} د.ل'),
                ),
                DataCell(_StockStatusBadge(stock: stock)),
                DataCell(
                  PopupMenuButton<String>(
                    onSelected: (value) {
                      if (value == 'details') {
                        onTap(stock);
                      } else {
                        onToggleStatus(stock);
                      }
                    },
                    itemBuilder: (context) => [
                      const PopupMenuItem(
                        value: 'details',
                        child: Text('التفاصيل'),
                      ),
                      PopupMenuItem(
                        value: 'toggle',
                        child: Text(
                          stock.isActive ? 'تعطيل' : 'تفعيل',
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }
}

// =========================================================
// Details Dialog
// =========================================================

class ProductStockDetailsDialog extends StatelessWidget {
  final ProductStock stock;
  final VoidCallback onToggleStatus;

  const ProductStockDetailsDialog({
    super.key,
    required this.stock,
    required this.onToggleStatus,
  });

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 480),
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(Icons.inventory_2_rounded),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'تفاصيل رصيد المنتج',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const Divider(height: 25),
              _DetailRow('رقم الرصيد', '${stock.id}'),
              _DetailRow('رقم المخزن', '${stock.storeId}'),
              _DetailRow('رقم المنتج', '${stock.productId}'),
              _DetailRow('الكمية الإجمالية', _number(stock.quantity)),
              _DetailRow('الكمية المحجوزة', _number(stock.reservedQuantity)),
              _DetailRow('الكمية المتاحة', _number(stock.availableQuantity)),
              _DetailRow('الحد الأدنى', _number(stock.minStock)),
              _DetailRow(
                'الحد الأقصى',
                stock.maxStock == null ? 'غير محدد' : _number(stock.maxStock!),
              ),
              _DetailRow(
                'متوسط التكلفة',
                '${stock.averageCost.toStringAsFixed(2)} د.ل',
              ),
              _DetailRow(
                'إجمالي التكلفة',
                '${stock.totalCost.toStringAsFixed(2)} د.ل',
              ),
              _DetailRow(
                'آخر حركة',
                _formatDate(stock.lastMovementAt),
              ),
              _DetailRow(
                'تاريخ الإنشاء',
                _formatDate(stock.createdAt),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: onToggleStatus,
                  icon: Icon(
                    stock.isActive
                        ? Icons.pause_circle_outline
                        : Icons.play_circle_outline,
                  ),
                  label: Text(
                    stock.isActive ? 'تعطيل الرصيد' : 'تفعيل الرصيد',
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String title;
  final String value;

  const _DetailRow(this.title, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

// =========================================================
// Empty State
// =========================================================

class ProductStocksEmptyState extends StatelessWidget {
  final bool searching;

  const ProductStocksEmptyState({
    super.key,
    required this.searching,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              searching ? Icons.search_off_rounded : Icons.inventory_2_outlined,
              size: 65,
              color: theme.colorScheme.onSurfaceVariant,
            ),
            const SizedBox(height: 16),
            Text(
              searching ? 'لا توجد نتائج' : 'لا توجد أرصدة في هذا المخزن',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              searching
                  ? 'غيّر كلمة البحث أو الفلتر.'
                  : 'ستظهر أرصدة المنتجات هنا عند تسجيلها.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

class _ErrorState extends StatelessWidget {
  final VoidCallback onRetry;

  const _ErrorState({
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.cloud_off_rounded,
            size: 50,
            color: Colors.red,
          ),
          const SizedBox(height: 12),
          const Text('تعذر تحميل أرصدة المخزون'),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: onRetry,
            icon: const Icon(Icons.refresh),
            label: const Text('إعادة المحاولة'),
          ),
        ],
      ),
    );
  }
}

// =========================================================
// Helpers
// =========================================================

String _number(double value) {
  return value == value.roundToDouble()
      ? value.toInt().toString()
      : value.toStringAsFixed(2);
}

String _formatDate(DateTime? date) {
  if (date == null) return 'لا يوجد';

  return '${date.year}/'
      '${date.month.toString().padLeft(2, '0')}/'
      '${date.day.toString().padLeft(2, '0')}';
}
