import '../../../../../app/theme/app_colors.dart';
import '../../domain/entities/payment_method_input.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../app/di/injection.dart';
import '../../domain/entities/payment_method.dart';
import '../bloc/payment_methods_bloc.dart';
import '../bloc/payment_methods_event.dart';
import '../bloc/payment_methods_state.dart';

part '../widgets/payment_method_form_dialog.dart';

class PaymentMethodsPage extends StatelessWidget {
  const PaymentMethodsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<PaymentMethodsBloc>()
            ..add(const PaymentMethodsEvent.watchAll()),
      child: const _PaymentMethodsView(),
    );
  }
}

class _PaymentMethodsView extends StatefulWidget {
  const _PaymentMethodsView();

  @override
  State<_PaymentMethodsView> createState() => _PaymentMethodsViewState();
}

class _PaymentMethodsViewState extends State<_PaymentMethodsView> {
  final TextEditingController _searchController = TextEditingController();

  String _search = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Theme.of(context).scaffoldBackgroundColor,
        body: BlocConsumer<PaymentMethodsBloc, PaymentMethodsState>(
          listenWhen: (previous, current) =>
              previous.successMessage != current.successMessage ||
              previous.errorMessage != current.errorMessage,
          listener: (context, state) {
            if (state.successMessage != null &&
                state.successMessage!.isNotEmpty) {
              _showMessage(context, state.successMessage!, isError: false);
            }

            if (state.errorMessage != null && state.errorMessage!.isNotEmpty) {
              _showMessage(context, state.errorMessage!, isError: true);
            }
          },
          builder: (context, state) {
            final methods = state.matching(_search, _typeName);
            return SafeArea(
              child: Column(
                children: [
                  _buildHeader(context),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildStatistics(state),
                          const SizedBox(height: 22),
                          _buildSearch(context),
                          const SizedBox(height: 20),
                          _buildSectionHeader(context, methods.length),
                          const SizedBox(height: 12),
                          if (state.isLoading && state.methods.isEmpty)
                            Center(
                              child: Padding(
                                padding: EdgeInsets.all(40),
                                child: CircularProgressIndicator(
                                  color: Theme.of(context).colorScheme.primary,
                                ),
                              ),
                            )
                          else if (methods.isEmpty)
                            _buildEmpty()
                          else
                            ...methods.map(
                              (method) => Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: _buildMethodCard(context, method),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
        floatingActionButton: FloatingActionButton.extended(
          heroTag: 'payment-methods-add',
          onPressed: () => _openForm(context),
          backgroundColor: Theme.of(context).colorScheme.primary,
          foregroundColor: Theme.of(context).colorScheme.onPrimary,
          icon: const Icon(Icons.add),
          label: const Text(
            'إضافة طريقة دفع',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }

  // =========================================================
  // HEADER
  // =========================================================

  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 22, 20, 25),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Theme.of(context).colorScheme.primary,
            Theme.of(context).colorScheme.primary,
          ],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Theme.of(
                context,
              ).colorScheme.onPrimary.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(
              Icons.account_balance_wallet_outlined,
              color: Theme.of(context).colorScheme.onPrimary,
              size: 27,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'طرق الدفع',
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onPrimary,
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'إدارة وسائل الدفع الخاصة بالمتجر',
                  style: TextStyle(
                    color: Theme.of(
                      context,
                    ).colorScheme.onPrimary.withValues(alpha: 0.82),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          IconButton(
            tooltip: 'تحديث',
            onPressed: () {
              context.read<PaymentMethodsBloc>().add(
                const PaymentMethodsEvent.watchAll(),
              );
            },
            icon: Icon(
              Icons.refresh,
              color: Theme.of(context).colorScheme.onPrimary,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // STATISTICS
  // =========================================================

  Widget _buildStatistics(PaymentMethodsState state) {
    final active = state.activeCount;
    final inactive = state.inactiveCount;

    return Row(
      children: [
        Expanded(
          child: _statCard(
            title: 'الإجمالي',
            value: state.methods.length.toString(),
            icon: Icons.account_balance_wallet_outlined,
            color: Theme.of(context).colorScheme.primary,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _statCard(
            title: 'نشطة',
            value: active.toString(),
            icon: Icons.check_circle_outline,
            color: AppColors.success,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _statCard(
            title: 'غير نشطة',
            value: inactive.toString(),
            icon: Icons.pause_circle_outline,
            color: AppColors.warning,
          ),
        ),
      ],
    );
  }

  Widget _statCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 10),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 23),
          const SizedBox(height: 9),
          Text(
            value,
            style: const TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: TextStyle(
              fontSize: 11,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // SEARCH
  // =========================================================

  Widget _buildSearch(BuildContext context) {
    return TextField(
      controller: _searchController,
      onChanged: (value) {
        setState(() => _search = value.trim());
      },
      decoration: InputDecoration(
        hintText: 'ابحث عن طريقة الدفع أو الرمز...',
        prefixIcon: const Icon(Icons.search),
        suffixIcon: _search.isNotEmpty
            ? IconButton(
                onPressed: () {
                  _searchController.clear();
                  setState(() => _search = '');
                },
                icon: const Icon(Icons.close),
              )
            : null,
        filled: true,
        fillColor: Theme.of(context).colorScheme.surface,
        contentPadding: const EdgeInsets.symmetric(vertical: 15),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.outlineVariant,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(
            color: Theme.of(context).colorScheme.outlineVariant,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide(color: Theme.of(context).colorScheme.primary),
        ),
      ),
    );
  }

  // =========================================================
  // SECTION HEADER
  // =========================================================

  Widget _buildSectionHeader(BuildContext context, int count) {
    return Row(
      children: [
        const Expanded(
          child: Text(
            'قائمة طرق الدفع',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
        Text(
          '$count طريقة',
          style: TextStyle(
            color: Theme.of(context).colorScheme.primary,
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  // =========================================================
  // PAYMENT METHOD CARD
  // =========================================================

  Widget _buildMethodCard(BuildContext context, PaymentMethod method) {
    final color = _typeColor(method.type);

    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(
          color: method.isDefault
              ? AppColors.accent.withValues(alpha: 0.7)
              : Theme.of(context).colorScheme.outlineVariant,
        ),
        boxShadow: [
          BoxShadow(
            color: Theme.of(
              context,
            ).colorScheme.shadow.withValues(alpha: 0.025),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(_typeIcon(method.type), color: color, size: 25),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(
                            method.name,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        if (method.isDefault) ...[
                          const SizedBox(width: 6),
                          const Icon(
                            Icons.star,
                            size: 16,
                            color: AppColors.accent,
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'الرمز: ${method.code}',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              _statusBadge(method.isActive),
            ],
          ),
          const SizedBox(height: 14),
          Divider(
            height: 1,
            color: Theme.of(context).colorScheme.outlineVariant,
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              _smallInfo(
                icon: Icons.category_outlined,
                text: _typeName(method.type),
              ),
              const Spacer(),
              Text(
                'الترتيب: ${method.sortOrder}',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                  fontSize: 11,
                ),
              ),
            ],
          ),
          if (method.bankName != null && method.bankName!.isNotEmpty) ...[
            const SizedBox(height: 9),
            _smallInfo(
              icon: Icons.account_balance_outlined,
              text: method.bankName!,
            ),
          ],
          if (method.accountNumber != null &&
              method.accountNumber!.isNotEmpty) ...[
            const SizedBox(height: 9),
            _smallInfo(icon: Icons.numbers, text: method.accountNumber!),
          ],
          if (method.description != null && method.description!.isNotEmpty) ...[
            const SizedBox(height: 9),
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                method.description!,
                style: TextStyle(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                  fontSize: 11,
                ),
              ),
            ),
          ],
          const SizedBox(height: 13),
          Wrap(
            spacing: 7,
            runSpacing: 7,
            alignment: WrapAlignment.start,
            children: [
              _actionButton(
                icon: Icons.edit_outlined,
                label: 'تعديل',
                color: Theme.of(context).colorScheme.primary,
                onPressed: () => _openForm(context, method: method),
              ),
              if (!method.isDefault)
                _actionButton(
                  icon: Icons.star_outline,
                  label: 'افتراضية',
                  color: AppColors.accent,
                  onPressed: () {
                    context.read<PaymentMethodsBloc>().add(
                      PaymentMethodsEvent.setDefault(method.id),
                    );
                  },
                ),
              _actionButton(
                icon: method.isActive
                    ? Icons.pause_circle_outline
                    : Icons.play_circle_outline,
                label: method.isActive ? 'تعطيل' : 'تفعيل',
                color: method.isActive ? AppColors.warning : AppColors.success,
                onPressed: () {
                  final bloc = context.read<PaymentMethodsBloc>();
                  if (method.isActive) {
                    bloc.add(PaymentMethodsEvent.deactivate(method.id));
                  } else {
                    bloc.add(PaymentMethodsEvent.activate(method.id));
                  }
                },
              ),
              _actionButton(
                icon: Icons.delete_outline,
                label: 'حذف',
                color: Theme.of(context).colorScheme.error,
                onPressed: () => _confirmDelete(context, method),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _smallInfo({required IconData icon, required String text}) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(
          icon,
          size: 15,
          color: Theme.of(context).colorScheme.onSurfaceVariant,
        ),
        const SizedBox(width: 5),
        Flexible(
          child: Text(
            text,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 11,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }

  Widget _statusBadge(bool active) {
    final color = active
        ? AppColors.success
        : Theme.of(context).colorScheme.onSurfaceVariant;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.09),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        active ? 'نشطة' : 'معطلة',
        style: TextStyle(
          color: color,
          fontSize: 10,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _actionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 15),
      label: Text(label, style: const TextStyle(fontSize: 11)),
      style: OutlinedButton.styleFrom(
        foregroundColor: color,
        side: BorderSide(color: color.withValues(alpha: 0.35)),
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 7),
        minimumSize: const Size(0, 34),
        visualDensity: VisualDensity.compact,
      ),
    );
  }

  // =========================================================
  // EMPTY
  // =========================================================

  Widget _buildEmpty() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 45),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(
            Icons.account_balance_wallet_outlined,
            size: 55,
            color: Theme.of(context).colorScheme.outline,
          ),
          SizedBox(height: 14),
          Text(
            'لا توجد طرق دفع',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          SizedBox(height: 7),
          Text(
            'يمكنك إضافة طريقة دفع جديدة من الزر أدناه',
            style: TextStyle(
              fontSize: 12,
              color: Theme.of(context).colorScheme.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // ADD / EDIT FORM
  // =========================================================

  Future<void> _openForm(BuildContext context, {PaymentMethod? method}) async {
    final bloc = context.read<PaymentMethodsBloc>();
    if (bloc.state.isSaving || bloc.state.isDeleting) return;
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (_) => BlocProvider.value(
        value: bloc,
        child: _PaymentMethodFormDialog(method: method),
      ),
    );
  }

  // =========================================================
  // DELETE
  // =========================================================

  Future<void> _confirmDelete(
    BuildContext context,
    PaymentMethod method,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        title: const Text('تأكيد الحذف'),
        content: Text('هل أنت متأكد من حذف طريقة الدفع "${method.name}"؟'),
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

    if (confirmed == true && context.mounted) {
      context.read<PaymentMethodsBloc>().add(
        PaymentMethodsEvent.delete(method.id),
      );
    }
  }

  // =========================================================
  // HELPERS
  // =========================================================

  void _showMessage(
    BuildContext context,
    String message, {
    required bool isError,
  }) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: isError
            ? Theme.of(context).colorScheme.error
            : Theme.of(context).colorScheme.primary,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  String _typeName(PaymentMethodType type) {
    switch (type) {
      case PaymentMethodType.cash:
        return 'نقدي';
      case PaymentMethodType.card:
        return 'بطاقة مصرفية';
      case PaymentMethodType.bankTransfer:
        return 'تحويل مصرفي';
      case PaymentMethodType.cheque:
        return 'شيك';
      case PaymentMethodType.wallet:
        return 'محفظة إلكترونية';
      case PaymentMethodType.other:
        return 'أخرى';
    }
  }

  IconData _typeIcon(PaymentMethodType type) {
    switch (type) {
      case PaymentMethodType.cash:
        return Icons.payments_outlined;
      case PaymentMethodType.card:
        return Icons.credit_card;
      case PaymentMethodType.bankTransfer:
        return Icons.account_balance;
      case PaymentMethodType.cheque:
        return Icons.receipt_long_outlined;
      case PaymentMethodType.wallet:
        return Icons.account_balance_wallet_outlined;
      case PaymentMethodType.other:
        return Icons.payment;
    }
  }

  Color _typeColor(PaymentMethodType type) {
    switch (type) {
      case PaymentMethodType.cash:
        return Theme.of(context).colorScheme.primary;
      case PaymentMethodType.card:
        return AppColors.info;
      case PaymentMethodType.bankTransfer:
        return Theme.of(context).colorScheme.tertiary;
      case PaymentMethodType.cheque:
        return AppColors.warning;
      case PaymentMethodType.wallet:
        return Theme.of(context).colorScheme.secondary;
      case PaymentMethodType.other:
        return Theme.of(context).colorScheme.onSurfaceVariant;
    }
  }
}

// =============================================================
// PAYMENT METHOD FORM DIALOG
// =============================================================
