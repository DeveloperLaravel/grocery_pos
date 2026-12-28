import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../purchase_orders/domain/entities/purchase_item.dart';
import '../../../purchase_orders/domain/entities/purchase_order.dart';
import '../../../purchase_orders/presentation/bloc/purchase_order_bloc.dart';
import '../../../purchase_orders/presentation/bloc/purchase_order_event.dart';
import '../../../purchase_orders/presentation/bloc/purchase_order_state.dart';
import '../../domain/entities/purchase_receipt.dart';
import '../../domain/entities/purchase_receipt_item.dart';
import '../bloc/purchase_receipt_bloc.dart';
import '../bloc/purchase_receipt_event.dart';
import '../bloc/purchase_receipt_state.dart';

class PurchaseReceiptPage extends StatefulWidget {
  final int purchaseOrderId;

  const PurchaseReceiptPage({
    super.key,
    required this.purchaseOrderId,
  });

  @override
  State<PurchaseReceiptPage> createState() => _PurchaseReceiptPageState();
}

class _PurchaseReceiptPageState extends State<PurchaseReceiptPage> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      context.read<PurchaseOrderBloc>().add(
            PurchaseOrderEvent.getByIdRequested(
              id: widget.purchaseOrderId,
            ),
          );
      context.read<PurchaseOrderBloc>().add(
            PurchaseOrderEvent.watchItemsRequested(
              orderId: widget.purchaseOrderId,
            ),
          );
      context.read<PurchaseReceiptBloc>().add(
            PurchaseReceiptEvent.watchByPurchaseOrder(
              purchaseOrderId: widget.purchaseOrderId,
            ),
          );
    });
  }

  Future<void> _createReceipt({
    required List<PurchaseItem> purchaseItems,
    required List<PurchaseReceipt> receipts,
  }) async {
    final draft = await showDialog<_ReceiptDraftInput>(
      context: context,
      builder: (_) => _CreateReceiptDialog(
        items: purchaseItems,
        receipts: receipts,
      ),
    );

    if (draft == null || !mounted) return;

    final now = DateTime.now();
    final items = draft.items
        .map(
          (item) => PurchaseReceiptItem(
            id: 0,
            purchaseReceiptId: 0,
            purchaseItemId: item.purchaseItemId,
            quantity: item.quantity,
            rejectedQuantity: item.rejectedQuantity,
          ),
        )
        .toList();

    context.read<PurchaseReceiptBloc>().add(
          PurchaseReceiptEvent.create(
            receipt: PurchaseReceipt(
              id: 0,
              purchaseOrderId: widget.purchaseOrderId,
              receiptNumber: draft.receiptNumber,
              receivedAt: now,
              status: 'draft',
              notes: draft.notes,
              createdAt: now,
              updatedAt: now,
              items: items,
            ),
            items: items,
          ),
        );
  }

  Future<void> _confirmReceipt(PurchaseReceipt receipt) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('تأكيد سند الاستلام'),
        content: Text(
          'سيتم إضافة الكميات المقبولة في السند '
          '${receipt.receiptNumber} إلى المخزون. هل تريد المتابعة؟',
        ),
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

    if (confirmed == true && mounted) {
      context.read<PurchaseReceiptBloc>().add(
            PurchaseReceiptEvent.confirm(receiptId: receipt.id),
          );
    }
  }

  void _showMessage(String message, {required bool isError}) {
    final colors = Theme.of(context).colorScheme;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError ? colors.error : colors.primary,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PurchaseReceiptBloc, PurchaseReceiptState>(
      listenWhen: (previous, current) =>
          previous.successMessage != current.successMessage ||
          previous.errorMessage != current.errorMessage,
      listener: (context, state) {
        if (state.successMessage != null) {
          _showMessage(state.successMessage!, isError: false);
        }
        if (state.errorMessage != null) {
          _showMessage(state.errorMessage!, isError: true);
        }
        context.read<PurchaseReceiptBloc>().add(
              const PurchaseReceiptEvent.clearMessages(),
            );
      },
      builder: (context, receiptState) {
        return BlocBuilder<PurchaseOrderBloc, PurchaseOrderState>(
          builder: (context, orderState) {
            final order = orderState.selectedOrder;

            return Scaffold(
              appBar: AppBar(
                title: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('سندات الاستلام'),
                    if (order != null)
                      Text(
                        order.invoiceNumber,
                        style: Theme.of(context).textTheme.labelMedium,
                      ),
                  ],
                ),
                actions: [
                  IconButton(
                    tooltip: 'تحديث',
                    onPressed: () {
                      context.read<PurchaseReceiptBloc>().add(
                            PurchaseReceiptEvent.loadByPurchaseOrder(
                              purchaseOrderId: widget.purchaseOrderId,
                            ),
                          );
                    },
                    icon: const Icon(Icons.refresh),
                  ),
                ],
              ),
              floatingActionButton: orderState.items.isEmpty
                  ? null
                  : FloatingActionButton.extended(
                      heroTag: 'purchase-receipts-add',
                      onPressed: receiptState.isSubmitting
                          ? null
                          : () => _createReceipt(
                                purchaseItems: orderState.items,
                                receipts: receiptState.receipts,
                              ),
                      icon: const Icon(Icons.add),
                      label: const Text('إنشاء سند'),
                    ),
              body: _buildBody(
                orderState: orderState,
                receiptState: receiptState,
              ),
            );
          },
        );
      },
    );
  }

  Widget _buildBody({
    required PurchaseOrderState orderState,
    required PurchaseReceiptState receiptState,
  }) {
    final order = orderState.selectedOrder;

    if (order == null && orderState.status == PurchaseOrderStatusView.loading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (order == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            orderState.errorMessage ?? 'تعذر تحميل أمر الشراء.',
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    if (!receiptState.isLoaded && receiptState.isWatching) {
      return const Center(child: CircularProgressIndicator());
    }

    if (orderState.items.isEmpty &&
        orderState.status == PurchaseOrderStatusView.loading) {
      return const Center(child: CircularProgressIndicator());
    }

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        _OrderSummaryCard(order: order),
        const SizedBox(height: 20),
        Row(
          children: [
            Expanded(
              child: Text(
                'سندات الاستلام',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
            Text('${receiptState.receipts.length}'),
          ],
        ),
        const SizedBox(height: 12),
        if (receiptState.receipts.isEmpty)
          const _EmptyReceipts()
        else
          ...receiptState.receipts.map(
            (receipt) => _ReceiptCard(
              receipt: receipt,
              isSubmitting: receiptState.isSubmitting,
              onConfirm: () => _confirmReceipt(receipt),
            ),
          ),
        if (orderState.items.isEmpty)
          const Padding(
            padding: EdgeInsets.only(top: 16),
            child: Text(
              'أضف أصنافاً إلى أمر الشراء قبل إنشاء سند استلام.',
              textAlign: TextAlign.center,
            ),
          ),
      ],
    );
  }
}

class _OrderSummaryCard extends StatelessWidget {
  final PurchaseOrder order;

  const _OrderSummaryCard({required this.order});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [
            Icon(Icons.shopping_bag_outlined, color: colors.primary),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'أمر الشراء ${order.invoiceNumber}',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'المورد رقم ${order.supplierId} • '
                    'إجمالي الأمر ${order.total.toStringAsFixed(2)}',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: colors.onSurfaceVariant,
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
}

class _ReceiptCard extends StatelessWidget {
  final PurchaseReceipt receipt;
  final bool isSubmitting;
  final VoidCallback onConfirm;

  const _ReceiptCard({
    required this.receipt,
    required this.isSubmitting,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      clipBehavior: Clip.antiAlias,
      child: ExpansionTile(
        leading: Icon(Icons.receipt_long_outlined, color: colors.primary),
        title: Text(
          receipt.receiptNumber,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
        subtitle: Text(
          '${_formatDate(receipt.receivedAt)} • '
          '${receipt.itemsCount} أصناف • '
          'المقبول ${receipt.totalAcceptedQuantity.toStringAsFixed(2)}',
        ),
        childrenPadding: const EdgeInsetsDirectional.fromSTEB(16, 0, 16, 12),
        children: [
          for (final item in receipt.items)
            ListTile(
              dense: true,
              contentPadding: EdgeInsets.zero,
              title: Text('صنف أمر الشراء رقم ${item.purchaseItemId}'),
              subtitle: Text(
                'المستلم ${item.quantity.toStringAsFixed(2)} • '
                'المرفوض ${item.rejectedQuantity.toStringAsFixed(2)}',
              ),
            ),
          Row(
            children: [
              Chip(
                label: Text(_statusLabel(receipt.status)),
                backgroundColor: receipt.isConfirmed
                    ? colors.tertiaryContainer
                    : colors.surfaceContainerHighest,
              ),
              const Spacer(),
              if (receipt.isDraft)
                FilledButton.tonalIcon(
                  onPressed: isSubmitting ? null : onConfirm,
                  icon: const Icon(Icons.check),
                  label: const Text('تأكيد وإضافة للمخزون'),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _EmptyReceipts extends StatelessWidget {
  const _EmptyReceipts();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 48),
      child: Column(
        children: [
          Icon(
            Icons.receipt_long_outlined,
            size: 48,
            color: colors.onSurfaceVariant,
          ),
          const SizedBox(height: 12),
          const Text('لا توجد سندات استلام لهذا الأمر بعد.'),
        ],
      ),
    );
  }
}

class _CreateReceiptDialog extends StatefulWidget {
  final List<PurchaseItem> items;
  final List<PurchaseReceipt> receipts;

  const _CreateReceiptDialog({
    required this.items,
    required this.receipts,
  });

  @override
  State<_CreateReceiptDialog> createState() => _CreateReceiptDialogState();
}

class _CreateReceiptDialogState extends State<_CreateReceiptDialog> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _receiptNumberController;
  late final TextEditingController _notesController;
  late final Map<int, TextEditingController> _quantityControllers;
  late final Map<int, TextEditingController> _rejectedControllers;
  String? _itemsError;

  @override
  void initState() {
    super.initState();
    _receiptNumberController = TextEditingController(
      text: 'REC-${DateTime.now().millisecondsSinceEpoch}',
    );
    _notesController = TextEditingController();
    _quantityControllers = {
      for (final item in widget.items)
        item.id: TextEditingController(
          text: _remainingQuantity(item).toString(),
        ),
    };
    _rejectedControllers = {
      for (final item in widget.items)
        item.id: TextEditingController(text: '0'),
    };
  }

  @override
  void dispose() {
    _receiptNumberController.dispose();
    _notesController.dispose();
    for (final controller in _quantityControllers.values) {
      controller.dispose();
    }
    for (final controller in _rejectedControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  void _submit() {
    setState(() {
      _itemsError = null;
    });

    if (!_formKey.currentState!.validate()) return;

    final items = <_ReceiptItemInput>[];

    for (final item in widget.items) {
      final quantity = double.parse(_quantityControllers[item.id]!.text.trim());
      final rejectedQuantity =
          double.parse(_rejectedControllers[item.id]!.text.trim());

      if (rejectedQuantity > quantity) {
        setState(() {
          _itemsError = 'الكمية المرفوضة لا يمكن أن تتجاوز الكمية المستلمة.';
        });
        return;
      }

      if (quantity == 0) continue;

      if (quantity > _remainingQuantity(item)) {
        setState(() {
          _itemsError = 'الكمية المستلمة تتجاوز الكمية المتبقية في أمر الشراء.';
        });
        return;
      }

      items.add(
        _ReceiptItemInput(
          purchaseItemId: item.id,
          quantity: quantity,
          rejectedQuantity: rejectedQuantity,
        ),
      );
    }

    if (items.isEmpty) {
      setState(() {
        _itemsError = 'أدخل كمية مستلمة لصنف واحد على الأقل.';
      });
      return;
    }

    Navigator.pop(
      context,
      _ReceiptDraftInput(
        receiptNumber: _receiptNumberController.text.trim(),
        notes: _notesController.text.trim().isEmpty
            ? null
            : _notesController.text.trim(),
        items: items,
      ),
    );
  }

  String? _validateQuantity(String? value) {
    final quantity = double.tryParse(value?.trim() ?? '');
    if (quantity == null || !quantity.isFinite || quantity < 0) {
      return 'أدخل كمية صحيحة غير سالبة.';
    }
    return null;
  }

  double _remainingQuantity(PurchaseItem purchaseItem) {
    final alreadyReceived = widget.receipts
        .where((receipt) => !receipt.isCancelled)
        .expand((receipt) => receipt.items)
        .where((item) => item.purchaseItemId == purchaseItem.id)
        .fold<double>(0, (total, item) => total + item.acceptedQuantity);

    return (purchaseItem.quantity - alreadyReceived)
        .clamp(0.0, double.infinity)
        .toDouble();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('إنشاء سند استلام'),
      content: SizedBox(
        width: 520,
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: _receiptNumberController,
                  decoration: const InputDecoration(
                    labelText: 'رقم السند',
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) => value == null || value.trim().isEmpty
                      ? 'رقم السند مطلوب.'
                      : null,
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: _notesController,
                  decoration: const InputDecoration(
                    labelText: 'ملاحظات',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 2,
                ),
                const SizedBox(height: 16),
                for (final item in widget.items)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${item.productName} (${item.unitName})',
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                        Text(
                          'المتبقي من أمر الشراء: '
                          '${_remainingQuantity(item).toStringAsFixed(2)}',
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: TextFormField(
                                controller: _quantityControllers[item.id],
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                  decimal: true,
                                ),
                                decoration: const InputDecoration(
                                  labelText: 'المستلم',
                                  border: OutlineInputBorder(),
                                ),
                                validator: _validateQuantity,
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              child: TextFormField(
                                controller: _rejectedControllers[item.id],
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                  decimal: true,
                                ),
                                decoration: const InputDecoration(
                                  labelText: 'المرفوض',
                                  border: OutlineInputBorder(),
                                ),
                                validator: _validateQuantity,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                if (_itemsError != null)
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Text(
                      _itemsError!,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('إلغاء'),
        ),
        FilledButton(
          onPressed: _submit,
          child: const Text('إنشاء'),
        ),
      ],
    );
  }
}

class _ReceiptDraftInput {
  final String receiptNumber;
  final String? notes;
  final List<_ReceiptItemInput> items;

  const _ReceiptDraftInput({
    required this.receiptNumber,
    required this.notes,
    required this.items,
  });
}

class _ReceiptItemInput {
  final int purchaseItemId;
  final double quantity;
  final double rejectedQuantity;

  const _ReceiptItemInput({
    required this.purchaseItemId,
    required this.quantity,
    required this.rejectedQuantity,
  });
}

String _statusLabel(String status) {
  switch (status) {
    case 'confirmed':
      return 'مؤكد';
    case 'cancelled':
      return 'ملغي';
    default:
      return 'مسودة';
  }
}

String _formatDate(DateTime date) {
  final local = date.toLocal();
  final month = local.month.toString().padLeft(2, '0');
  final day = local.day.toString().padLeft(2, '0');
  final hour = local.hour.toString().padLeft(2, '0');
  final minute = local.minute.toString().padLeft(2, '0');
  return '${local.year}/$month/$day $hour:$minute';
}
