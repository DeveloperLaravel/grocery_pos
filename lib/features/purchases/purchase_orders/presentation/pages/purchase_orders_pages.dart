import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../app/router/app_navigation.dart';
import '../../domain/entities/purchase_order.dart';
import '../../domain/enums/purchase_order.dart';
import '../bloc/purchase_order_bloc.dart';
import '../bloc/purchase_order_event.dart';
import '../bloc/purchase_order_state.dart';

/// =======================================================
/// PURCHASE ORDERS PAGE
/// Main page + details page + dialogs
/// Responsive | RTL | Light/Dark Theme
/// =======================================================

class PurchaseOrdersPage extends StatefulWidget {
  const PurchaseOrdersPage({super.key});

  @override
  State<PurchaseOrdersPage> createState() => _PurchaseOrdersPageState();
}

class _PurchaseOrdersPageState extends State<PurchaseOrdersPage> {
  final TextEditingController _searchController = TextEditingController();

  String _searchQuery = '';
  String _statusFilter = 'all';
  String _paymentFilter = 'all';

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<PurchaseOrderBloc>().add(
              const PurchaseOrderEvent.watchRequested(),
            );
      }
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<PurchaseOrder> _filterOrders(
    List<PurchaseOrder> orders,
  ) {
    return orders.where((order) {
      final query = _searchQuery.trim().toLowerCase();

      final matchesSearch = query.isEmpty ||
          order.invoiceNumber.toLowerCase().contains(query) ||
          (order.supplierInvoiceNumber ?? '').toLowerCase().contains(query) ||
          order.supplierId.toString().contains(query);

      final matchesStatus =
          _statusFilter == 'all' || order.status.name == _statusFilter;

      final matchesPayment =
          _paymentFilter == 'all' || order.paymentStatus.name == _paymentFilter;

      return matchesSearch && matchesStatus && matchesPayment;
    }).toList();
  }

  void _showCreateOrder() {
    final bloc = context.read<PurchaseOrderBloc>();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => BlocProvider.value(
        value: bloc,
        child: const PurchaseOrderFormDialog(),
      ),
    );
  }

  void _showEditOrder(PurchaseOrder order) {
    final bloc = context.read<PurchaseOrderBloc>();

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => BlocProvider.value(
        value: bloc,
        child: PurchaseOrderFormDialog(
          order: order,
        ),
      ),
    );
  }

  void _openDetails(PurchaseOrder order) {
    AppNavigation.purchaseOrderDetails(
      context,
      orderId: order.id,
      order: order,
    );
  }

  Future<void> _confirmDelete(PurchaseOrder order) async {
    if (!order.canEdit) {
      _showMessage(
        'لا يمكن حذف أمر شراء غير مسودة.',
        isError: true,
      );
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('حذف أمر الشراء'),
        content: Text(
          'هل أنت متأكد من حذف أمر الشراء ${order.invoiceNumber}؟',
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
      context.read<PurchaseOrderBloc>().add(
            PurchaseOrderEvent.deleteRequested(id: order.id),
          );
    }
  }

  void _showMessage(
    String message, {
    bool isError = false,
  }) {
    if (!mounted) return;

    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError
            ? Theme.of(context).colorScheme.error
            : Theme.of(context).colorScheme.primary,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      body: SafeArea(
        child: BlocConsumer<PurchaseOrderBloc, PurchaseOrderState>(
          listenWhen: (previous, current) =>
              previous.successMessage != current.successMessage ||
              previous.errorMessage != current.errorMessage,
          listener: (context, state) {
            if (state.successMessage != null) {
              _showMessage(state.successMessage!);
            }

            if (state.errorMessage != null) {
              _showMessage(
                state.errorMessage!,
                isError: true,
              );
            }
          },
          builder: (context, state) {
            final orders = _filterOrders(state.orders);

            return LayoutBuilder(
              builder: (context, constraints) {
                final isMobile = constraints.maxWidth < 650;
                final isTablet = constraints.maxWidth < 1050;

                return CustomScrollView(
                  slivers: [
                    SliverPadding(
                      padding: EdgeInsets.all(
                        isMobile ? 14 : 24,
                      ),
                      sliver: SliverList(
                        delegate: SliverChildListDelegate([
                          _buildHeader(
                            context,
                            isMobile,
                          ),
                          const SizedBox(height: 22),
                          _buildStatistics(
                            context,
                            state.orders,
                            isMobile,
                            isTablet,
                          ),
                          const SizedBox(height: 24),
                          _buildSearchAndFilters(
                            context,
                            isMobile,
                          ),
                          const SizedBox(height: 20),
                          _buildSectionHeader(
                            context,
                            orders.length,
                          ),
                          const SizedBox(height: 14),
                          if (state.status == PurchaseOrderStatusView.loading &&
                              state.orders.isEmpty)
                            const Padding(
                              padding: EdgeInsets.all(60),
                              child: Center(
                                child: CircularProgressIndicator(),
                              ),
                            )
                          else if (state.status ==
                                  PurchaseOrderStatusView.failure &&
                              state.orders.isEmpty)
                            _buildErrorState(context)
                          else if (orders.isEmpty)
                            _buildEmptyState(context)
                          else if (isMobile)
                            _buildMobileOrders(context, orders)
                          else
                            _buildDesktopOrders(
                              context,
                              orders,
                              isTablet,
                            ),
                          const SizedBox(height: 30),
                        ]),
                      ),
                    ),
                  ],
                );
              },
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        heroTag: 'purchase-orders-add',
        onPressed: _showCreateOrder,
        icon: const Icon(Icons.add_rounded),
        label: const Text('أمر شراء جديد'),
      ),
    );
  }

  // =====================================================
  // HEADER
  // =====================================================

  Widget _buildHeader(
    BuildContext context,
    bool isMobile,
  ) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Row(
      children: [
        Container(
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            color: colors.primaryContainer,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(
            Icons.shopping_bag_outlined,
            color: colors.primary,
            size: 27,
          ),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'أوامر الشراء',
                style: theme.textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                'إدارة طلبات الشراء والموردين والأصناف',
                maxLines: 2,
                style: theme.textTheme.bodySmall?.copyWith(
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        IconButton(
          tooltip: 'تحديث',
          onPressed: () {
            context.read<PurchaseOrderBloc>().add(
                  const PurchaseOrderEvent.loadRequested(),
                );
          },
          icon: const Icon(Icons.refresh_rounded),
        ),
        if (!isMobile) ...[
          const SizedBox(width: 8),
          FilledButton.icon(
            onPressed: _showCreateOrder,
            icon: const Icon(Icons.add_rounded),
            label: const Text('إنشاء أمر شراء'),
          ),
        ],
      ],
    );
  }

  // =====================================================
  // STATISTICS
  // =====================================================

  Widget _buildStatistics(
    BuildContext context,
    List<PurchaseOrder> orders,
    bool isMobile,
    bool isTablet,
  ) {
    final total = orders.length;

    final drafts =
        orders.where((e) => e.status == PurchaseOrderStatus.draft).length;

    final confirmed =
        orders.where((e) => e.status == PurchaseOrderStatus.confirmed).length;

    final received = orders
        .where((e) =>
            e.status == PurchaseOrderStatus.received ||
            e.status == PurchaseOrderStatus.partiallyReceived)
        .length;

    final totalValue = orders.fold<double>(
      0,
      (sum, order) => sum + order.total,
    );

    final remaining = orders.fold<double>(
      0,
      (sum, order) => sum + order.remainingAmount,
    );

    final cards = [
      _StatisticData(
        title: 'إجمالي الأوامر',
        value: '$total',
        icon: Icons.shopping_bag_outlined,
        color: Theme.of(context).colorScheme.primary,
      ),
      _StatisticData(
        title: 'المسودات',
        value: '$drafts',
        icon: Icons.edit_note_rounded,
        color: Colors.orange,
      ),
      _StatisticData(
        title: 'المؤكدة',
        value: '$confirmed',
        icon: Icons.verified_outlined,
        color: Colors.blue,
      ),
      _StatisticData(
        title: 'المستلمة',
        value: '$received',
        icon: Icons.inventory_rounded,
        color: Colors.green,
      ),
      _StatisticData(
        title: 'إجمالي المشتريات',
        value: _money(totalValue),
        icon: Icons.payments_outlined,
        color: Colors.teal,
      ),
      _StatisticData(
        title: 'المبالغ المتبقية',
        value: _money(remaining),
        icon: Icons.account_balance_wallet_outlined,
        color: Colors.deepOrange,
      ),
    ];

    final columns = isMobile ? 2 : (isTablet ? 3 : 6);

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: cards.length,
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: columns,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: isMobile ? 1.65 : 1.55,
      ),
      itemBuilder: (context, index) {
        return _StatisticCard(data: cards[index]);
      },
    );
  }

  // =====================================================
  // SEARCH AND FILTERS
  // =====================================================

  Widget _buildSearchAndFilters(
    BuildContext context,
    bool isMobile,
  ) {
    final search = TextField(
      controller: _searchController,
      onChanged: (value) {
        setState(() => _searchQuery = value);
      },
      decoration: InputDecoration(
        hintText: 'ابحث برقم الفاتورة أو رقم المورد...',
        prefixIcon: const Icon(Icons.search_rounded),
        suffixIcon: _searchQuery.isNotEmpty
            ? IconButton(
                onPressed: () {
                  _searchController.clear();
                  setState(() => _searchQuery = '');
                },
                icon: const Icon(Icons.close_rounded),
              )
            : null,
      ),
    );

    final status = DropdownButtonFormField<String>(
      initialValue: _statusFilter,
      isExpanded: true,
      decoration: const InputDecoration(
        labelText: 'حالة أمر الشراء',
        prefixIcon: Icon(Icons.filter_list_rounded),
      ),
      items: const [
        DropdownMenuItem(
          value: 'all',
          child: Text('جميع الحالات'),
        ),
        DropdownMenuItem(
          value: 'draft',
          child: Text('مسودة'),
        ),
        DropdownMenuItem(
          value: 'confirmed',
          child: Text('مؤكد'),
        ),
        DropdownMenuItem(
          value: 'partiallyReceived',
          child: Text('مستلم جزئياً'),
        ),
        DropdownMenuItem(
          value: 'received',
          child: Text('مستلم بالكامل'),
        ),
        DropdownMenuItem(
          value: 'cancelled',
          child: Text('ملغي'),
        ),
      ],
      onChanged: (value) {
        setState(() => _statusFilter = value ?? 'all');
      },
    );

    final payment = DropdownButtonFormField<String>(
      initialValue: _paymentFilter,
      isExpanded: true,
      decoration: const InputDecoration(
        labelText: 'حالة الدفع',
        prefixIcon: Icon(Icons.payments_outlined),
      ),
      items: const [
        DropdownMenuItem(
          value: 'all',
          child: Text('جميع حالات الدفع'),
        ),
        DropdownMenuItem(
          value: 'unpaid',
          child: Text('غير مدفوع'),
        ),
        DropdownMenuItem(
          value: 'partiallyPaid',
          child: Text('مدفوع جزئياً'),
        ),
        DropdownMenuItem(
          value: 'paid',
          child: Text('مدفوع بالكامل'),
        ),
      ],
      onChanged: (value) {
        setState(() => _paymentFilter = value ?? 'all');
      },
    );

    if (isMobile) {
      return Column(
        children: [
          search,
          const SizedBox(height: 12),
          status,
          const SizedBox(height: 12),
          payment,
        ],
      );
    }

    return Row(
      children: [
        Expanded(flex: 2, child: search),
        const SizedBox(width: 12),
        Expanded(child: status),
        const SizedBox(width: 12),
        Expanded(child: payment),
      ],
    );
  }

  // =====================================================
  // SECTION HEADER
  // =====================================================

  Widget _buildSectionHeader(
    BuildContext context,
    int count,
  ) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Row(
      children: [
        Expanded(
          child: Text(
            'قائمة أوامر الشراء',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 6,
          ),
          decoration: BoxDecoration(
            color: colors.primaryContainer,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            '$count أمر',
            style: TextStyle(
              color: colors.primary,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ),
      ],
    );
  }

  // =====================================================
  // MOBILE ORDERS
  // =====================================================

  Widget _buildMobileOrders(
    BuildContext context,
    List<PurchaseOrder> orders,
  ) {
    return Column(
      children: orders.map((order) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: _PurchaseOrderCard(
            order: order,
            onTap: () => _openDetails(order),
            onEdit: order.canEdit ? () => _showEditOrder(order) : null,
            onDelete: order.canEdit ? () => _confirmDelete(order) : null,
          ),
        );
      }).toList(),
    );
  }

  // =====================================================
  // DESKTOP ORDERS
  // =====================================================

  Widget _buildDesktopOrders(
    BuildContext context,
    List<PurchaseOrder> orders,
    bool isTablet,
  ) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          headingRowColor: WidgetStatePropertyAll(
            colors.surfaceContainerHighest,
          ),
          columnSpacing: isTablet ? 24 : 38,
          horizontalMargin: 20,
          columns: const [
            DataColumn(label: Text('رقم الفاتورة')),
            DataColumn(label: Text('المورد')),
            DataColumn(label: Text('تاريخ الشراء')),
            DataColumn(label: Text('عدد الأصناف')),
            DataColumn(label: Text('الإجمالي')),
            DataColumn(label: Text('المدفوع')),
            DataColumn(label: Text('المتبقي')),
            DataColumn(label: Text('الحالة')),
            DataColumn(label: Text('الدفع')),
            DataColumn(label: Text('الإجراءات')),
          ],
          rows: orders.map((order) {
            return DataRow(
              cells: [
                DataCell(
                  Text(
                    order.invoiceNumber,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  onTap: () => _openDetails(order),
                ),
                DataCell(Text('مورد #${order.supplierId}')),
                DataCell(Text(_date(order.purchaseDate))),
                DataCell(Text('${order.itemsCount}')),
                DataCell(Text(_money(order.total))),
                DataCell(Text(_money(order.paidAmount))),
                DataCell(
                  Text(
                    _money(order.remainingAmount),
                    style: TextStyle(
                      color: order.remainingAmount > 0
                          ? colors.error
                          : colors.primary,
                    ),
                  ),
                ),
                DataCell(_OrderStatusBadge(status: order.status)),
                DataCell(
                  _PaymentStatusBadge(
                    status: order.paymentStatus,
                  ),
                ),
                DataCell(
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        tooltip: 'سندات الاستلام',
                        onPressed: () => AppNavigation.purchaseReceipts(context, order.id),
                        icon: const Icon(Icons.move_to_inbox_outlined),
                      ),
                      IconButton(
                        tooltip: 'الدفعات',
                        onPressed: () => AppNavigation.purchasePayments(context, order.id),
                        icon: const Icon(Icons.payments_outlined),
                      ),
                      IconButton(
                        tooltip: 'التفاصيل',
                        onPressed: () => _openDetails(order),
                        icon: const Icon(Icons.visibility_outlined),
                      ),
                      if (order.canEdit)
                        IconButton(
                          tooltip: 'تعديل',
                          onPressed: () => _showEditOrder(order),
                          icon: const Icon(Icons.edit_outlined),
                        ),
                      if (order.canEdit)
                        IconButton(
                          tooltip: 'حذف',
                          onPressed: () => _confirmDelete(order),
                          icon: Icon(
                            Icons.delete_outline,
                            color: colors.error,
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

  // =====================================================
  // EMPTY STATE
  // =====================================================

  Widget _buildEmptyState(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final hasFilter = _searchQuery.isNotEmpty ||
        _statusFilter != 'all' ||
        _paymentFilter != 'all';

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 55),
        child: Column(
          children: [
            Icon(
              hasFilter
                  ? Icons.search_off_rounded
                  : Icons.shopping_bag_outlined,
              size: 65,
              color: colors.onSurfaceVariant.withValues(alpha: 0.5),
            ),
            const SizedBox(height: 18),
            Text(
              hasFilter
                  ? 'لا توجد نتائج مطابقة'
                  : 'لا توجد أوامر شراء حتى الآن',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              hasFilter
                  ? 'غيّر خيارات البحث أو التصفية'
                  : 'ابدأ بإنشاء أول أمر شراء',
              style: TextStyle(color: colors.onSurfaceVariant),
            ),
            if (!hasFilter) ...[
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: _showCreateOrder,
                icon: const Icon(Icons.add),
                label: const Text('إنشاء أمر شراء'),
              ),
            ],
            if (hasFilter) ...[
              const SizedBox(height: 20),
              TextButton(
                onPressed: () {
                  _searchController.clear();
                  setState(() {
                    _searchQuery = '';
                    _statusFilter = 'all';
                    _paymentFilter = 'all';
                  });
                },
                child: const Text('إزالة الفلاتر'),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildErrorState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(40),
        child: Column(
          children: [
            const Icon(
              Icons.error_outline_rounded,
              size: 55,
              color: Colors.red,
            ),
            const SizedBox(height: 12),
            const Text('تعذر تحميل أوامر الشراء'),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: () {
                context.read<PurchaseOrderBloc>().add(
                      const PurchaseOrderEvent.loadRequested(),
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
}

// =======================================================
// STATISTIC DATA
// =======================================================

class _StatisticData {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _StatisticData({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });
}

class _StatisticCard extends StatelessWidget {
  final _StatisticData data;

  const _StatisticCard({
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(data.icon, color: data.color, size: 20),
              const Spacer(),
              Flexible(
                child: Text(
                  data.title,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11,
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              data.value,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

// =======================================================
// ORDER CARD
// =======================================================

class _PurchaseOrderCard extends StatelessWidget {
  final PurchaseOrder order;
  final VoidCallback onTap;
  final VoidCallback? onEdit;
  final VoidCallback? onDelete;

  const _PurchaseOrderCard({
    required this.order,
    required this.onTap,
    this.onEdit,
    this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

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
                    width: 42,
                    height: 42,
                    decoration: BoxDecoration(
                      color: colors.primaryContainer,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.receipt_long_outlined,
                      color: colors.primary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          order.invoiceNumber,
                          style: theme.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'المورد #${order.supplierId}',
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: colors.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.chevron_left_rounded),
                ],
              ),
              const SizedBox(height: 15),
              Divider(color: colors.outlineVariant),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _CardInfo(
                    label: 'التاريخ',
                    value: _date(order.purchaseDate),
                  ),
                  _CardInfo(
                    label: 'الأصناف',
                    value: '${order.itemsCount}',
                  ),
                  _CardInfo(
                    label: 'الإجمالي',
                    value: _money(order.total),
                    highlighted: true,
                  ),
                ],
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: _OrderStatusBadge(status: order.status),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: _PaymentStatusBadge(
                      status: order.paymentStatus,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'المتبقي: ${_money(order.remainingAmount)}',
                      style: TextStyle(
                        color: order.remainingAmount > 0
                            ? colors.error
                            : colors.primary,
                        fontWeight: FontWeight.bold,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  if (onEdit != null)
                    IconButton(
                      tooltip: 'تعديل',
                      onPressed: onEdit,
                      icon: const Icon(Icons.edit_outlined),
                    ),
                  if (onDelete != null)
                    IconButton(
                      tooltip: 'حذف',
                      onPressed: onDelete,
                      icon: Icon(
                        Icons.delete_outline,
                        color: colors.error,
                      ),
                    ),
                ],
              ),
              Wrap(
                spacing: 8,
                children: [
                  TextButton.icon(
                    onPressed: () => AppNavigation.purchaseReceipts(context, order.id),
                    icon: const Icon(Icons.move_to_inbox_outlined),
                    label: const Text('الاستلام'),
                  ),
                  TextButton.icon(
                    onPressed: () => AppNavigation.purchasePayments(context, order.id),
                    icon: const Icon(Icons.payments_outlined),
                    label: const Text('الدفعات'),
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

class _CardInfo extends StatelessWidget {
  final String label;
  final String value;
  final bool highlighted;

  const _CardInfo({
    required this.label,
    required this.value,
    this.highlighted = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: colors.onSurfaceVariant,
            fontSize: 11,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: highlighted ? colors.primary : colors.onSurface,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}

// =======================================================
// ORDER STATUS BADGE
// =======================================================

class _OrderStatusBadge extends StatelessWidget {
  final PurchaseOrderStatus status;

  const _OrderStatusBadge({
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final data = switch (status) {
      PurchaseOrderStatus.draft => ('مسودة', Colors.orange),
      PurchaseOrderStatus.confirmed => ('مؤكد', Colors.blue),
      PurchaseOrderStatus.partiallyReceived => (
          'مستلم جزئياً',
          Colors.deepPurple
        ),
      PurchaseOrderStatus.received => ('مستلم بالكامل', Colors.green),
      PurchaseOrderStatus.cancelled => ('ملغي', colors.error),
    };

    return _StatusContainer(
      label: data.$1,
      color: data.$2,
    );
  }
}

// =======================================================
// PAYMENT STATUS BADGE
// =======================================================

class _PaymentStatusBadge extends StatelessWidget {
  final PurchasePaymentStatus status;

  const _PaymentStatusBadge({
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    final data = switch (status) {
      PurchasePaymentStatus.unpaid => ('غير مدفوع', colors.error),
      PurchasePaymentStatus.partiallyPaid => ('مدفوع جزئياً', Colors.orange),
      PurchasePaymentStatus.paid => ('مدفوع', colors.primary),
    };

    return _StatusContainer(
      label: data.$1,
      color: data.$2,
    );
  }
}

class _StatusContainer extends StatelessWidget {
  final String label;
  final Color color;

  const _StatusContainer({
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.11),
        borderRadius: BorderRadius.circular(9),
      ),
      child: Center(
        child: Text(
          label,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: color,
            fontSize: 11,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

// =======================================================
// CREATE / EDIT ORDER DIALOG
// =======================================================

class PurchaseOrderFormDialog extends StatefulWidget {
  final PurchaseOrder? order;

  const PurchaseOrderFormDialog({
    super.key,
    this.order,
  });

  @override
  State<PurchaseOrderFormDialog> createState() =>
      _PurchaseOrderFormDialogState();
}

class _PurchaseOrderFormDialogState extends State<PurchaseOrderFormDialog> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _supplierId;
  late final TextEditingController _invoiceNumber;
  late final TextEditingController _supplierInvoice;
  late final TextEditingController _discount;
  late final TextEditingController _tax;
  late final TextEditingController _shipping;
  late final TextEditingController _additional;
  late final TextEditingController _paid;
  late final TextEditingController _notes;
  late final TextEditingController _internalNotes;

  late DateTime _purchaseDate;
  DateTime? _expectedDate;

  final List<PurchaseItem> _items = [];

  bool _saving = false;

  bool get _isEditing => widget.order != null;

  @override
  void initState() {
    super.initState();

    final order = widget.order;

    _supplierId = TextEditingController(
      text: order?.supplierId.toString() ?? '',
    );

    _invoiceNumber = TextEditingController(
      text: order?.invoiceNumber ?? '',
    );

    _supplierInvoice = TextEditingController(
      text: order?.supplierInvoiceNumber ?? '',
    );

    _discount = TextEditingController(
      text: order?.discount.toString() ?? '0',
    );

    _tax = TextEditingController(
      text: order?.tax.toString() ?? '0',
    );

    _shipping = TextEditingController(
      text: order?.shippingCost.toString() ?? '0',
    );

    _additional = TextEditingController(
      text: order?.additionalCost.toString() ?? '0',
    );

    _paid = TextEditingController(
      text: order?.paidAmount.toString() ?? '0',
    );

    _notes = TextEditingController(
      text: order?.notes ?? '',
    );

    _internalNotes = TextEditingController(
      text: order?.internalNotes ?? '',
    );

    _purchaseDate = order?.purchaseDate ?? DateTime.now();
    _expectedDate = order?.expectedDeliveryDate;

    _items.addAll(order?.items ?? []);
  }

  @override
  void dispose() {
    _supplierId.dispose();
    _invoiceNumber.dispose();
    _supplierInvoice.dispose();
    _discount.dispose();
    _tax.dispose();
    _shipping.dispose();
    _additional.dispose();
    _paid.dispose();
    _notes.dispose();
    _internalNotes.dispose();
    super.dispose();
  }

  double _number(TextEditingController controller) {
    return double.tryParse(controller.text.trim()) ?? 0;
  }

  double get _subtotal {
    return _items.fold<double>(
      0,
      (sum, item) => sum + item.total,
    );
  }

  double get _total {
    return _subtotal -
        _number(_discount) +
        _number(_tax) +
        _number(_shipping) +
        _number(_additional);
  }

  Future<void> _selectDate({
    required bool expected,
  }) async {
    final initial =
        expected ? (_expectedDate ?? DateTime.now()) : _purchaseDate;

    final result = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2020),
      lastDate: DateTime(2100),
    );

    if (result == null || !mounted) return;

    setState(() {
      if (expected) {
        _expectedDate = result;
      } else {
        _purchaseDate = result;
      }
    });
  }

  Future<void> _addItem() async {
    final item = await showDialog<PurchaseItem>(
      context: context,
      builder: (_) => const PurchaseItemFormDialog(),
    );

    if (item != null && mounted) {
      setState(() => _items.add(item));
    }
  }

  Future<void> _editItem(int index) async {
    final item = await showDialog<PurchaseItem>(
      context: context,
      builder: (_) => PurchaseItemFormDialog(
        item: _items[index],
      ),
    );

    if (item != null && mounted) {
      setState(() => _items[index] = item);
    }
  }

  void _removeItem(int index) {
    setState(() => _items.removeAt(index));
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final supplierId = int.tryParse(_supplierId.text.trim());

    if (supplierId == null || supplierId <= 0) {
      _showFormMessage('يرجى إدخال رقم مورد صحيح.');
      return;
    }

    if (_items.isEmpty) {
      _showFormMessage('أضف صنفاً واحداً على الأقل.');
      return;
    }

    if (_total < 0) {
      _showFormMessage('إجمالي أمر الشراء لا يمكن أن يكون سالباً.');
      return;
    }

    if (_number(_paid) < 0 || _number(_paid) > _total) {
      _showFormMessage('تحقق من قيمة المبلغ المدفوع.');
      return;
    }

    setState(() => _saving = true);

    final now = DateTime.now();
    final order = widget.order;

    final paid = _number(_paid);
    final remaining = _total - paid;

    final paymentStatus = remaining <= 0
        ? PurchasePaymentStatus.paid
        : paid > 0
            ? PurchasePaymentStatus.partiallyPaid
            : PurchasePaymentStatus.unpaid;

    final updatedItems = _items.map((item) {
      return item.copyWith(
        purchaseOrderId: order?.id ?? 0,
      );
    }).toList();

    final newOrder = PurchaseOrder(
      id: order?.id ?? 0,
      supplierId: supplierId,
      invoiceNumber: _invoiceNumber.text.trim(),
      supplierInvoiceNumber: _supplierInvoice.text.trim().isEmpty
          ? null
          : _supplierInvoice.text.trim(),
      purchaseDate: _purchaseDate,
      expectedDeliveryDate: _expectedDate,
      completedAt: order?.completedAt,
      subtotal: _subtotal,
      discount: _number(_discount),
      tax: _number(_tax),
      shippingCost: _number(_shipping),
      additionalCost: _number(_additional),
      total: _total,
      paidAmount: paid,
      remainingAmount: remaining,
      status: order?.status ?? PurchaseOrderStatus.draft,
      paymentStatus: paymentStatus,
      notes: _notes.text.trim().isEmpty ? null : _notes.text.trim(),
      internalNotes: _internalNotes.text.trim().isEmpty
          ? null
          : _internalNotes.text.trim(),
      createdAt: order?.createdAt ?? now,
      updatedAt: now,
      items: updatedItems,
    );

    final bloc = context.read<PurchaseOrderBloc>();

    bloc.add(
      _isEditing
          ? PurchaseOrderEvent.updateRequested(order: newOrder)
          : PurchaseOrderEvent.insertRequested(order: newOrder),
    );

    if (mounted) {
      Navigator.pop(context);
    }
  }

  void _showFormMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Dialog(
      insetPadding: const EdgeInsets.all(16),
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: 850,
          maxHeight: 850,
        ),
        child: Column(
          children: [
            _DialogHeader(
              title: _isEditing ? 'تعديل أمر الشراء' : 'إنشاء أمر شراء جديد',
              subtitle: _isEditing
                  ? 'تعديل بيانات المسودة'
                  : 'أدخل بيانات المورد والأصناف',
              onClose: () => Navigator.pop(context),
            ),
            Expanded(
              child: Form(
                key: _formKey,
                child: ListView(
                  padding: const EdgeInsets.all(20),
                  children: [
                    _FormSectionTitle(
                      title: 'المعلومات الأساسية',
                      icon: Icons.info_outline,
                    ),
                    const SizedBox(height: 14),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final compact = constraints.maxWidth < 500;

                        return Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          children: [
                            _FormFieldBox(
                              width: compact
                                  ? constraints.maxWidth
                                  : (constraints.maxWidth - 12) / 2,
                              child: _numberField(
                                controller: _supplierId,
                                label: 'رقم المورد *',
                                icon: Icons.business_outlined,
                                integer: true,
                              ),
                            ),
                            _FormFieldBox(
                              width: compact
                                  ? constraints.maxWidth
                                  : (constraints.maxWidth - 12) / 2,
                              child: _numberField(
                                controller: _invoiceNumber,
                                label: 'رقم فاتورة الشراء *',
                                icon: Icons.receipt_long_outlined,
                                text: true,
                              ),
                            ),
                            _FormFieldBox(
                              width: compact
                                  ? constraints.maxWidth
                                  : (constraints.maxWidth - 12) / 2,
                              child: _numberField(
                                controller: _supplierInvoice,
                                label: 'رقم فاتورة المورد',
                                icon: Icons.receipt_outlined,
                                text: true,
                                required: false,
                              ),
                            ),
                            _FormFieldBox(
                              width: compact
                                  ? constraints.maxWidth
                                  : (constraints.maxWidth - 12) / 2,
                              child: _dateField(
                                label: 'تاريخ الشراء',
                                date: _purchaseDate,
                                onTap: () => _selectDate(
                                  expected: false,
                                ),
                              ),
                            ),
                            _FormFieldBox(
                              width: compact
                                  ? constraints.maxWidth
                                  : (constraints.maxWidth - 12) / 2,
                              child: _dateField(
                                label: 'موعد التسليم المتوقع',
                                date: _expectedDate,
                                onTap: () => _selectDate(
                                  expected: true,
                                ),
                                optional: true,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 26),
                    Row(
                      children: [
                        const Expanded(
                          child: _FormSectionTitle(
                            title: 'أصناف أمر الشراء',
                            icon: Icons.inventory_2_outlined,
                          ),
                        ),
                        FilledButton.tonalIcon(
                          onPressed: _addItem,
                          icon: const Icon(Icons.add, size: 18),
                          label: const Text('إضافة صنف'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    if (_items.isEmpty)
                      _EmptyItems(onAdd: _addItem)
                    else
                      ...List.generate(
                        _items.length,
                        (index) => _DetailsItemCard(
                          item: _items[index],
                          canEdit: true,
                          onEdit: () => _editItem(index),
                          onDelete: () => _removeItem(index),
                        ),
                      ),
                    const SizedBox(height: 24),
                    const _FormSectionTitle(
                      title: 'التكاليف والحسابات',
                      icon: Icons.calculate_outlined,
                    ),
                    const SizedBox(height: 14),
                    LayoutBuilder(
                      builder: (context, constraints) {
                        final compact = constraints.maxWidth < 500;

                        return Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          children: [
                            _FormFieldBox(
                              width: compact
                                  ? constraints.maxWidth
                                  : (constraints.maxWidth - 12) / 2,
                              child: _numberField(
                                controller: _discount,
                                label: 'الخصم',
                                icon: Icons.discount_outlined,
                              ),
                            ),
                            _FormFieldBox(
                              width: compact
                                  ? constraints.maxWidth
                                  : (constraints.maxWidth - 12) / 2,
                              child: _numberField(
                                controller: _tax,
                                label: 'الضريبة',
                                icon: Icons.percent_rounded,
                              ),
                            ),
                            _FormFieldBox(
                              width: compact
                                  ? constraints.maxWidth
                                  : (constraints.maxWidth - 12) / 2,
                              child: _numberField(
                                controller: _shipping,
                                label: 'تكلفة الشحن',
                                icon: Icons.local_shipping_outlined,
                              ),
                            ),
                            _FormFieldBox(
                              width: compact
                                  ? constraints.maxWidth
                                  : (constraints.maxWidth - 12) / 2,
                              child: _numberField(
                                controller: _additional,
                                label: 'تكاليف إضافية',
                                icon: Icons.add_card_outlined,
                              ),
                            ),
                            _FormFieldBox(
                              width: compact
                                  ? constraints.maxWidth
                                  : (constraints.maxWidth - 12) / 2,
                              child: _numberField(
                                controller: _paid,
                                label: 'المبلغ المدفوع',
                                icon: Icons.payments_outlined,
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                    const SizedBox(height: 18),
                    _OrderTotalsPanel(
                      subtotal: _subtotal,
                      discount: _number(_discount),
                      tax: _number(_tax),
                      shipping: _number(_shipping),
                      additional: _number(_additional),
                      total: _total,
                      remaining: _total - _number(_paid),
                    ),
                    const SizedBox(height: 24),
                    const _FormSectionTitle(
                      title: 'ملاحظات',
                      icon: Icons.notes_rounded,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _notes,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        labelText: 'ملاحظات أمر الشراء',
                        alignLabelWithHint: true,
                      ),
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: _internalNotes,
                      maxLines: 3,
                      decoration: const InputDecoration(
                        labelText: 'ملاحظات داخلية',
                        alignLabelWithHint: true,
                      ),
                    ),
                    if (_isEditing) ...[
                      const SizedBox(height: 14),
                      Text(
                        'الحالة الحالية: ${_orderStatusText(widget.order!.status)}',
                        style: TextStyle(
                          color: colors.onSurfaceVariant,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(color: colors.outlineVariant),
                ),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _saving ? null : () => Navigator.pop(context),
                      child: const Text('إلغاء'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    flex: 2,
                    child: FilledButton.icon(
                      onPressed: _saving ? null : _save,
                      icon: _saving
                          ? const SizedBox(
                              width: 17,
                              height: 17,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                              ),
                            )
                          : const Icon(Icons.save_outlined),
                      label: Text(
                        _isEditing ? 'حفظ التعديلات' : 'إنشاء الأمر',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _numberField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool integer = false,
    bool text = false,
    bool required = true,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: text
          ? TextInputType.text
          : const TextInputType.numberWithOptions(
              decimal: true,
            ),
      inputFormatters: text
          ? []
          : [
              FilteringTextInputFormatter.allow(
                RegExp(integer ? r'[0-9]' : r'[0-9.]'),
              ),
            ],
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
      ),
      validator: (value) {
        if (!required && (value == null || value.trim().isEmpty)) {
          return null;
        }

        if (value == null || value.trim().isEmpty) {
          return 'هذا الحقل مطلوب';
        }

        if (!text) {
          final number = double.tryParse(value);

          if (number == null || number < 0) {
            return 'أدخل قيمة صحيحة';
          }

          if (integer && number <= 0) {
            return 'أدخل رقماً صحيحاً';
          }
        }

        return null;
      },
    );
  }

  Widget _dateField({
    required String label,
    required DateTime? date,
    required VoidCallback onTap,
    bool optional = false,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: const Icon(Icons.calendar_month_outlined),
          suffixIcon: optional && date != null
              ? IconButton(
                  onPressed: () {
                    setState(() => _expectedDate = null);
                  },
                  icon: const Icon(Icons.close),
                )
              : null,
        ),
        child: Text(
          date == null ? 'غير محدد' : _date(date),
        ),
      ),
    );
  }
}

// =======================================================
// PURCHASE ITEM FORM
// =======================================================

class PurchaseItemFormDialog extends StatefulWidget {
  final PurchaseItem? item;

  const PurchaseItemFormDialog({
    super.key,
    this.item,
  });

  @override
  State<PurchaseItemFormDialog> createState() => _PurchaseItemFormDialogState();
}

class _PurchaseItemFormDialogState extends State<PurchaseItemFormDialog> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _productId;
  late final TextEditingController _productName;
  late final TextEditingController _unitName;
  late final TextEditingController _quantity;
  late final TextEditingController _conversion;
  late final TextEditingController _unitPrice;
  late final TextEditingController _notes;

  int? _unitId;

  bool get _editing => widget.item != null;

  @override
  void initState() {
    super.initState();

    final item = widget.item;

    _productId = TextEditingController(
      text: item?.productId.toString() ?? '',
    );
    _productName = TextEditingController(
      text: item?.productName ?? '',
    );
    _unitName = TextEditingController(
      text: item?.unitName ?? '',
    );
    _quantity = TextEditingController(
      text: item?.quantity.toString() ?? '1',
    );
    _conversion = TextEditingController(
      text: item?.conversionFactor.toString() ?? '1',
    );
    _unitPrice = TextEditingController(
      text: item?.unitPrice.toString() ?? '0',
    );
    _notes = TextEditingController(
      text: item?.notes ?? '',
    );

    _unitId = item?.productUnitId;
  }

  @override
  void dispose() {
    _productId.dispose();
    _productName.dispose();
    _unitName.dispose();
    _quantity.dispose();
    _conversion.dispose();
    _unitPrice.dispose();
    _notes.dispose();
    super.dispose();
  }

  double get _quantityValue => double.tryParse(_quantity.text) ?? 0;

  double get _conversionValue => double.tryParse(_conversion.text) ?? 0;

  double get _priceValue => double.tryParse(_unitPrice.text) ?? 0;

  double get _total => _quantityValue * _priceValue;

  double get _baseQuantity => _quantityValue * _conversionValue;

  double get _baseCost =>
      _conversionValue > 0 ? _priceValue / _conversionValue : 0;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 520),
        child: Padding(
          padding: const EdgeInsets.all(22),
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _DialogHeader(
                    title: _editing ? 'تعديل الصنف' : 'إضافة صنف',
                    subtitle: 'بيانات الصنف والكميات والتكلفة',
                    onClose: () => Navigator.pop(context),
                  ),
                  const SizedBox(height: 18),
                  _itemField(
                    controller: _productId,
                    label: 'رقم المنتج *',
                    integer: true,
                  ),
                  const SizedBox(height: 12),
                  _itemField(
                    controller: _productName,
                    label: 'اسم المنتج *',
                    text: true,
                  ),
                  const SizedBox(height: 12),
                  _itemField(
                    controller: _unitName,
                    label: 'اسم الوحدة *',
                    text: true,
                  ),
                  const SizedBox(height: 12),
                  _itemField(
                    controller: _quantity,
                    label: 'الكمية *',
                    decimal: true,
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 12),
                  _itemField(
                    controller: _conversion,
                    label: 'معامل التحويل *',
                    decimal: true,
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 12),
                  _itemField(
                    controller: _unitPrice,
                    label: 'سعر الوحدة *',
                    decimal: true,
                    onChanged: (_) => setState(() {}),
                  ),
                  const SizedBox(height: 16),
                  _ItemCalculationPanel(
                    baseQuantity: _baseQuantity,
                    baseCost: _baseCost,
                    total: _total,
                  ),
                  const SizedBox(height: 14),
                  TextFormField(
                    controller: _notes,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      labelText: 'ملاحظات الصنف',
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('إلغاء'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: _save,
                          icon: const Icon(Icons.check),
                          label: Text(
                            _editing ? 'حفظ' : 'إضافة',
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _itemField({
    required TextEditingController controller,
    required String label,
    bool integer = false,
    bool decimal = false,
    bool text = false,
    ValueChanged<String>? onChanged,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: text
          ? TextInputType.text
          : const TextInputType.numberWithOptions(
              decimal: true,
            ),
      inputFormatters: text
          ? []
          : [
              FilteringTextInputFormatter.allow(
                RegExp(integer ? r'[0-9]' : r'[0-9.]'),
              ),
            ],
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: label,
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'هذا الحقل مطلوب';
        }

        if (!text) {
          final number = double.tryParse(value);

          if (number == null || number < 0) {
            return 'قيمة غير صحيحة';
          }

          if (integer && number <= 0) {
            return 'رقم المنتج غير صحيح';
          }

          if ((label.contains('الكمية') || label.contains('معامل التحويل')) &&
              number <= 0) {
            return 'يجب أن تكون القيمة أكبر من صفر';
          }
        }

        return null;
      },
    );
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final quantity = _quantityValue;
    final conversion = _conversionValue;
    final price = _priceValue;

    final old = widget.item;

    final item = PurchaseItem(
      id: old?.id ?? 0,
      purchaseOrderId: old?.purchaseOrderId ?? 0,
      productId: int.parse(_productId.text),
      productUnitId: _unitId,
      productName: _productName.text.trim(),
      unitName: _unitName.text.trim(),
      quantity: quantity,
      conversionFactor: conversion,
      baseQuantity: quantity * conversion,
      unitPrice: price,
      baseUnitCost: conversion > 0 ? price / conversion : 0,
      total: quantity * price,
      notes: _notes.text.trim().isEmpty ? null : _notes.text.trim(),
    );

    Navigator.pop(context, item);
  }
}

// =======================================================
// ORDER DETAILS PAGE
// =======================================================

class PurchaseOrderDetailsPage extends StatefulWidget {
  final PurchaseOrder order;

  const PurchaseOrderDetailsPage({
    super.key,
    required this.order,
  });

  @override
  State<PurchaseOrderDetailsPage> createState() =>
      _PurchaseOrderDetailsPageState();
}

class _PurchaseOrderDetailsPageState extends State<PurchaseOrderDetailsPage> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      final bloc = context.read<PurchaseOrderBloc>();

      bloc.add(
        PurchaseOrderEvent.watchItemsRequested(
          orderId: widget.order.id,
        ),
      );

      bloc.add(
        PurchaseOrderEvent.loadItemsCountRequested(
          orderId: widget.order.id,
        ),
      );

      bloc.add(
        PurchaseOrderEvent.loadItemsTotalRequested(
          orderId: widget.order.id,
        ),
      );
    });
  }

  void _editOrder() {
    showDialog(
      context: context,
      builder: (_) => PurchaseOrderFormDialog(
        order: widget.order,
      ),
    );
  }

  Future<void> _deleteItem(PurchaseItem item) async {
    if (!widget.order.canEdit) {
      _message('لا يمكن تعديل أصناف أمر شراء غير مسودة.');
      return;
    }

    final confirmed = await _confirm(
      'حذف الصنف',
      'هل تريد حذف ${item.productName}؟',
    );

    if (confirmed && mounted) {
      context.read<PurchaseOrderBloc>().add(
            PurchaseOrderEvent.deleteItemRequested(
              id: item.id,
            ),
          );

      _refreshStatistics();
    }
  }

  Future<void> _editItem(PurchaseItem item) async {
    if (!widget.order.canEdit) {
      _message('لا يمكن تعديل أصناف أمر شراء غير مسودة.');
      return;
    }

    final updated = await showDialog<PurchaseItem>(
      context: context,
      builder: (_) => PurchaseItemFormDialog(item: item),
    );

    if (updated == null || !mounted) return;

    context.read<PurchaseOrderBloc>().add(
          PurchaseOrderEvent.updateItemRequested(
            id: item.id,
            item: updated,
          ),
        );

    _refreshStatistics();
  }

  Future<void> _deleteAllItems() async {
    if (!widget.order.canEdit) {
      _message('لا يمكن تعديل أمر شراء غير مسودة.');
      return;
    }

    final confirmed = await _confirm(
      'حذف جميع الأصناف',
      'سيتم حذف جميع الأصناف من أمر الشراء. هل تريد المتابعة؟',
    );

    if (!confirmed || !mounted) return;

    context.read<PurchaseOrderBloc>().add(
          PurchaseOrderEvent.deleteItemsRequested(
            orderId: widget.order.id,
          ),
        );
  }

  void _refreshStatistics() {
    final bloc = context.read<PurchaseOrderBloc>();

    bloc.add(
      PurchaseOrderEvent.loadItemsCountRequested(
        orderId: widget.order.id,
      ),
    );

    bloc.add(
      PurchaseOrderEvent.loadItemsTotalRequested(
        orderId: widget.order.id,
      ),
    );
  }

  Future<bool> _confirm(
    String title,
    String message,
  ) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('تأكيد'),
          ),
        ],
      ),
    );

    return result ?? false;
  }

  void _message(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final order = widget.order;
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('تفاصيل أمر الشراء'),
        actions: [
          if (order.canEdit)
            IconButton(
              tooltip: 'تعديل الأمر',
              onPressed: _editOrder,
              icon: const Icon(Icons.edit_outlined),
            ),
          IconButton(
            tooltip: 'تحديث الأصناف',
            onPressed: () {
              context.read<PurchaseOrderBloc>().add(
                    PurchaseOrderEvent.loadItemsRequested(
                      orderId: order.id,
                    ),
                  );
            },
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: SafeArea(
        child: BlocBuilder<PurchaseOrderBloc, PurchaseOrderState>(
          builder: (context, state) {
            return LayoutBuilder(
              builder: (context, constraints) {
                final mobile = constraints.maxWidth < 700;

                return ListView(
                  padding: EdgeInsets.all(mobile ? 14 : 24),
                  children: [
                    _DetailsHeader(order: order),
                    const SizedBox(height: 20),
                    _OrderInformationCard(order: order),
                    const SizedBox(height: 18),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        FilledButton.tonalIcon(
                          onPressed: () => AppNavigation.purchaseReceipts(
                            context,
                            order.id,
                          ),
                          icon: const Icon(Icons.receipt_long_outlined),
                          label: const Text('سندات الاستلام'),
                        ),
                        OutlinedButton.icon(
                          onPressed: () => AppNavigation.purchasePayments(
                            context,
                            order.id,
                          ),
                          icon: const Icon(Icons.payments_outlined),
                          label: const Text('الدفعات'),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    _DetailsStatistics(
                      count: state.itemsCount,
                      total: state.itemsTotal,
                      remaining: order.remainingAmount,
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'أصناف أمر الشراء',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                          ),
                        ),
                        if (order.canEdit && state.items.isNotEmpty)
                          IconButton(
                            tooltip: 'حذف جميع الأصناف',
                            onPressed: _deleteAllItems,
                            icon: Icon(
                              Icons.delete_sweep_outlined,
                              color: colors.error,
                            ),
                          ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    if (state.status == PurchaseOrderStatusView.loading &&
                        state.items.isEmpty)
                      const Center(
                        child: Padding(
                          padding: EdgeInsets.all(30),
                          child: CircularProgressIndicator(),
                        ),
                      )
                    else if (state.items.isEmpty)
                      const _EmptyItems()
                    else if (mobile)
                      ...state.items.map(
                        (item) => Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: _DetailsItemCard(
                            item: item,
                            canEdit: order.canEdit,
                            onEdit: () => _editItem(item),
                            onDelete: () => _deleteItem(item),
                          ),
                        ),
                      )
                    else
                      _DetailsItemsTable(
                        items: state.items,
                        canEdit: order.canEdit,
                        onEdit: _editItem,
                        onDelete: _deleteItem,
                      ),
                    const SizedBox(height: 22),
                    _OrderTotalsPanel(
                      subtotal: order.subtotal,
                      discount: order.discount,
                      tax: order.tax,
                      shipping: order.shippingCost,
                      additional: order.additionalCost,
                      total: order.total,
                      remaining: order.remainingAmount,
                      paid: order.paidAmount,
                    ),
                    if (order.notes != null || order.internalNotes != null) ...[
                      const SizedBox(height: 22),
                      _NotesCard(order: order),
                    ],
                    const SizedBox(height: 30),
                  ],
                );
              },
            );
          },
        ),
      ),
    );
  }
}

// =======================================================
// DETAILS HEADER
// =======================================================

class _DetailsHeader extends StatelessWidget {
  final PurchaseOrder order;

  const _DetailsHeader({
    required this.order,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Row(
        children: [
          Container(
            width: 55,
            height: 55,
            decoration: BoxDecoration(
              color: colors.primaryContainer,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Icon(
              Icons.receipt_long_rounded,
              color: colors.primary,
              size: 29,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  order.invoiceNumber,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
                Text(
                  'المورد رقم ${order.supplierId}',
                  style: TextStyle(
                    color: colors.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
          Column(
            children: [
              _OrderStatusBadge(status: order.status),
              const SizedBox(height: 7),
              _PaymentStatusBadge(status: order.paymentStatus),
            ],
          ),
        ],
      ),
    );
  }
}

// =======================================================
// ORDER INFORMATION
// =======================================================

class _OrderInformationCard extends StatelessWidget {
  final PurchaseOrder order;

  const _OrderInformationCard({
    required this.order,
  });

  @override
  Widget build(BuildContext context) {
    return _DetailsSection(
      title: 'بيانات أمر الشراء',
      icon: Icons.info_outline,
      child: Wrap(
        spacing: 30,
        runSpacing: 20,
        children: [
          _DetailValue(
            label: 'رقم الفاتورة',
            value: order.invoiceNumber,
          ),
          _DetailValue(
            label: 'فاتورة المورد',
            value: order.supplierInvoiceNumber ?? '-',
          ),
          _DetailValue(
            label: 'رقم المورد',
            value: '${order.supplierId}',
          ),
          _DetailValue(
            label: 'تاريخ الشراء',
            value: _date(order.purchaseDate),
          ),
          _DetailValue(
            label: 'التسليم المتوقع',
            value: order.expectedDeliveryDate == null
                ? '-'
                : _date(order.expectedDeliveryDate!),
          ),
          _DetailValue(
            label: 'تاريخ الإنشاء',
            value: _date(order.createdAt),
          ),
        ],
      ),
    );
  }
}

// =======================================================
// DETAILS STATISTICS
// =======================================================

class _DetailsStatistics extends StatelessWidget {
  final int count;
  final double total;
  final double remaining;

  const _DetailsStatistics({
    required this.count,
    required this.total,
    required this.remaining,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth < 500 ? 1 : 3;

        final values = [
          ('عدد الأصناف', '$count', Icons.inventory_2_outlined),
          ('إجمالي الأصناف', _money(total), Icons.calculate_outlined),
          ('المبلغ المتبقي', _money(remaining), Icons.account_balance_outlined),
        ];

        return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: values.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: columns == 1 ? 5 : 2.5,
          ),
          itemBuilder: (context, index) {
            final item = values[index];

            return _DetailMetric(
              title: item.$1,
              value: item.$2,
              icon: item.$3,
            );
          },
        );
      },
    );
  }
}

// =======================================================
// DETAIL ITEM CARD
// =======================================================

class _DetailsItemCard extends StatelessWidget {
  final PurchaseItem item;
  final bool canEdit;
  final VoidCallback onEdit;
  final VoidCallback onDelete;

  const _DetailsItemCard({
    required this.item,
    required this.canEdit,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    item.productName,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                if (canEdit) ...[
                  IconButton(
                    onPressed: onEdit,
                    icon: const Icon(Icons.edit_outlined),
                  ),
                  IconButton(
                    onPressed: onDelete,
                    icon: Icon(
                      Icons.delete_outline,
                      color: colors.error,
                    ),
                  ),
                ],
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'المنتج #${item.productId}  •  ${item.unitName}',
              style: TextStyle(
                color: colors.onSurfaceVariant,
                fontSize: 12,
              ),
            ),
            const Divider(height: 22),
            _ItemDetailRow(
              label: 'الكمية',
              value: _numberText(item.quantity),
            ),
            _ItemDetailRow(
              label: 'معامل التحويل',
              value: _numberText(item.conversionFactor),
            ),
            _ItemDetailRow(
              label: 'الكمية الأساسية',
              value: _numberText(item.baseQuantity),
            ),
            _ItemDetailRow(
              label: 'سعر الوحدة',
              value: _money(item.unitPrice),
            ),
            _ItemDetailRow(
              label: 'تكلفة الوحدة الأساسية',
              value: _money(item.baseUnitCost),
            ),
            const Divider(height: 22),
            _ItemDetailRow(
              label: 'الإجمالي',
              value: _money(item.total),
              bold: true,
            ),
          ],
        ),
      ),
    );
  }
}

// =======================================================
// DETAILS ITEMS TABLE
// =======================================================

class _DetailsItemsTable extends StatelessWidget {
  final List<PurchaseItem> items;
  final bool canEdit;
  final ValueChanged<PurchaseItem> onEdit;
  final ValueChanged<PurchaseItem> onDelete;

  const _DetailsItemsTable({
    required this.items,
    required this.canEdit,
    required this.onEdit,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: DataTable(
          headingRowColor: WidgetStatePropertyAll(
            colors.surfaceContainerHighest,
          ),
          columns: [
            const DataColumn(label: Text('المنتج')),
            const DataColumn(label: Text('الوحدة')),
            const DataColumn(label: Text('الكمية')),
            const DataColumn(label: Text('التحويل')),
            const DataColumn(label: Text('الكمية الأساسية')),
            const DataColumn(label: Text('سعر الوحدة')),
            const DataColumn(label: Text('تكلفة الوحدة الأساسية')),
            const DataColumn(label: Text('الإجمالي')),
            if (canEdit) const DataColumn(label: Text('الإجراءات')),
          ],
          rows: items.map((item) {
            return DataRow(
              cells: [
                DataCell(Text(item.productName)),
                DataCell(Text(item.unitName)),
                DataCell(Text(_numberText(item.quantity))),
                DataCell(Text(_numberText(item.conversionFactor))),
                DataCell(Text(_numberText(item.baseQuantity))),
                DataCell(Text(_money(item.unitPrice))),
                DataCell(Text(_money(item.baseUnitCost))),
                DataCell(
                  Text(
                    _money(item.total),
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                if (canEdit)
                  DataCell(
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => onEdit(item),
                          icon: const Icon(Icons.edit_outlined),
                        ),
                        IconButton(
                          onPressed: () => onDelete(item),
                          icon: Icon(
                            Icons.delete_outline,
                            color: colors.error,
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

// =======================================================
// NOTES
// =======================================================

class _NotesCard extends StatelessWidget {
  final PurchaseOrder order;

  const _NotesCard({
    required this.order,
  });

  @override
  Widget build(BuildContext context) {
    return _DetailsSection(
      title: 'الملاحظات',
      icon: Icons.notes_outlined,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (order.notes != null) ...[
            const Text(
              'ملاحظات أمر الشراء',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(order.notes!),
          ],
          if (order.notes != null && order.internalNotes != null)
            const Divider(height: 24),
          if (order.internalNotes != null) ...[
            const Text(
              'ملاحظات داخلية',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            Text(order.internalNotes!),
          ],
        ],
      ),
    );
  }
}

// =======================================================
// SHARED COMPONENTS
// =======================================================

class _DialogHeader extends StatelessWidget {
  final String title;
  final String subtitle;
  final VoidCallback onClose;

  const _DialogHeader({
    required this.title,
    required this.subtitle,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                style: TextStyle(
                  color: colors.onSurfaceVariant,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
        IconButton(
          onPressed: onClose,
          icon: const Icon(Icons.close_rounded),
        ),
      ],
    );
  }
}

class _FormSectionTitle extends StatelessWidget {
  final String title;
  final IconData icon;

  const _FormSectionTitle({
    required this.title,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Row(
      children: [
        Icon(icon, size: 20, color: colors.primary),
        const SizedBox(width: 9),
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),
      ],
    );
  }
}

class _FormFieldBox extends StatelessWidget {
  final double width;
  final Widget child;

  const _FormFieldBox({
    required this.width,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: child,
    );
  }
}

class _EmptyItems extends StatelessWidget {
  final VoidCallback? onAdd;

  const _EmptyItems({
    this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: colors.outlineVariant,
        ),
      ),
      child: Column(
        children: [
          Icon(
            Icons.inventory_2_outlined,
            size: 45,
            color: colors.onSurfaceVariant,
          ),
          const SizedBox(height: 12),
          const Text(
            'لا توجد أصناف',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          if (onAdd != null) ...[
            const SizedBox(height: 12),
            FilledButton.tonalIcon(
              onPressed: onAdd,
              icon: const Icon(Icons.add),
              label: const Text('إضافة صنف'),
            ),
          ],
        ],
      ),
    );
  }
}

class _ItemCalculationPanel extends StatelessWidget {
  final double baseQuantity;
  final double baseCost;
  final double total;

  const _ItemCalculationPanel({
    required this.baseQuantity,
    required this.baseCost,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return _DetailsSection(
      title: 'الحسابات التلقائية',
      icon: Icons.calculate_outlined,
      child: Column(
        children: [
          _ItemDetailRow(
            label: 'الكمية الأساسية',
            value: _numberText(baseQuantity),
          ),
          _ItemDetailRow(
            label: 'تكلفة الوحدة الأساسية',
            value: _money(baseCost),
          ),
          _ItemDetailRow(
            label: 'إجمالي الصنف',
            value: _money(total),
            bold: true,
          ),
        ],
      ),
    );
  }
}

class _OrderTotalsPanel extends StatelessWidget {
  final double subtotal;
  final double discount;
  final double tax;
  final double shipping;
  final double additional;
  final double total;
  final double remaining;
  final double? paid;

  const _OrderTotalsPanel({
    required this.subtotal,
    required this.discount,
    required this.tax,
    required this.shipping,
    required this.additional,
    required this.total,
    required this.remaining,
    this.paid,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        children: [
          _ItemDetailRow(
            label: 'الإجمالي قبل التكاليف',
            value: _money(subtotal),
          ),
          _ItemDetailRow(
            label: 'الخصم',
            value: _money(discount),
          ),
          _ItemDetailRow(
            label: 'الضريبة',
            value: _money(tax),
          ),
          _ItemDetailRow(
            label: 'الشحن',
            value: _money(shipping),
          ),
          _ItemDetailRow(
            label: 'تكاليف إضافية',
            value: _money(additional),
          ),
          const Divider(height: 25),
          _ItemDetailRow(
            label: 'الإجمالي النهائي',
            value: _money(total),
            bold: true,
            large: true,
          ),
          if (paid != null) ...[
            const SizedBox(height: 8),
            _ItemDetailRow(
              label: 'المبلغ المدفوع',
              value: _money(paid!),
            ),
          ],
          const SizedBox(height: 8),
          _ItemDetailRow(
            label: 'المبلغ المتبقي',
            value: _money(remaining),
            bold: true,
            valueColor: remaining > 0 ? colors.error : colors.primary,
          ),
        ],
      ),
    );
  }
}

class _DetailsSection extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget child;

  const _DetailsSection({
    required this.title,
    required this.icon,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _FormSectionTitle(
            title: title,
            icon: icon,
          ),
          const SizedBox(height: 20),
          child,
        ],
      ),
    );
  }
}

class _DetailValue extends StatelessWidget {
  final String label;
  final String value;

  const _DetailValue({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 180,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: TextStyle(
              color: Theme.of(context).colorScheme.onSurfaceVariant,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}

class _DetailMetric extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;

  const _DetailMetric({
    required this.title,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Row(
        children: [
          Icon(icon, color: colors.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 11,
                    color: colors.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  value,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ItemDetailRow extends StatelessWidget {
  final String label;
  final String value;
  final bool bold;
  final bool large;
  final Color? valueColor;

  const _ItemDetailRow({
    required this.label,
    required this.value,
    this.bold = false,
    this.large = false,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: large ? 14 : 12,
                color: bold ? colors.onSurface : colors.onSurfaceVariant,
                fontWeight: bold ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: large ? 17 : 13,
              color: valueColor ?? colors.onSurface,
              fontWeight: bold ? FontWeight.bold : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

// =======================================================
// FORMATTERS
// =======================================================

String _money(double value) {
  return '${value.toStringAsFixed(2)} د.ل';
}

String _numberText(double value) {
  return value == value.truncateToDouble()
      ? value.toInt().toString()
      : value.toStringAsFixed(3);
}

String _date(DateTime date) {
  return '${date.day.toString().padLeft(2, '0')}/'
      '${date.month.toString().padLeft(2, '0')}/'
      '${date.year}';
}

String _orderStatusText(PurchaseOrderStatus status) {
  return switch (status) {
    PurchaseOrderStatus.draft => 'مسودة',
    PurchaseOrderStatus.confirmed => 'مؤكد',
    PurchaseOrderStatus.partiallyReceived => 'مستلم جزئياً',
    PurchaseOrderStatus.received => 'مستلم بالكامل',
    PurchaseOrderStatus.cancelled => 'ملغي',
  };
}
