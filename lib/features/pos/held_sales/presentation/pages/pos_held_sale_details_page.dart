
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../domain/entities/pos_held_sale.dart';
import '../../domain/entities/pos_held_sale_item.dart';
import '../bloc/pos_held_sales_bloc.dart';
import '../bloc/pos_held_sales_event.dart';
import '../bloc/pos_held_sales_state.dart';

class PosHeldSaleDetailsPage extends StatefulWidget {
  final int heldSaleId;

  const PosHeldSaleDetailsPage({
    super.key,
    required this.heldSaleId,
  });

  @override
  State<PosHeldSaleDetailsPage> createState() =>
      _PosHeldSaleDetailsPageState();
}

class _PosHeldSaleDetailsPageState
    extends State<PosHeldSaleDetailsPage> {
  @override
  void initState() {
    super.initState();

    final bloc = context.read<PosHeldSalesBloc>();
    bloc.add(
      PosHeldSalesEvent.getDetails(
        heldSaleId: widget.heldSaleId,
      ),
    );
  }

  String _money(num value) => '${value.toStringAsFixed(2)} د.ل';

  Future<void> _cancelSale() async {
    final reasonController = TextEditingController();

    final reason = await showDialog<String>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('إلغاء الفاتورة'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text('هل تريد إلغاء هذه الفاتورة المعلّقة؟'),
              const SizedBox(height: 12),
              TextField(
                controller: reasonController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'سبب الإلغاء',
                  hintText: 'اكتب سبب الإلغاء...',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('تراجع'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: Theme.of(dialogContext).colorScheme.error,
                foregroundColor: Theme.of(dialogContext).colorScheme.onError,
              ),
              onPressed: () {
                Navigator.pop(
                  dialogContext,
                  reasonController.text.trim(),
                );
              },
              child: const Text('تأكيد الإلغاء'),
            ),
          ],
        );
      },
    );

    reasonController.dispose();

    if (!mounted || reason == null) return;

    if (reason.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('يرجى كتابة سبب الإلغاء'),
        ),
      );
      return;
    }

    context.read<PosHeldSalesBloc>().add(
          PosHeldSalesEvent.cancel(
            heldSaleId: widget.heldSaleId,
            reason: reason,
          ),
        );
  }

  Future<void> _deleteSale() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('حذف الفاتورة'),
        content: const Text(
          'سيتم حذف الفاتورة الملغاة وأصنافها نهائياً. هل تريد المتابعة؟',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('تراجع'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('حذف نهائياً'),
          ),
        ],
      ),
    );

    if (!mounted || confirmed != true) return;

    context.read<PosHeldSalesBloc>().add(
          PosHeldSalesEvent.delete(
            heldSaleId: widget.heldSaleId,
          ),
        );
  }

  void _resumeSale() {
    context.read<PosHeldSalesBloc>().add(
          PosHeldSalesEvent.resume(
            heldSaleId: widget.heldSaleId,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return BlocConsumer<PosHeldSalesBloc, PosHeldSalesState>(
      listenWhen: (previous, current) =>
          previous.errorMessage != current.errorMessage ||
          previous.successMessage != current.successMessage ||
          previous.resumedSale != current.resumedSale,
      listener: (context, state) {
        if (state.errorMessage?.isNotEmpty == true) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.errorMessage!)),
          );
        }

        if (state.successMessage?.isNotEmpty == true) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.successMessage!),
              backgroundColor: colors.primary,
            ),
          );
        }

        if (state.resumedSale != null &&
            state.resumedSale!.id == widget.heldSaleId) {
          Navigator.of(context).pop(state.resumedSale);
        }
      },
      builder: (context, state) {
        final sale = state.selectedSale;
        final items = state.items;

        if (state.isActionLoading && sale == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('تفاصيل الفاتورة')),
            body: const Center(child: CircularProgressIndicator()),
          );
        }

        if (sale == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('تفاصيل الفاتورة')),
            body: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.receipt_long_outlined, size: 56),
                  const SizedBox(height: 12),
                  const Text('تعذّر تحميل بيانات الفاتورة'),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: () {
                      context.read<PosHeldSalesBloc>().add(
                            PosHeldSalesEvent.getDetails(
                              heldSaleId: widget.heldSaleId,
                            ),
                          );
                    },
                    icon: const Icon(Icons.refresh_rounded),
                    label: const Text('إعادة المحاولة'),
                  ),
                ],
              ),
            ),
          );
        }

        final isHeld = sale.status == 'held';
        final isCancelled = sale.status == 'cancelled';

        return Scaffold(
          appBar: AppBar(
            title: const Text('تفاصيل الفاتورة المعلّقة'),
            actions: [
              IconButton(
                tooltip: 'تحديث',
                onPressed: () {
                  context.read<PosHeldSalesBloc>().add(
                        PosHeldSalesEvent.getDetails(
                          heldSaleId: widget.heldSaleId,
                        ),
                      );
                },
                icon: const Icon(Icons.refresh_rounded),
              ),
            ],
          ),
          body: state.isItemsLoading
              ? const Center(child: CircularProgressIndicator())
              : RefreshIndicator(
                  onRefresh: () async {
                    context.read<PosHeldSalesBloc>().add(
                          PosHeldSalesEvent.getDetails(
                            heldSaleId: widget.heldSaleId,
                          ),
                        );
                  },
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                    children: [
                      _buildSaleHeader(context, sale),
                      const SizedBox(height: 14),
                      _buildCustomerCard(context, sale),
                      const SizedBox(height: 14),
                      _buildItemsCard(context, items),
                      const SizedBox(height: 14),
                      _buildTotalsCard(context, sale),
                      if (sale.notes?.isNotEmpty == true) ...[
                        const SizedBox(height: 14),
                        _buildNotesCard(context, sale.notes!),
                      ],
                      const SizedBox(height: 20),
                      if (state.isActionLoading)
                        const Center(child: CircularProgressIndicator())
                      else ...[
                        if (isHeld) ...[
                          SizedBox(
                            height: 50,
                            child: FilledButton.icon(
                              onPressed: _resumeSale,
                              icon: const Icon(Icons.play_arrow_rounded),
                              label: const Text('استئناف الفاتورة'),
                            ),
                          ),
                          const SizedBox(height: 10),
                          SizedBox(
                            height: 48,
                            child: OutlinedButton.icon(
                              onPressed: _cancelSale,
                              icon: const Icon(Icons.cancel_outlined),
                              label: const Text('إلغاء الفاتورة'),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: colors.error,
                                side: BorderSide(color: colors.error),
                              ),
                            ),
                          ),
                        ],
                        if (isCancelled)
                          SizedBox(
                            height: 48,
                            child: FilledButton.icon(
                              onPressed: _deleteSale,
                              icon: const Icon(Icons.delete_forever_rounded),
                              label: const Text('حذف الفاتورة نهائياً'),
                              style: FilledButton.styleFrom(
                                backgroundColor: colors.error,
                                foregroundColor: colors.onError,
                              ),
                            ),
                          ),
                        if (sale.status == 'resumed')
                          Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: colors.primaryContainer,
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Text(
                              'تم استئناف هذه الفاتورة مسبقاً.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: colors.onPrimaryContainer,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                      ],
                    ],
                  ),
                ),
        );
      },
    );
  }

  Widget _buildSaleHeader(BuildContext context, PosHeldSale sale) {
    final colors = Theme.of(context).colorScheme;

    final status = switch (sale.status) {
      'held' => 'معلّقة',
      'resumed' => 'مستأنفة',
      'cancelled' => 'ملغاة',
      _ => sale.status,
    };

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            Icon(
              Icons.receipt_long_rounded,
              size: 42,
              color: colors.primary,
            ),
            const SizedBox(height: 8),
            Text(
              sale.heldNumber,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            if (sale.title?.isNotEmpty == true) ...[
              const SizedBox(height: 4),
              Text(sale.title!),
            ],
            const SizedBox(height: 12),
            Chip(
              label: Text(status),
              backgroundColor: colors.primaryContainer,
              labelStyle: TextStyle(
                color: colors.onPrimaryContainer,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              'تاريخ التعليق: ${DateFormat('yyyy/MM/dd - hh:mm a', 'ar').format(sale.heldAt)}',
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCustomerCard(BuildContext context, PosHeldSale sale) {
    return _SectionCard(
      title: 'بيانات العميل',
      icon: Icons.person_outline_rounded,
      child: Column(
        children: [
          _InfoRow(
            label: 'اسم العميل',
            value: sale.customerName?.isNotEmpty == true
                ? sale.customerName!
                : 'عميل نقدي',
          ),
          if (sale.customerPhone?.isNotEmpty == true)
            _InfoRow(
              label: 'رقم الهاتف',
              value: sale.customerPhone!,
            ),
          _InfoRow(
            label: 'رقم نقطة البيع',
            value: sale.terminalId.toString(),
          ),
          _InfoRow(
            label: 'رقم الصندوق',
            value: sale.registerId.toString(),
          ),
        ],
      ),
    );
  }

  Widget _buildItemsCard(
    BuildContext context,
    List<PosHeldSaleItem> items,
  ) {
    return _SectionCard(
      title: 'أصناف الفاتورة (${items.length})',
      icon: Icons.shopping_basket_outlined,
      child: items.isEmpty
          ? const Padding(
              padding: EdgeInsets.all(16),
              child: Center(child: Text('لا توجد أصناف في هذه الفاتورة')),
            )
          : Column(
              children: [
                for (var i = 0; i < items.length; i++) ...[
                  _HeldSaleItemTile(item: items[i]),
                  if (i != items.length - 1)
                    const Divider(height: 18),
                ],
              ],
            ),
    );
  }

  Widget _buildTotalsCard(BuildContext context, PosHeldSale sale) {
    final colors = Theme.of(context).colorScheme;

    return _SectionCard(
      title: 'ملخص الفاتورة',
      icon: Icons.calculate_outlined,
      child: Column(
        children: [
          _InfoRow(
            label: 'الإجمالي قبل الخصم والضريبة',
            value: _money(sale.subtotal),
          ),
          _InfoRow(
            label: 'الخصم',
            value: _money(sale.discountAmount),
          ),
          _InfoRow(
            label: 'الضريبة',
            value: _money(sale.taxAmount),
          ),
          const Divider(height: 20),
          Row(
            children: [
              const Expanded(
                child: Text(
                  'الإجمالي النهائي',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
              ),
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
    );
  }

  Widget _buildNotesCard(BuildContext context, String notes) {
    return _SectionCard(
      title: 'ملاحظات',
      icon: Icons.notes_rounded,
      child: Text(notes),
    );
  }
}

class _HeldSaleItemTile extends StatelessWidget {
  final PosHeldSaleItem item;

  const _HeldSaleItemTile({required this.item});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: colors.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(11),
            ),
            child: Icon(
              Icons.inventory_2_outlined,
              color: colors.primary,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.productName,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  '${item.quantity} ${item.unitName} × ${item.unitPrice.toStringAsFixed(2)}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                ),
                if (item.discountAmount > 0)
                  Text(
                    'الخصم: ${item.discountAmount.toStringAsFixed(2)} د.ل',
                    style: TextStyle(
                      color: colors.error,
                      fontSize: 11,
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            '${item.total.toStringAsFixed(2)} د.ل',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget child;

  const _SectionCard({
    required this.title,
    required this.icon,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(icon, color: colors.primary, size: 20),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            child,
          ],
        ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(color: colors.onSurfaceVariant),
            ),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}
