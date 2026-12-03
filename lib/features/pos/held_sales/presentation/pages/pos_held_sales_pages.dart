
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../../app/router/app_navigation.dart';
import '../bloc/pos_held_sales_bloc.dart';
import '../../domain/entities/pos_held_sale.dart';
import '../bloc/pos_held_sales_event.dart';
import '../bloc/pos_held_sales_state.dart';

class PosHeldSalesPage extends StatefulWidget {
  final int terminalId;
  final int registerId;
  final int cashierId;

  const PosHeldSalesPage({
    super.key,
    required this.terminalId,
    required this.registerId,
    required this.cashierId,
  });

  @override
  State<PosHeldSalesPage> createState() => _PosHeldSalesPageState();
}

class _PosHeldSalesPageState extends State<PosHeldSalesPage> {
  final TextEditingController _searchController = TextEditingController();
  String _filter = 'held';

  @override
  void initState() {
    super.initState();
    _loadSales();
  }

  void _loadSales() {
    context.read<PosHeldSalesBloc>().add(
          PosHeldSalesEvent.watch(
            terminalId: widget.terminalId,
            registerId: widget.registerId,
            cashierId: widget.cashierId,
          ),
        );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<PosHeldSale> _filteredSales(List<PosHeldSale> sales) {
    final query = _searchController.text.trim().toLowerCase();

    return sales.where((sale) {
      final matchesStatus = sale.status == _filter;
      final matchesSearch = query.isEmpty ||
          sale.heldNumber.toLowerCase().contains(query) ||
          (sale.customerName ?? '').toLowerCase().contains(query) ||
          (sale.title ?? '').toLowerCase().contains(query);

      return matchesStatus && matchesSearch;
    }).toList();
  }

  Future<void> _refresh() async {
    context.read<PosHeldSalesBloc>().add(
          PosHeldSalesEvent.load(
            terminalId: widget.terminalId,
            registerId: widget.registerId,
            cashierId: widget.cashierId,
            status: _filter,
          ),
        );
  }

  void _changeFilter(String value) {
    setState(() => _filter = value);

    context.read<PosHeldSalesBloc>().add(
          const PosHeldSalesEvent.stopWatching(),
        );
    context.read<PosHeldSalesBloc>().add(
          PosHeldSalesEvent.load(
            terminalId: widget.terminalId,
            registerId: widget.registerId,
            cashierId: widget.cashierId,
            status: value,
          ),
        );
  }

  void _openDetails(int id) {
    AppNavigation.posHeldSaleDetails(
      context,
      terminalId: widget.terminalId,
      registerId: widget.registerId,
      cashierId: widget.cashierId,
      heldSaleId: id,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('الفواتير المعلّقة'),
        actions: [
          IconButton(
            tooltip: 'تحديث',
            onPressed: _refresh,
            icon: const Icon(Icons.refresh_rounded),
          ),
        ],
      ),
      body: BlocConsumer<PosHeldSalesBloc, PosHeldSalesState>(
        listenWhen: (previous, current) =>
            previous.errorMessage != current.errorMessage ||
            previous.successMessage != current.successMessage,
        listener: (context, state) {
          if (state.errorMessage != null &&
              state.errorMessage!.isNotEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.errorMessage!)),
            );
          }

          if (state.successMessage != null &&
              state.successMessage!.isNotEmpty) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.successMessage!),
                backgroundColor: colors.primary,
              ),
            );
          }
        },
        builder: (context, state) {
          final sales = _filteredSales(state.sales);

          return Column(
            children: [
              _buildHeader(context, state.sales.length),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
                child: TextField(
                  controller: _searchController,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    hintText: 'ابحث برقم الفاتورة أو العميل...',
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: _searchController.text.isEmpty
                        ? null
                        : IconButton(
                            onPressed: () {
                              _searchController.clear();
                              setState(() {});
                            },
                            icon: const Icon(Icons.close_rounded),
                          ),
                  ),
                ),
              ),
              _buildFilters(context),
              Expanded(
                child: RefreshIndicator(
                  onRefresh: _refresh,
                  child: _buildBody(context, state, sales),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildHeader(BuildContext context, int count) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      margin: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Icon(
            Icons.pause_circle_outline_rounded,
            size: 38,
            color: colors.primary,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'إدارة الفواتير المعلّقة',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: colors.onPrimaryContainer,
                      ),
                ),
                const SizedBox(height: 4),
                Text(
                  '$count فاتورة محمّلة',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: colors.onPrimaryContainer,
                      ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilters(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          _filterChip('معلّقة', 'held', colors),
          const SizedBox(width: 8),
          _filterChip('مستأنفة', 'resumed', colors),
          const SizedBox(width: 8),
          _filterChip('ملغاة', 'cancelled', colors),
        ],
      ),
    );
  }

  Widget _filterChip(String label, String value, ColorScheme colors) {
    final selected = _filter == value;

    return Expanded(
      child: ChoiceChip(
        label: Center(child: Text(label)),
        selected: selected,
        onSelected: (_) => _changeFilter(value),
        showCheckmark: false,
        selectedColor: colors.primaryContainer,
        labelStyle: TextStyle(
          fontSize: 12,
          fontWeight: selected ? FontWeight.bold : FontWeight.normal,
          color: selected ? colors.primary : colors.onSurfaceVariant,
        ),
        side: BorderSide(
          color: selected ? colors.primary : colors.outlineVariant,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    PosHeldSalesState state,
    List<PosHeldSale> sales,
  ) {
    if (state.isLoading && state.sales.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (state.errorMessage != null && state.sales.isEmpty) {
      return _messageState(
        context,
        icon: Icons.error_outline_rounded,
        message: state.errorMessage!,
        actionLabel: 'إعادة المحاولة',
        onAction: _refresh,
      );
    }

    if (sales.isEmpty) {
      return _messageState(
        context,
        icon: Icons.receipt_long_outlined,
        message: 'لا توجد فواتير في هذه القائمة',
      );
    }

    return ListView.separated(
      physics: const AlwaysScrollableScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      itemCount: sales.length,
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        final sale = sales[index];
        return _HeldSaleCard(
          sale: sale,
          onTap: () => _openDetails(sale.id),
        );
      },
    );
  }

  Widget _messageState(
    BuildContext context, {
    required IconData icon,
    required String message,
    String? actionLabel,
    VoidCallback? onAction,
  }) {
    final colors = Theme.of(context).colorScheme;

    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: [
        const SizedBox(height: 100),
        Icon(icon, size: 64, color: colors.onSurfaceVariant),
        const SizedBox(height: 16),
        Center(
          child: Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(color: colors.onSurfaceVariant),
          ),
        ),
        if (actionLabel != null && onAction != null) ...[
          const SizedBox(height: 16),
          Center(
            child: OutlinedButton.icon(
              onPressed: onAction,
              icon: const Icon(Icons.refresh_rounded),
              label: Text(actionLabel),
            ),
          ),
        ],
      ],
    );
  }
}

class _HeldSaleCard extends StatelessWidget {
  final PosHeldSale sale;
  final VoidCallback onTap;

  const _HeldSaleCard({
    required this.sale,
    required this.onTap,
  });

  String _money(double value) {
    return '${value.toStringAsFixed(2)} د.ل';
  }

  String _date(DateTime date) {
    return DateFormat('yyyy/MM/dd - hh:mm a', 'ar').format(date);
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final statusColor = switch (sale.status) {
      'held' => colors.tertiary,
      'resumed' => colors.primary,
      'cancelled' => colors.error,
      _ => colors.onSurfaceVariant,
    };

    final statusLabel = switch (sale.status) {
      'held' => 'معلّقة',
      'resumed' => 'مستأنفة',
      'cancelled' => 'ملغاة',
      _ => sale.status,
    };

    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: colors.primaryContainer,
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: Icon(
                      Icons.receipt_long_rounded,
                      color: colors.primary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          sale.heldNumber,
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          sale.title?.isNotEmpty == true
                              ? sale.title!
                              : sale.customerName ?? 'عميل نقدي',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: statusColor.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      statusLabel,
                      style: TextStyle(
                        color: statusColor,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Divider(color: colors.outlineVariant),
              const SizedBox(height: 8),
              Row(
                children: [
                  Icon(
                    Icons.calendar_today_rounded,
                    size: 15,
                    color: colors.onSurfaceVariant,
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      _date(sale.heldAt),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ),
                  Text(
                    _money(sale.total),
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: colors.primary,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                ],
              ),
              if (sale.customerPhone?.isNotEmpty == true) ...[
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(
                      Icons.phone_outlined,
                      size: 15,
                      color: colors.onSurfaceVariant,
                    ),
                    const SizedBox(width: 6),
                    Text(
                      sale.customerPhone!,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
