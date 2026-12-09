
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../../app/di/injection.dart';
import '../../domain/entities/stock_transfer.dart';
import '../../domain/entities/stock_transfer_item.dart';
import '../bloc/stock_transfers_bloc.dart';
import '../bloc/stock_transfers_event.dart';
import '../bloc/stock_transfers_state.dart';

class StockTransfersPage extends StatelessWidget {
  const StockTransfersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<StockTransfersBloc>()
        ..add(const StockTransfersEvent.watchAll())
        ..add(const StockTransfersEvent.countAll()),
      child: const _StockTransfersView(),
    );
  }
}

class _StockTransfersView extends StatefulWidget {
  const _StockTransfersView();

  @override
  State<_StockTransfersView> createState() =>
      _StockTransfersViewState();
}

class _StockTransfersViewState extends State<_StockTransfersView> {
  final TextEditingController _searchController =
      TextEditingController();

  String _search = '';
  String _status = 'all';

  static const statuses = [
    'all',
    'draft',
    'approved',
    'shipped',
    'partially_received',
    'received',
    'cancelled',
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  String _statusName(String status) {
    switch (status) {
      case 'draft':
        return 'مسودة';
      case 'approved':
        return 'معتمد';
      case 'shipped':
        return 'تم الإرسال';
      case 'partially_received':
        return 'استلام جزئي';
      case 'received':
        return 'مستلم';
      case 'cancelled':
        return 'ملغي';
      default:
        return 'الكل';
    }
  }

  Color _statusColor(String status, ColorScheme colors) {
    switch (status) {
      case 'draft':
        return colors.onSurfaceVariant;
      case 'approved':
        return Colors.blue;
      case 'shipped':
        return Colors.deepPurple;
      case 'partially_received':
        return Colors.orange;
      case 'received':
        return Colors.green;
      case 'cancelled':
        return colors.error;
      default:
        return colors.primary;
    }
  }

  List<StockTransfer> _filter(List<StockTransfer> transfers) {
    return transfers.where((transfer) {
      final matchesSearch = transfer.transferNumber
          .toLowerCase()
          .contains(_search.toLowerCase());

      final matchesStatus =
          _status == 'all' || transfer.status == _status;

      return matchesSearch && matchesStatus;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return BlocConsumer<StockTransfersBloc, StockTransfersState>(
      listenWhen: (previous, current) =>
          previous.errorMessage != current.errorMessage ||
          previous.successMessage != current.successMessage,
      listener: (context, state) {
        final message =
            state.errorMessage ?? state.successMessage;

        if (message != null && message.isNotEmpty) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(message),
                backgroundColor: state.errorMessage != null
                    ? colors.error
                    : colors.primary,
              ),
            );

          context.read<StockTransfersBloc>().add(
                const StockTransfersEvent.clearMessages(),
              );
        }
      },
      builder: (context, state) {
        final transfers = _filter(state.transfers);

        return Scaffold(
          appBar: AppBar(
            title: const Text('تحويلات المخزون'),
            actions: [
              IconButton(
                tooltip: 'تحديث',
                onPressed: () {
                  context.read<StockTransfersBloc>().add(
                        const StockTransfersEvent.loadAll(),
                      );
                  context.read<StockTransfersBloc>().add(
                        const StockTransfersEvent.countAll(),
                      );
                },
                icon: const Icon(Icons.refresh_rounded),
              ),
              const SizedBox(width: 8),
            ],
          ),
          floatingActionButton: FloatingActionButton.extended(
            heroTag: 'stock-transfers-add',
            onPressed: state.isSubmitting
                ? null
                : () => _showCreateDialog(context),
            icon: const Icon(Icons.add_rounded),
            label: const Text('تحويل جديد'),
          ),
          body: SafeArea(
            child: Column(
              children: [
                _buildStatistics(state),
                _buildSearch(),
                _buildFilters(),
                Expanded(
                  child: _buildTransferList(
                    context,
                    state,
                    transfers,
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildStatistics(StockTransfersState state) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 520;
          final cardWidth = compact
              ? (constraints.maxWidth - 12) / 2
              : (constraints.maxWidth - 36) / 4;

          return Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              SizedBox(
                width: cardWidth,
                child: _statCard(
                  context,
                  'إجمالي التحويلات',
                  state.totalCount.toString(),
                  Icons.swap_horiz_rounded,
                  Theme.of(context).colorScheme.primary,
                ),
              ),
              SizedBox(
                width: cardWidth,
                child: _statCard(
                  context,
                  'المسودات',
                  _countStatus(state.transfers, 'draft'),
                  Icons.edit_note_rounded,
                  Colors.blueGrey,
                ),
              ),
              SizedBox(
                width: cardWidth,
                child: _statCard(
                  context,
                  'قيد الاستلام',
                  _countStatus(
                    state.transfers,
                    'partially_received',
                  ),
                  Icons.inventory_rounded,
                  Colors.orange,
                ),
              ),
              SizedBox(
                width: cardWidth,
                child: _statCard(
                  context,
                  'المكتملة',
                  _countStatus(state.transfers, 'received'),
                  Icons.check_circle_outline_rounded,
                  Colors.green,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  String _countStatus(
    List<StockTransfer> transfers,
    String status,
  ) {
    return transfers
        .where((transfer) => transfer.status == status)
        .length
        .toString();
  }

  Widget _statCard(
    BuildContext context,
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: color, size: 21),
                const Spacer(),
                Flexible(
                  child: Text(
                    title,
                    textAlign: TextAlign.end,
                    style: Theme.of(context)
                        .textTheme
                        .bodySmall
                        ?.copyWith(color: colors.onSurfaceVariant),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              value,
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: colors.onSurface,
                  ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearch() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: TextField(
        controller: _searchController,
        onChanged: (value) => setState(() => _search = value),
        decoration: InputDecoration(
          hintText: 'البحث برقم التحويل...',
          prefixIcon: const Icon(Icons.search_rounded),
          suffixIcon: _search.isNotEmpty
              ? IconButton(
                  onPressed: () {
                    _searchController.clear();
                    setState(() => _search = '');
                  },
                  icon: const Icon(Icons.close_rounded),
                )
              : null,
        ),
      ),
    );
  }

  Widget _buildFilters() {
    return SizedBox(
      height: 62,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 12,
        ),
        children: statuses.map((status) {
          final selected = _status == status;

          return Padding(
            padding: const EdgeInsetsDirectional.only(end: 8),
            child: ChoiceChip(
              label: Text(_statusName(status)),
              selected: selected,
              onSelected: (_) {
                setState(() => _status = status);
              },
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildTransferList(
    BuildContext context,
    StockTransfersState state,
    List<StockTransfer> transfers,
  ) {
    if (state.isLoading && state.transfers.isEmpty) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    if (state.errorMessage != null &&
        state.transfers.isEmpty) {
      return _emptyState(
        context,
        'تعذر تحميل التحويلات',
        state.errorMessage!,
        Icons.error_outline_rounded,
        onRetry: () {
          context.read<StockTransfersBloc>().add(
                const StockTransfersEvent.watchAll(),
              );
        },
      );
    }

    if (transfers.isEmpty) {
      return _emptyState(
        context,
        _search.isNotEmpty || _status != 'all'
            ? 'لا توجد نتائج'
            : 'لا توجد تحويلات مخزون',
        _search.isNotEmpty || _status != 'all'
            ? 'جرّب تغيير البحث أو حالة التحويل'
            : 'ابدأ بإنشاء أول تحويل بين المخازن',
        Icons.swap_horiz_rounded,
      );
    }

    return RefreshIndicator(
      onRefresh: () async {
        context.read<StockTransfersBloc>().add(
              const StockTransfersEvent.loadAll(),
            );
        await Future.delayed(const Duration(milliseconds: 400));
      },
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 4, 16, 90),
        itemCount: transfers.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final transfer = transfers[index];

          return _transferCard(context, transfer);
        },
      ),
    );
  }

  Widget _emptyState(
    BuildContext context,
    String title,
    String subtitle,
    IconData icon, {
    VoidCallback? onRetry,
  }) {
    final colors = Theme.of(context).colorScheme;

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 65,
              color: colors.primary.withValues(alpha: 0.6),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: TextStyle(color: colors.onSurfaceVariant),
            ),
            if (onRetry != null) ...[
              const SizedBox(height: 16),
              FilledButton.tonal(
                onPressed: onRetry,
                child: const Text('إعادة المحاولة'),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _transferCard(
    BuildContext context,
    StockTransfer transfer,
  ) {
    final colors = Theme.of(context).colorScheme;
    final statusColor = _statusColor(transfer.status, colors);

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => _showDetails(context, transfer),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: colors.primaryContainer,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Icon(
                      Icons.swap_horiz_rounded,
                      color: colors.primary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          transfer.transferNumber,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          DateFormat('yyyy/MM/dd')
                              .format(transfer.transferDate),
                          style: TextStyle(
                            color: colors.onSurfaceVariant,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  _statusBadge(
                    transfer.status,
                    statusColor,
                  ),
                ],
              ),
              const Divider(height: 25),
              Row(
                children: [
                  Expanded(
                    child: _storeInfo(
                      context,
                      'من المخزن',
                      transfer.fromStoreId,
                      Icons.warehouse_outlined,
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8),
                    child: Icon(Icons.arrow_forward_rounded),
                  ),
                  Expanded(
                    child: _storeInfo(
                      context,
                      'إلى المخزن',
                      transfer.toStoreId,
                      Icons.store_outlined,
                    ),
                  ),
                ],
              ),
              const Divider(height: 25),
              Row(
                children: [
                  _smallInfo(
                    context,
                    Icons.inventory_2_outlined,
                    '${transfer.itemsCount} منتجات',
                  ),
                  const Spacer(),
                  Text(
                    '${transfer.totalCost.toStringAsFixed(2)} د.ل',
                    style: TextStyle(
                      color: colors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Icon(
                    Icons.chevron_right_rounded,
                    color: colors.onSurfaceVariant,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _storeInfo(
    BuildContext context,
    String title,
    int storeId,
    IconData icon,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: Theme.of(context).textTheme.bodySmall,
        ),
        const SizedBox(height: 5),
        Row(
          children: [
            Icon(icon, size: 17),
            const SizedBox(width: 6),
            Flexible(
              child: Text(
                'مخزن #$storeId',
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _smallInfo(
    BuildContext context,
    IconData icon,
    String label,
  ) {
    return Row(
      children: [
        Icon(
          icon,
          size: 17,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
        const SizedBox(width: 6),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }

  Widget _statusBadge(String status, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        _statusName(status),
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // =====================================================
  // Create Transfer
  // =====================================================

  Future<void> _showCreateDialog(BuildContext context) async {
    final formKey = GlobalKey<FormState>();
    final fromController = TextEditingController();
    final toController = TextEditingController();
    final numberController = TextEditingController(
      text: 'TRF-${DateTime.now().millisecondsSinceEpoch}',
    );
    final noteController = TextEditingController();

    DateTime transferDate = DateTime.now();
    DateTime? expectedDate;

    await showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              title: const Text('إنشاء تحويل مخزون'),
              content: SizedBox(
                width: 450,
                child: SingleChildScrollView(
                  child: Form(
                    key: formKey,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        _input(
                          numberController,
                          'رقم التحويل',
                          icon: Icons.numbers,
                          validator: _required,
                        ),
                        const SizedBox(height: 12),
                        _input(
                          fromController,
                          'رقم المخزن المصدر',
                          icon: Icons.warehouse_outlined,
                          keyboard: TextInputType.number,
                          validator: _required,
                        ),
                        const SizedBox(height: 12),
                        _input(
                          toController,
                          'رقم المخزن المستلم',
                          icon: Icons.store_outlined,
                          keyboard: TextInputType.number,
                          validator: (value) {
                            if (value == null || value.trim().isEmpty) {
                              return 'هذا الحقل مطلوب';
                            }
                            if (value.trim() == fromController.text.trim()) {
                              return 'يجب اختيار مخزنين مختلفين';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 12),
                        _dateTile(
                          context,
                          'تاريخ التحويل',
                          transferDate,
                          () async {
                            final date = await showDatePicker(
                              context: context,
                              initialDate: transferDate,
                              firstDate: DateTime(2020),
                              lastDate: DateTime(2100),
                            );
                            if (date != null) {
                              setDialogState(() => transferDate = date);
                            }
                          },
                        ),
                        _dateTile(
                          context,
                          'موعد الوصول المتوقع',
                          expectedDate,
                          () async {
                            final date = await showDatePicker(
                              context: context,
                              initialDate: expectedDate ?? transferDate,
                              firstDate: transferDate,
                              lastDate: DateTime(2100),
                            );
                            if (date != null) {
                              setDialogState(() => expectedDate = date);
                            }
                          },
                          optional: true,
                        ),
                        const SizedBox(height: 12),
                        _input(
                          noteController,
                          'ملاحظات',
                          icon: Icons.notes_rounded,
                          maxLines: 3,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('إلغاء'),
                ),
                FilledButton.icon(
                  onPressed: () {
                    if (!formKey.currentState!.validate()) return;

                    final fromId = int.parse(fromController.text.trim());
                    final toId = int.parse(toController.text.trim());

                    context.read<StockTransfersBloc>().add(
                          StockTransfersEvent.create(
                            transferNumber: numberController.text.trim(),
                            fromStoreId: fromId,
                            toStoreId: toId,
                            transferDate: transferDate,
                            expectedArrivalDate: expectedDate,
                            note: noteController.text.trim().isEmpty
                                ? null
                                : noteController.text.trim(),
                          ),
                        );

                    Navigator.pop(dialogContext);
                  },
                  icon: const Icon(Icons.save_rounded),
                  label: const Text('إنشاء التحويل'),
                ),
              ],
            );
          },
        );
      },
    );

    numberController.dispose();
    fromController.dispose();
    toController.dispose();
    noteController.dispose();
  }

  // =====================================================
  // Transfer Details
  // =====================================================

  void _showDetails(
    BuildContext context,
    StockTransfer transfer,
  ) {
    final bloc = context.read<StockTransfersBloc>();

    bloc.add(StockTransfersEvent.loadById(transfer.id));
    bloc.add(StockTransfersEvent.watchItems(transfer.id));

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Theme.of(context).colorScheme.surface,
      builder: (sheetContext) {
        return BlocProvider.value(
          value: bloc,
          child: _TransferDetailsSheet(
            transferId: transfer.id,
          ),
        );
      },
    ).whenComplete(() {
      bloc.add(const StockTransfersEvent.stopWatching());
    });
  }

  Widget _input(
    TextEditingController controller,
    String label, {
    IconData? icon,
    TextInputType? keyboard,
    String? Function(String?)? validator,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboard,
      validator: validator,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: icon == null ? null : Icon(icon),
      ),
    );
  }

  String? _required(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'هذا الحقل مطلوب';
    }
    return null;
  }

  Widget _dateTile(
    BuildContext context,
    String label,
    DateTime? date,
    VoidCallback onTap, {
    bool optional = false,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(label),
      subtitle: Text(
        date == null
            ? (optional ? 'اختياري' : 'غير محدد')
            : DateFormat('yyyy/MM/dd').format(date),
      ),
      trailing: const Icon(Icons.calendar_month_rounded),
      onTap: onTap,
    );
  }
}

// =======================================================
// Transfer Details Sheet
// =======================================================

class _TransferDetailsSheet extends StatelessWidget {
  final int transferId;

  const _TransferDetailsSheet({
    required this.transferId,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StockTransfersBloc, StockTransfersState>(
      builder: (context, state) {
        final transfer = state.selectedTransfer;

        if (state.isLoading && transfer == null) {
          return const SizedBox(
            height: 300,
            child: Center(child: CircularProgressIndicator()),
          );
        }

        if (transfer == null) {
          return const SizedBox(
            height: 250,
            child: Center(child: Text('تعذر تحميل تفاصيل التحويل')),
          );
        }

        return SizedBox(
          height: MediaQuery.of(context).size.height * 0.88,
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Container(
                      width: 40,
                      height: 4,
                      decoration: BoxDecoration(
                        color: Theme.of(context)
                            .colorScheme
                            .outlineVariant,
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    const SizedBox(height: 18),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            'تحويل ${transfer.transferNumber}',
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(fontWeight: FontWeight.bold),
                          ),
                        ),
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(Icons.close_rounded),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _detailHeader(context, transfer),
                  ],
                ),
              ),
              const Divider(height: 1),
              Expanded(
                child: _itemsList(context, state, transfer),
              ),
              _actions(context, transfer, state),
            ],
          ),
        );
      },
    );
  }

  Widget _detailHeader(
    BuildContext context,
    StockTransfer transfer,
  ) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('من المخزن'),
                Text(
                  '#${transfer.fromStoreId}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('إلى المخزن'),
                Text(
                  '#${transfer.toStoreId}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const Divider(height: 22),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('الكمية المرسلة'),
                Text(transfer.totalShippedQuantity.toStringAsFixed(2)),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('الكمية المستلمة'),
                Text(
                  transfer.totalReceivedQuantity.toStringAsFixed(2),
                  style: TextStyle(
                    color: colors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('التكلفة الإجمالية'),
                Text(
                  '${transfer.totalCost.toStringAsFixed(2)} د.ل',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _itemsList(
    BuildContext context,
    StockTransfersState state,
    StockTransfer transfer,
  ) {
    if (state.items.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.inventory_2_outlined, size: 50),
            const SizedBox(height: 12),
            const Text('لا توجد منتجات في هذا التحويل'),
            if (transfer.isDraft)
              TextButton.icon(
                onPressed: () => _addItem(context, transfer.id),
                icon: const Icon(Icons.add),
                label: const Text('إضافة منتج'),
              ),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(16),
      itemCount: state.items.length,
      separatorBuilder: (_, __) => const SizedBox(height: 8),
      itemBuilder: (context, index) {
        final item = state.items[index];

        return _itemCard(context, item, transfer);
      },
    );
  }

  Widget _itemCard(
    BuildContext context,
    StockTransferItem item,
    StockTransfer transfer,
  ) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: colors.primaryContainer,
                  child: Icon(
                    Icons.inventory_2_outlined,
                    color: colors.primary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'المنتج #${item.productId}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        item.unitName,
                        style: TextStyle(
                          fontSize: 12,
                          color: colors.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  '${item.totalCost.toStringAsFixed(2)} د.ل',
                  style: TextStyle(
                    color: colors.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const Divider(height: 22),
            Wrap(
              spacing: 15,
              runSpacing: 10,
              children: [
                _quantityInfo('الكمية المطلوبة', item.enteredQuantity),
                _quantityInfo('الكمية المرسلة', item.shippedQuantity),
                _quantityInfo('الكمية المستلمة', item.receivedQuantity),
                _quantityInfo('المتبقي', item.remainingQuantity),
              ],
            ),
            if (transfer.isDraft || transfer.isShipped ||
                transfer.isPartiallyReceived) ...[
              const Divider(height: 20),
              Wrap(
                alignment: WrapAlignment.end,
                spacing: 8,
                children: [
                  if (transfer.isDraft)
                    TextButton.icon(
                      onPressed: () => _editItem(context, item),
                      icon: const Icon(Icons.edit_outlined),
                      label: const Text('تعديل'),
                    ),
                  if (transfer.isDraft)
                    TextButton.icon(
                      onPressed: () => _removeItem(context, item),
                      icon: const Icon(Icons.delete_outline),
                      label: const Text('حذف'),
                    ),
                  if (transfer.isShipped ||
                      transfer.isPartiallyReceived)
                    FilledButton.tonalIcon(
                      onPressed: () => _receiveItem(context, item),
                      icon: const Icon(Icons.move_to_inbox_rounded),
                      label: const Text('استلام'),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _quantityInfo(String label, double value) {
    return SizedBox(
      width: 125,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontSize: 11)),
          const SizedBox(height: 4),
          Text(
            value.toStringAsFixed(2),
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

  // =====================================================
  // Add Item
  // =====================================================

  Future<void> _addItem(BuildContext context, int id) async {
    final product = TextEditingController();
    final unit = TextEditingController(text: 'قطعة');
    final quantity = TextEditingController();
    final conversion = TextEditingController(text: '1');
    final cost = TextEditingController(text: '0');
    final note = TextEditingController();

    await showDialog(
      context: context,
      builder: (dialogContext) {
        final formKey = GlobalKey<FormState>();

        return AlertDialog(
          title: const Text('إضافة منتج للتحويل'),
          content: SizedBox(
            width: 400,
            child: Form(
              key: formKey,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _field(product, 'رقم المنتج'),
                    _field(unit, 'اسم الوحدة'),
                    _field(
                      quantity,
                      'الكمية',
                      keyboard: TextInputType.number,
                    ),
                    _field(
                      conversion,
                      'معامل التحويل',
                      keyboard: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                    ),
                    _field(
                      cost,
                      'تكلفة الوحدة',
                      keyboard: const TextInputType.numberWithOptions(
                        decimal: true,
                      ),
                    ),
                    _field(note, 'ملاحظات', maxLines: 2),
                  ],
                ),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('إلغاء'),
            ),
            FilledButton(
              onPressed: () {
                if (product.text.trim().isEmpty ||
                    unit.text.trim().isEmpty ||
                    double.tryParse(quantity.text) == null ||
                    double.tryParse(conversion.text) == null ||
                    double.tryParse(cost.text) == null ||
                    double.parse(quantity.text) <= 0 ||
                    double.parse(conversion.text) <= 0 ||
                    double.parse(cost.text) < 0) {
                  return;
                }

                context.read<StockTransfersBloc>().add(
                      StockTransfersEvent.addItem(
                        transferId: id,
                        productId: int.parse(product.text),
                        unitName: unit.text.trim(),
                        enteredQuantity: double.parse(quantity.text),
                        conversionFactor: double.parse(conversion.text),
                        unitCost: double.parse(cost.text),
                        note: note.text.trim().isEmpty
                            ? null
                            : note.text.trim(),
                      ),
                    );

                Navigator.pop(dialogContext);
              },
              child: const Text('إضافة'),
            ),
          ],
        );
      },
    );

    product.dispose();
    unit.dispose();
    quantity.dispose();
    conversion.dispose();
    cost.dispose();
    note.dispose();
  }

  // =====================================================
  // Edit Item
  // =====================================================

  Future<void> _editItem(
    BuildContext context,
    StockTransferItem item,
  ) async {
    final quantity = TextEditingController(
      text: item.enteredQuantity.toString(),
    );
    final cost = TextEditingController(
      text: item.unitCost.toString(),
    );
    final note = TextEditingController(text: item.note ?? '');

    await showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('تعديل المنتج'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _field(
                quantity,
                'الكمية',
                keyboard: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
              ),
              _field(
                cost,
                'تكلفة الوحدة',
                keyboard: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
              ),
              _field(note, 'ملاحظات'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('إلغاء'),
            ),
            FilledButton(
              onPressed: () {
                final q = double.tryParse(quantity.text);
                final c = double.tryParse(cost.text);

                if (q == null || c == null || q <= 0 || c < 0) {
                  return;
                }

                context.read<StockTransfersBloc>().add(
                      StockTransfersEvent.updateItem(
                        itemId: item.id,
                        enteredQuantity: q,
                        unitCost: c,
                        note: note.text.trim(),
                      ),
                    );

                Navigator.pop(dialogContext);
              },
              child: const Text('حفظ التعديلات'),
            ),
          ],
        );
      },
    );

    quantity.dispose();
    cost.dispose();
    note.dispose();
  }

  // =====================================================
  // Remove Item
  // =====================================================

  Future<void> _removeItem(
    BuildContext context,
    StockTransferItem item,
  ) async {
    final confirm = await _confirm(
      context,
      'حذف المنتج',
      'هل تريد حذف هذا المنتج من التحويل؟',
    );

    if (confirm && context.mounted) {
      context.read<StockTransfersBloc>().add(
            StockTransfersEvent.removeItem(item.id),
          );
    }
  }

  // =====================================================
  // Receive Item
  // =====================================================

  Future<void> _receiveItem(
    BuildContext context,
    StockTransferItem item,
  ) async {
    final controller = TextEditingController(
      text: item.remainingQuantity.toString(),
    );
    final note = TextEditingController();

    await showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('استلام المنتج'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('الكمية المتبقية: ${item.remainingQuantity}'),
              const SizedBox(height: 12),
              _field(
                controller,
                'الكمية المستلمة الآن',
                keyboard: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
              ),
              _field(note, 'ملاحظات'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('إلغاء'),
            ),
            FilledButton(
              onPressed: () {
                final received = double.tryParse(controller.text);

                if (received == null ||
                    received <= 0 ||
                    received > item.remainingQuantity) {
                  return;
                }

                context.read<StockTransfersBloc>().add(
                      StockTransfersEvent.receiveItem(
                        itemId: item.id,
                        receivedEnteredQuantity: received,
                        note: note.text.trim().isEmpty
                            ? null
                            : note.text.trim(),
                      ),
                    );

                Navigator.pop(dialogContext);
              },
              child: const Text('تأكيد الاستلام'),
            ),
          ],
        );
      },
    );

    controller.dispose();
    note.dispose();
  }

  // =====================================================
  // Workflow Actions
  // =====================================================

  Widget _actions(
    BuildContext context,
    StockTransfer transfer,
    StockTransfersState state,
  ) {
    // final bloc = context.read<StockTransfersBloc>();

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: Border(
          top: BorderSide(
            color: Theme.of(context).colorScheme.outlineVariant,
          ),
        ),
      ),
      child: SafeArea(
        top: false,
        child: Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            if (transfer.isDraft)
              FilledButton.icon(
                onPressed: state.isSubmitting
                    ? null
                    : () => _addItem(context, transfer.id),
                icon: const Icon(Icons.add),
                label: const Text('إضافة منتج'),
              ),
            if (transfer.isDraft && transfer.items.isNotEmpty)
              FilledButton.tonalIcon(
                onPressed: state.isSubmitting
                    ? null
                    : () => _approve(context, transfer.id),
                icon: const Icon(Icons.verified_outlined),
                label: const Text('اعتماد'),
              ),
            if (transfer.isApproved)
              FilledButton.icon(
                onPressed: state.isSubmitting
                    ? null
                    : () => _ship(context, transfer.id),
                icon: const Icon(Icons.local_shipping_outlined),
                label: const Text('إرسال التحويل'),
              ),
            if (transfer.isDraft)
              OutlinedButton.icon(
                onPressed: state.isSubmitting
                    ? null
                    : () => _deleteDraft(context, transfer.id),
                icon: const Icon(Icons.delete_outline),
                label: const Text('حذف المسودة'),
              ),
            if (!transfer.isReceived && !transfer.isCancelled)
              OutlinedButton.icon(
                onPressed: state.isSubmitting
                    ? null
                    : () => _cancel(context, transfer.id),
                icon: const Icon(Icons.cancel_outlined),
                label: const Text('إلغاء التحويل'),
              ),
            if (state.isSubmitting)
              const SizedBox(
                width: 24,
                height: 24,
                child: CircularProgressIndicator(strokeWidth: 2),
              ),
          ],
        ),
      ),
    );
  }

  Future<void> _approve(BuildContext context, int id) async {
    if (await _confirm(
      context,
      'اعتماد التحويل',
      'هل تريد اعتماد هذا التحويل؟',
    )) {
      if (!context.mounted) return;
      context.read<StockTransfersBloc>().add(
            StockTransfersEvent.approve(transferId: id),
          );
    }
  }

  Future<void> _ship(BuildContext context, int id) async {
    if (await _confirm(
      context,
      'إرسال التحويل',
      'هل تريد إرسال المنتجات إلى المخزن المستلم؟',
    )) {
      if (!context.mounted) return;
      context.read<StockTransfersBloc>().add(
            StockTransfersEvent.ship(transferId: id),
          );
    }
  }

  Future<void> _deleteDraft(BuildContext context, int id) async {
    if (await _confirm(
      context,
      'حذف المسودة',
      'هل أنت متأكد من حذف مسودة التحويل؟',
    )) {
      if (!context.mounted) return;
      context.read<StockTransfersBloc>().add(
            StockTransfersEvent.deleteDraft(id),
          );
    }
  }

  Future<void> _cancel(BuildContext context, int id) async {
    if (await _confirm(
      context,
      'إلغاء التحويل',
      'هل تريد إلغاء هذا التحويل؟',
    )) {
      if (!context.mounted) return;
      context.read<StockTransfersBloc>().add(
            StockTransfersEvent.cancel(id),
          );
    }
  }

  Future<bool> _confirm(
    BuildContext context,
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
            child: const Text('تراجع'),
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

  Widget _field(
    TextEditingController controller,
    String label, {
    TextInputType? keyboard,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: TextField(
        controller: controller,
        keyboardType: keyboard,
        maxLines: maxLines,
        decoration: InputDecoration(labelText: label),
      ),
    );
  }
}
