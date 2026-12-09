
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/purchase_payment.dart';
import '../../presentation/bloc/purchase_payment_bloc.dart';
import '../../presentation/bloc/purchase_payment_event.dart';
import '../bloc/purchase_payment_state.dart';

class PurchasePaymentPage extends StatelessWidget {
  final int orderId;

  const PurchasePaymentPage({
    super.key,
    required this.orderId,
  });

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<PurchasePaymentBloc, PurchasePaymentState>(
      listener: (context, state) {
        state.maybeWhen(
          loaded: (
            payments,
            selectedPayment,
            totalPaid,
            paymentCount,
            activeOrderId,
            isSaving,
            isDeleting,
            errorMessage,
            successMessage,
          ) {
            if (errorMessage != null) {
              _showMessage(context, errorMessage, isError: true);
              context.read<PurchasePaymentBloc>().add(
                    const PurchasePaymentEvent.clearMessages(),
                  );
            }

            if (successMessage != null) {
              _showMessage(context, successMessage);
              context.read<PurchasePaymentBloc>().add(
                    const PurchasePaymentEvent.clearMessages(),
                  );
            }
          },
          orElse: () {},
        );
      },
      builder: (context, state) {
        return Scaffold(
          appBar: AppBar(
            title: const Text('دفعات المشتريات'),
            actions: [
              IconButton(
                tooltip: 'تحديث',
                onPressed: () {
                  context.read<PurchasePaymentBloc>().add(
                        const PurchasePaymentEvent.refresh(),
                      );
                },
                icon: const Icon(Icons.refresh_rounded),
              ),
              const SizedBox(width: 8),
            ],
          ),
          floatingActionButton: FloatingActionButton.extended(
            heroTag: 'purchase-payments-add',
            onPressed: () => _openPaymentForm(context),
            icon: const Icon(Icons.add_rounded),
            label: const Text('إضافة دفعة'),
          ),
          body: SafeArea(
            child: state.when(
              initial: () => const Center(
                child: CircularProgressIndicator(),
              ),
              loading: () => const Center(
                child: CircularProgressIndicator(),
              ),
              error: (message) => _ErrorView(
                message: message,
                onRetry: () => _watch(context),
              ),
              loaded: (
                payments,
                selectedPayment,
                totalPaid,
                paymentCount,
                activeOrderId,
                isSaving,
                isDeleting,
                errorMessage,
                successMessage,
              ) {
                return _buildContent(
                  context,
                  payments: payments,
                  totalPaid: totalPaid,
                  paymentCount: paymentCount,
                  isSaving: isSaving,
                  isDeleting: isDeleting,
                );
              },
            ),
          ),
        );
      },
    );
  }

  Widget _buildContent(
    BuildContext context, {
    required List<PurchasePayment> payments,
    required double totalPaid,
    required int paymentCount,
    required bool isSaving,
    required bool isDeleting,
  }) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<PurchasePaymentBloc>().add(
              const PurchasePaymentEvent.refresh(),
            );
        await Future.delayed(const Duration(milliseconds: 400));
      },
      child: CustomScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        slivers: [
          SliverPadding(
            padding: const EdgeInsets.all(16),
            sliver: SliverToBoxAdapter(
              child: _StatisticsSection(
                totalPaid: totalPaid,
                paymentCount: paymentCount,
              ),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsetsDirectional.fromSTEB(
              16,
              8,
              16,
              100,
            ),
            sliver: payments.isEmpty
                ? SliverFillRemaining(
                    hasScrollBody: false,
                    child: _EmptyState(
                      onAdd: () => _openPaymentForm(context),
                    ),
                  )
                : SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final payment = payments[index];

                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: _PaymentCard(
                            payment: payment,
                            onEdit: () => _openPaymentForm(
                              context,
                              payment: payment,
                            ),
                            onDelete: () => _deletePayment(
                              context,
                              payment,
                            ),
                            isDeleting: isDeleting,
                          ),
                        );
                      },
                      childCount: payments.length,
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  void _watch(BuildContext context) {
    context.read<PurchasePaymentBloc>().add(
          PurchasePaymentEvent.watchByOrder(orderId: orderId),
        );
  }

  void _openPaymentForm(
    BuildContext context, {
    PurchasePayment? payment,
  }) async {
    final result = await showDialog<PurchasePayment>(
      context: context,
      barrierDismissible: false,
      builder: (_) => _PaymentFormDialog(
        orderId: orderId,
        payment: payment,
      ),
    );

    if (result == null || !context.mounted) return;

    final bloc = context.read<PurchasePaymentBloc>();

    if (payment == null) {
      bloc.add(PurchasePaymentEvent.create(payment: result));
    } else {
      bloc.add(PurchasePaymentEvent.update(payment: result));
    }
  }

  Future<void> _deletePayment(
    BuildContext context,
    PurchasePayment payment,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(
          Icons.delete_outline_rounded,
          color: Colors.red,
          size: 35,
        ),
        title: const Text('حذف الدفعة'),
        content: Text(
          'هل أنت متأكد من حذف الدفعة رقم ${payment.paymentNumber}؟',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Colors.red,
            ),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('حذف'),
          ),
        ],
      ),
    );

    if (confirmed == true && context.mounted) {
      context.read<PurchasePaymentBloc>().add(
            PurchasePaymentEvent.delete(id: payment.id),
          );
    }
  }

  void _showMessage(
    BuildContext context,
    String message, {
    bool isError = false,
  }) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: isError
              ? Theme.of(context).colorScheme.error
              : const Color(0xFF087F5B),
        ),
      );
  }
}

// ======================================================
// Statistics
// ======================================================

class _StatisticsSection extends StatelessWidget {
  final double totalPaid;
  final int paymentCount;

  const _StatisticsSection({
    required this.totalPaid,
    required this.paymentCount,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        // final compact = constraints.maxWidth < 420;

        final paidCard = _StatisticCard(
          title: 'إجمالي المدفوع',
          value: _money(totalPaid),
          icon: Icons.account_balance_wallet_rounded,
          color: const Color(0xFF087F5B),
        );

        final countCard = _StatisticCard(
          title: 'عدد الدفعات',
          value: paymentCount.toString(),
          icon: Icons.receipt_long_rounded,
          color: const Color(0xFFD6A84F),
        );

        return Column(
          children: [
            Row(
              children: [
                Expanded(child: paidCard),
                const SizedBox(width: 12),
                Expanded(child: countCard),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: colors.primaryContainer.withValues(alpha: 0.45),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.info_outline_rounded,
                    color: colors.primary,
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'هذه الدفعات مرتبطة بأمر الشراء رقم $paymentCount',
                      style: TextStyle(
                        color: colors.onSurface,
                        fontSize: 12,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _StatisticCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _StatisticCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: colors.outlineVariant.withValues(alpha: 0.6),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color),
          ),
          const SizedBox(height: 14),
          Text(
            title,
            style: TextStyle(
              color: colors.onSurfaceVariant,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 6),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: Text(
              value,
              style: TextStyle(
                color: colors.onSurface,
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ======================================================
// Payment Card
// ======================================================

class _PaymentCard extends StatelessWidget {
  final PurchasePayment payment;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final bool isDeleting;

  const _PaymentCard({
    required this.payment,
    required this.onEdit,
    required this.onDelete,
    required this.isDeleting,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: colors.primaryContainer,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    _paymentIcon(payment.paymentMethod),
                    color: colors.primary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        payment.paymentNumber,
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _paymentMethodName(payment.paymentMethod),
                        style: TextStyle(
                          color: colors.onSurfaceVariant,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                Text(
                  _money(payment.amount),
                  style: TextStyle(
                    color: colors.primary,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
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
                  Icons.calendar_today_outlined,
                  size: 15,
                  color: colors.onSurfaceVariant,
                ),
                const SizedBox(width: 7),
                Text(
                  _date(payment.paymentDate),
                  style: TextStyle(
                    fontSize: 12,
                    color: colors.onSurfaceVariant,
                  ),
                ),
                const Spacer(),
                if (payment.referenceNumber?.isNotEmpty == true)
                  Flexible(
                    child: Text(
                      'المرجع: ${payment.referenceNumber}',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 11,
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ),
              ],
            ),

            if (payment.notes?.isNotEmpty == true) ...[
              const SizedBox(height: 10),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  payment.notes!,
                  style: TextStyle(
                    color: colors.onSurfaceVariant,
                    fontSize: 12,
                  ),
                ),
              ),
            ],

            const SizedBox(height: 12),

            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton.icon(
                  onPressed: onEdit,
                  icon: const Icon(Icons.edit_outlined, size: 17),
                  label: const Text('تعديل'),
                ),
                const SizedBox(width: 8),
                TextButton.icon(
                  onPressed: isDeleting ? null : onDelete,
                  style: TextButton.styleFrom(
                    foregroundColor: colors.error,
                  ),
                  icon: const Icon(Icons.delete_outline, size: 17),
                  label: const Text('حذف'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

// ======================================================
// Payment Form Dialog
// ======================================================

class _PaymentFormDialog extends StatefulWidget {
  final int orderId;
  final PurchasePayment? payment;

  const _PaymentFormDialog({
    required this.orderId,
    this.payment,
  });

  @override
  State<_PaymentFormDialog> createState() =>
      _PaymentFormDialogState();
}

class _PaymentFormDialogState extends State<_PaymentFormDialog> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _numberController;
  late final TextEditingController _amountController;
  late final TextEditingController _referenceController;
  late final TextEditingController _notesController;

  late DateTime _paymentDate;
  late String _paymentMethod;

  bool get isEditing => widget.payment != null;

  static const _methods = {
    'cash': 'نقدي',
    'bank_transfer': 'تحويل مصرفي',
    'cheque': 'شيك',
    'card': 'بطاقة مصرفية',
  };

  @override
  void initState() {
    super.initState();

    final payment = widget.payment;

    _numberController = TextEditingController(
      text: payment?.paymentNumber ?? '',
    );

    _amountController = TextEditingController(
      text: payment?.amount.toString() ?? '',
    );

    _referenceController = TextEditingController(
      text: payment?.referenceNumber ?? '',
    );

    _notesController = TextEditingController(
      text: payment?.notes ?? '',
    );

    _paymentDate = payment?.paymentDate ?? DateTime.now();

    _paymentMethod = payment?.paymentMethod ?? 'cash';
  }

  @override
  void dispose() {
    _numberController.dispose();
    _amountController.dispose();
    _referenceController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Dialog(
      insetPadding: const EdgeInsets.all(16),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 500),
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(22),
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    Icon(
                      isEditing
                          ? Icons.edit_note_rounded
                          : Icons.add_card_rounded,
                      color: colors.primary,
                      size: 28,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        isEditing ? 'تعديل الدفعة' : 'إضافة دفعة جديدة',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.close_rounded),
                    ),
                  ],
                ),

                const SizedBox(height: 22),

                TextFormField(
                  controller: _numberController,
                  decoration: const InputDecoration(
                    labelText: 'رقم الدفعة',
                    prefixIcon: Icon(Icons.numbers_rounded),
                    hintText: 'مثال: PAY-000001',
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'رقم الدفعة مطلوب';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 16),

                TextFormField(
                  controller: _amountController,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'مبلغ الدفعة',
                    prefixIcon: Icon(Icons.payments_outlined),
                    suffixText: 'د.ل',
                  ),
                  validator: (value) {
                    final amount = double.tryParse(
                      value?.trim() ?? '',
                    );

                    if (amount == null ||
                        !amount.isFinite ||
                        amount <= 0) {
                      return 'أدخل مبلغاً صحيحاً أكبر من صفر';
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 16),

                DropdownButtonFormField<String>(
                  initialValue: _paymentMethod,
                  decoration: const InputDecoration(
                    labelText: 'طريقة الدفع',
                    prefixIcon: Icon(Icons.account_balance_rounded),
                  ),
                  items: _methods.entries.map((entry) {
                    return DropdownMenuItem(
                      value: entry.key,
                      child: Text(entry.value),
                    );
                  }).toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _paymentMethod = value);
                    }
                  },
                ),

                const SizedBox(height: 16),

                InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: _selectDate,
                  child: InputDecorator(
                    decoration: const InputDecoration(
                      labelText: 'تاريخ الدفع',
                      prefixIcon: Icon(Icons.calendar_month_rounded),
                    ),
                    child: Text(_date(_paymentDate)),
                  ),
                ),

                const SizedBox(height: 16),

                TextFormField(
                  controller: _referenceController,
                  decoration: const InputDecoration(
                    labelText: 'رقم المرجع (اختياري)',
                    prefixIcon: Icon(Icons.tag_rounded),
                  ),
                ),

                const SizedBox(height: 16),

                TextFormField(
                  controller: _notesController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    labelText: 'ملاحظات',
                    alignLabelWithHint: true,
                    prefixIcon: Icon(Icons.notes_rounded),
                  ),
                ),

                const SizedBox(height: 24),

                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () => Navigator.pop(context),
                        child: const Text('إلغاء'),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: _submit,
                        icon: const Icon(Icons.save_rounded),
                        label: Text(
                          isEditing ? 'حفظ التعديلات' : 'حفظ الدفعة',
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
    );
  }

  Future<void> _selectDate() async {
    final date = await showDatePicker(
      context: context,
      initialDate: _paymentDate,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context),
          child: child!,
        );
      },
    );

    if (date != null) {
      setState(() => _paymentDate = date);
    }
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final amount = double.parse(_amountController.text.trim());
    final oldPayment = widget.payment;

    final payment = PurchasePayment(
      id: oldPayment?.id ?? 0,
      purchaseOrderId: widget.orderId,
      paymentNumber: _numberController.text.trim(),
      amount: amount,
      paymentDate: _paymentDate,
      paymentMethod: _paymentMethod,
      referenceNumber: _referenceController.text.trim().isEmpty
          ? null
          : _referenceController.text.trim(),
      notes: _notesController.text.trim().isEmpty
          ? null
          : _notesController.text.trim(),
      createdAt: oldPayment?.createdAt ?? DateTime.now(),
      updatedAt: DateTime.now(),
    );

    Navigator.pop(context, payment);
  }
}

// ======================================================
// Empty State
// ======================================================

class _EmptyState extends StatelessWidget {
  final VoidCallback onAdd;

  const _EmptyState({required this.onAdd});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 90,
            height: 90,
            decoration: BoxDecoration(
              color: colors.primaryContainer,
              borderRadius: BorderRadius.circular(28),
            ),
            child: Icon(
              Icons.payments_outlined,
              size: 42,
              color: colors.primary,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'لا توجد دفعات حتى الآن',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'ابدأ بتسجيل أول دفعة لأمر الشراء',
            style: TextStyle(
              color: colors.onSurfaceVariant,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: onAdd,
            icon: const Icon(Icons.add_rounded),
            label: const Text('إضافة أول دفعة'),
          ),
        ],
      ),
    );
  }
}

// ======================================================
// Error State
// ======================================================

class _ErrorView extends StatelessWidget {
  final String message;
  final VoidCallback onRetry;

  const _ErrorView({
    required this.message,
    required this.onRetry,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.error_outline_rounded,
              color: Colors.red,
              size: 48,
            ),
            const SizedBox(height: 16),
            Text(message, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('إعادة المحاولة'),
            ),
          ],
        ),
      ),
    );
  }
}

// ======================================================
// Helpers
// ======================================================

String _money(double amount) {
  return '${amount.toStringAsFixed(2)} د.ل';
}

String _date(DateTime date) {
  return '${date.year}/${date.month.toString().padLeft(2, '0')}/${date.day.toString().padLeft(2, '0')}';
}

String _paymentMethodName(String method) {
  switch (method) {
    case 'cash':
      return 'نقدي';
    case 'bank_transfer':
      return 'تحويل مصرفي';
    case 'cheque':
      return 'شيك';
    case 'card':
      return 'بطاقة مصرفية';
    default:
      return method;
  }
}

IconData _paymentIcon(String method) {
  switch (method) {
    case 'cash':
      return Icons.money_rounded;
    case 'bank_transfer':
      return Icons.account_balance_rounded;
    case 'cheque':
      return Icons.receipt_long_rounded;
    case 'card':
      return Icons.credit_card_rounded;
    default:
      return Icons.payments_rounded;
  }
}
