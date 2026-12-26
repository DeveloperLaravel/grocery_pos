import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../app/di/injection.dart';
import '../../../../app/router/app_navigation.dart';
import '../../domain/entities/sale.dart';
import '../../domain/entities/sale_item.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/sales_bloc.dart';
import '../bloc/sales_event.dart';
import '../bloc/sales_state.dart';

class SaleDetailsPage extends StatelessWidget {
  final int saleId;
  const SaleDetailsPage({super.key, required this.saleId});

  @override
  Widget build(BuildContext context) => BlocProvider(
        key: ValueKey(saleId),
        create: (_) =>
            getIt<SalesBloc>()..add(SalesEvent.detailsRequested(saleId)),
        child: _InvoiceView(saleId),
      );
}

class _InvoiceView extends StatefulWidget {
  final int saleId;
  const _InvoiceView(this.saleId);

  @override
  State<_InvoiceView> createState() => _InvoiceViewState();
}

class _InvoiceViewState extends State<_InvoiceView> {
  SalesState get _state => context.read<SalesBloc>().state;
  Sale? get _sale => _state.selectedSale;
  List<SaleItem> get _items => _state.selectedItems;
  bool get _loading =>
      _state.isLoadingDetails || (_sale == null && _error == null);
  String? get _error => _state.errorMessage;

  Future<void> _loadSale() async {
    final bloc = context.read<SalesBloc>();
    final done = bloc.stream
        .firstWhere((s) => !s.isLoadingDetails, orElse: () => bloc.state);
    bloc.add(SalesEvent.detailsRequested(widget.saleId));
    await done;
  }

  String _money(num value) => '${value.toStringAsFixed(3)} د.ل';

  String _date(DateTime value) {
    return DateFormat('yyyy/MM/dd - hh:mm a').format(value);
  }

  @override
  Widget build(BuildContext context) {
    context.watch<SalesBloc>();
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('تفاصيل الفاتورة'),
        centerTitle: true,
        actions: [
          if (_sale != null)
            IconButton(
                icon: const Icon(Icons.percent),
                tooltip: 'ضرائب الفاتورة',
                onPressed: () => context.push('/sale-taxes/${widget.saleId}')),
          if (_sale != null)
            IconButton(
              tooltip: 'طباعة الفاتورة',
              onPressed: _openPrintPreview,
              icon: const Icon(Icons.print_outlined),
            ),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _error != null
              ? _buildError(colors)
              : _sale == null
                  ? const Center(child: Text('الفاتورة غير موجودة'))
                  : _buildContent(colors),
    );
  }

  Widget _buildError(ColorScheme colors) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.error_outline,
              size: 48,
              color: colors.error,
            ),
            const SizedBox(height: 12),
            Text(
              _error ?? 'حدث خطأ أثناء تحميل الفاتورة',
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: _loadSale,
              icon: const Icon(Icons.refresh),
              label: const Text('إعادة المحاولة'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildContent(ColorScheme colors) {
    final sale = _sale!;

    return RefreshIndicator(
      onRefresh: _loadSale,
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildInvoiceHeader(colors, sale),
          const SizedBox(height: 16),
          _buildItemsCard(colors),
          const SizedBox(height: 16),
          _buildTotalCard(colors, sale),
          const SizedBox(height: 24),
          FilledButton.icon(
            onPressed: _openPrintPreview,
            icon: const Icon(Icons.print_outlined),
            label: const Text('معاينة وطباعة الفاتورة'),
            style: FilledButton.styleFrom(
              minimumSize: const Size.fromHeight(52),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
          const SizedBox(height: 12),
        ],
      ),
    );
  }

  Widget _buildInvoiceHeader(ColorScheme colors, Sale sale) {
    return Card(
      elevation: 0,
      color: colors.primaryContainer,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            CircleAvatar(
              radius: 28,
              backgroundColor: colors.primary,
              child: Icon(
                Icons.receipt_long,
                color: colors.onPrimary,
                size: 28,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'فاتورة مبيعات',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    color: colors.onPrimaryContainer,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              sale.invoiceNumber,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    color: colors.onPrimaryContainer,
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 12),
            Divider(
              color: colors.onPrimaryContainer.withValues(alpha: 0.2),
            ),
            Row(
              children: [
                Icon(
                  Icons.calendar_month_outlined,
                  size: 18,
                  color: colors.onPrimaryContainer,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    _date(sale.saleDate),
                    style: TextStyle(color: colors.onPrimaryContainer),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildItemsCard(ColorScheme colors) {
    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: colors.outlineVariant),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(Icons.shopping_bag_outlined, color: colors.primary),
                const SizedBox(width: 8),
                Text(
                  'المنتجات',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const Spacer(),
                Text(
                  '${_items.length} منتج',
                  style: TextStyle(color: colors.onSurfaceVariant),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Divider(),
            if (_items.isEmpty)
              const Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'لا توجد منتجات في هذه الفاتورة',
                  textAlign: TextAlign.center,
                ),
              )
            else
              ..._items.map(_buildItem),
          ],
        ),
      ),
    );
  }

  Widget _buildItem(SaleItem item) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: colors.surfaceContainerHighest,
            child: Icon(
              Icons.inventory_2_outlined,
              color: colors.primary,
              size: 19,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.productName,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 5),
                Text(
                  '${item.quantity} × ${_money(item.unitPrice)}',
                  style: TextStyle(
                    color: colors.onSurfaceVariant,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            _money(item.total),
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  Widget _buildTotalCard(ColorScheme colors, Sale sale) {
    return Card(
      elevation: 0,
      color: colors.surfaceContainerHighest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            Row(
              children: [
                const Text('عدد المنتجات'),
                const Spacer(),
                Text('${_items.length}'),
              ],
            ),
            const SizedBox(height: 14),
            Divider(color: colors.outlineVariant),
            const SizedBox(height: 8),
            Row(
              children: [
                Text(
                  'الإجمالي النهائي',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                const Spacer(),
                Text(
                  _money(sale.total),
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: colors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  void _openPrintPreview() {
    if (_sale == null) return;
    AppNavigation.salePrint(context, _sale!.id);
  }
}
