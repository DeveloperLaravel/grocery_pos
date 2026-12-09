
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../app/di/injection.dart';
import '../../domain/entities/payment_method.dart';
import '../bloc/payment_methods_bloc.dart';
import '../bloc/payment_methods_event.dart';
import '../bloc/payment_methods_state.dart';

class PaymentMethodsPage extends StatelessWidget {
  static const Color primary = Color(0xFF087F5B);
  static const Color secondary = Color(0xFF075E49);
  static const Color gold = Color(0xFFD4A017);
  static const Color background = Color(0xFFF6F8F6);

  const PaymentMethodsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<PaymentMethodsBloc>()
        ..add(const PaymentMethodsEvent.watchAll()),
      child: const _PaymentMethodsView(),
    );
  }
}

class _PaymentMethodsView extends StatefulWidget {
  const _PaymentMethodsView();

  @override
  State<_PaymentMethodsView> createState() =>
      _PaymentMethodsViewState();
}

class _PaymentMethodsViewState extends State<_PaymentMethodsView> {
  final TextEditingController _searchController =
      TextEditingController();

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
        backgroundColor: PaymentMethodsPage.background,
        body: BlocConsumer<PaymentMethodsBloc, PaymentMethodsState>(
          listenWhen: (previous, current) =>
              previous.successMessage != current.successMessage ||
              previous.errorMessage != current.errorMessage,
          listener: (context, state) {
            if (state.successMessage != null &&
                state.successMessage!.isNotEmpty) {
              _showMessage(
                context,
                state.successMessage!,
                isError: false,
              );
            }

            if (state.errorMessage != null &&
                state.errorMessage!.isNotEmpty) {
              _showMessage(
                context,
                state.errorMessage!,
                isError: true,
              );
            }
          },
          builder: (context, state) {
            final methods = _search.isEmpty
                ? state.methods
                : state.methods.where((method) {
                    final query = _search.toLowerCase();
                    return method.name.toLowerCase().contains(query) ||
                        method.code.toLowerCase().contains(query) ||
                        _typeName(method.type).contains(query);
                  }).toList();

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
                            const Center(
                              child: Padding(
                                padding: EdgeInsets.all(40),
                                child: CircularProgressIndicator(
                                  color: PaymentMethodsPage.primary,
                                ),
                              ),
                            )
                          else if (methods.isEmpty)
                            _buildEmpty()
                          else
                            ...methods.map(
                              (method) => Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: _buildMethodCard(
                                  context,
                                  method,
                                ),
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
          backgroundColor: PaymentMethodsPage.primary,
          foregroundColor: Colors.white,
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
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [
            PaymentMethodsPage.primary,
            PaymentMethodsPage.secondary,
          ],
          begin: Alignment.topRight,
          end: Alignment.bottomLeft,
        ),
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(24),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.16),
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Icon(
              Icons.account_balance_wallet_outlined,
              color: Colors.white,
              size: 27,
            ),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'طرق الدفع',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'إدارة وسائل الدفع الخاصة بالمتجر',
                  style: TextStyle(
                    color: Colors.white70,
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
            icon: const Icon(
              Icons.refresh,
              color: Colors.white,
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
    final active = state.methods.where((e) => e.isActive).length;
    final inactive = state.methods.where((e) => !e.isActive).length;

    return Row(
      children: [
        Expanded(
          child: _statCard(
            title: 'الإجمالي',
            value: state.methods.length.toString(),
            icon: Icons.account_balance_wallet_outlined,
            color: PaymentMethodsPage.primary,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _statCard(
            title: 'نشطة',
            value: active.toString(),
            icon: Icons.check_circle_outline,
            color: const Color(0xFF219653),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _statCard(
            title: 'غير نشطة',
            value: inactive.toString(),
            icon: Icons.pause_circle_outline,
            color: Colors.orange,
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
      padding: const EdgeInsets.symmetric(
        vertical: 16,
        horizontal: 10,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: const Color(0xFFE9EFEB)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 23),
          const SizedBox(height: 9),
          Text(
            value,
            style: const TextStyle(
              fontSize: 21,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            title,
            style: const TextStyle(
              fontSize: 11,
              color: Colors.grey,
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
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 15),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFE6ECE8)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFE6ECE8)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(
            color: PaymentMethodsPage.primary,
          ),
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
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        Text(
          '$count طريقة',
          style: const TextStyle(
            color: PaymentMethodsPage.primary,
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

  Widget _buildMethodCard(
    BuildContext context,
    PaymentMethod method,
  ) {
    final color = _typeColor(method.type);

    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(
          color: method.isDefault
              ? PaymentMethodsPage.gold.withValues(alpha: 0.7)
              : const Color(0xFFE8EEE9),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.025),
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
                child: Icon(
                  _typeIcon(method.type),
                  color: color,
                  size: 25,
                ),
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
                            color: PaymentMethodsPage.gold,
                          ),
                        ],
                      ],
                    ),
                    const SizedBox(height: 5),
                    Text(
                      'الرمز: ${method.code}',
                      style: const TextStyle(
                        color: Colors.grey,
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
          const Divider(height: 1, color: Color(0xFFEDF1EE)),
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
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 11,
                ),
              ),
            ],
          ),
          if (method.bankName != null &&
              method.bankName!.isNotEmpty) ...[
            const SizedBox(height: 9),
            _smallInfo(
              icon: Icons.account_balance_outlined,
              text: method.bankName!,
            ),
          ],
          if (method.accountNumber != null &&
              method.accountNumber!.isNotEmpty) ...[
            const SizedBox(height: 9),
            _smallInfo(
              icon: Icons.numbers,
              text: method.accountNumber!,
            ),
          ],
          if (method.description != null &&
              method.description!.isNotEmpty) ...[
            const SizedBox(height: 9),
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                method.description!,
                style: const TextStyle(
                  color: Colors.grey,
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
                color: PaymentMethodsPage.primary,
                onPressed: () => _openForm(
                  context,
                  method: method,
                ),
              ),
              if (!method.isDefault)
                _actionButton(
                  icon: Icons.star_outline,
                  label: 'افتراضية',
                  color: PaymentMethodsPage.gold,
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
                color: method.isActive
                    ? Colors.orange
                    : Colors.green,
                onPressed: () {
                  final bloc = context.read<PaymentMethodsBloc>();
                  if (method.isActive) {
                    bloc.add(
                      PaymentMethodsEvent.deactivate(method.id),
                    );
                  } else {
                    bloc.add(
                      PaymentMethodsEvent.activate(method.id),
                    );
                  }
                },
              ),
              _actionButton(
                icon: Icons.delete_outline,
                label: 'حذف',
                color: Colors.red,
                onPressed: () => _confirmDelete(context, method),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _smallInfo({
    required IconData icon,
    required String text,
  }) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: Colors.grey),
        const SizedBox(width: 5),
        Flexible(
          child: Text(
            text,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 11,
              color: Colors.black54,
            ),
          ),
        ),
      ],
    );
  }

  Widget _statusBadge(bool active) {
    final color = active ? Colors.green : Colors.grey;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 5,
      ),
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
        padding: const EdgeInsets.symmetric(
          horizontal: 9,
          vertical: 7,
        ),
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
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: const Column(
        children: [
          Icon(
            Icons.account_balance_wallet_outlined,
            size: 55,
            color: Color(0xFFB8C9BF),
          ),
          SizedBox(height: 14),
          Text(
            'لا توجد طرق دفع',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 7),
          Text(
            'يمكنك إضافة طريقة دفع جديدة من الزر أدناه',
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey,
            ),
          ),
        ],
      ),
    );
  }

  // =========================================================
  // ADD / EDIT FORM
  // =========================================================

  Future<void> _openForm(
    BuildContext context, {
    PaymentMethod? method,
  }) async {
    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => _PaymentMethodFormDialog(
        method: method,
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
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        title: const Text('تأكيد الحذف'),
        content: Text(
          'هل أنت متأكد من حذف طريقة الدفع "${method.name}"؟',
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
            ? Colors.red.shade700
            : PaymentMethodsPage.primary,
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
        return const Color(0xFF087F5B);
      case PaymentMethodType.card:
        return const Color(0xFF3976C5);
      case PaymentMethodType.bankTransfer:
        return const Color(0xFF8056B3);
      case PaymentMethodType.cheque:
        return const Color(0xFFD18B30);
      case PaymentMethodType.wallet:
        return const Color(0xFF2B8C83);
      case PaymentMethodType.other:
        return Colors.blueGrey;
    }
  }
}

// =============================================================
// PAYMENT METHOD FORM DIALOG
// =============================================================

class _PaymentMethodFormDialog extends StatefulWidget {
  final PaymentMethod? method;

  const _PaymentMethodFormDialog({
    this.method,
  });

  @override
  State<_PaymentMethodFormDialog> createState() =>
      _PaymentMethodFormDialogState();
}

class _PaymentMethodFormDialogState
    extends State<_PaymentMethodFormDialog> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _codeController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _accountNameController;
  late final TextEditingController _accountNumberController;
  late final TextEditingController _bankNameController;
  late final TextEditingController _sortOrderController;

  late PaymentMethodType _type;

  late bool _isDefault;
  late bool _isActive;

  bool get _isEditing => widget.method != null;

  @override
  void initState() {
    super.initState();

    final method = widget.method;

    _nameController = TextEditingController(
      text: method?.name ?? '',
    );
    _codeController = TextEditingController(
      text: method?.code ?? '',
    );
    _descriptionController = TextEditingController(
      text: method?.description ?? '',
    );
    _accountNameController = TextEditingController(
      text: method?.accountName ?? '',
    );
    _accountNumberController = TextEditingController(
      text: method?.accountNumber ?? '',
    );
    _bankNameController = TextEditingController(
      text: method?.bankName ?? '',
    );
    _sortOrderController = TextEditingController(
      text: (method?.sortOrder ?? 0).toString(),
    );

    _type = method?.type ?? PaymentMethodType.cash;
    _isDefault = method?.isDefault ?? false;
    _isActive = method?.isActive ?? true;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _codeController.dispose();
    _descriptionController.dispose();
    _accountNameController.dispose();
    _accountNumberController.dispose();
    _bankNameController.dispose();
    _sortOrderController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      insetPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 24,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
      child: BlocBuilder<PaymentMethodsBloc, PaymentMethodsState>(
        builder: (context, state) {
          return ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 550),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                _dialogHeader(),
                Flexible(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _field(
                            controller: _nameController,
                            label: 'اسم طريقة الدفع',
                            hint: 'مثال: الدفع النقدي',
                            icon: Icons.title,
                            required: true,
                          ),
                          const SizedBox(height: 14),
                          _field(
                            controller: _codeController,
                            label: 'رمز طريقة الدفع',
                            hint: 'مثال: CASH',
                            icon: Icons.qr_code,
                            required: true,
                          ),
                          const SizedBox(height: 14),
                          _typeDropdown(),
                          const SizedBox(height: 14),
                          _field(
                            controller: _descriptionController,
                            label: 'الوصف',
                            hint: 'وصف اختياري',
                            icon: Icons.description_outlined,
                            maxLines: 2,
                          ),
                          const SizedBox(height: 14),
                          const Divider(),
                          const SizedBox(height: 8),
                          const Text(
                            'معلومات الحساب المصرفي',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 14),
                          _field(
                            controller: _bankNameController,
                            label: 'اسم المصرف',
                            hint: 'اسم المصرف',
                            icon: Icons.account_balance,
                          ),
                          const SizedBox(height: 14),
                          _field(
                            controller: _accountNameController,
                            label: 'اسم صاحب الحساب',
                            hint: 'اسم صاحب الحساب',
                            icon: Icons.person_outline,
                          ),
                          const SizedBox(height: 14),
                          _field(
                            controller: _accountNumberController,
                            label: 'رقم الحساب',
                            hint: 'رقم الحساب',
                            icon: Icons.numbers,
                            keyboardType: TextInputType.number,
                          ),
                          const SizedBox(height: 14),
                          _field(
                            controller: _sortOrderController,
                            label: 'ترتيب العرض',
                            hint: '0',
                            icon: Icons.sort,
                            keyboardType: TextInputType.number,
                          ),
                          const SizedBox(height: 12),
                          SwitchListTile(
                            contentPadding: EdgeInsets.zero,
                            title: const Text(
                              'طريقة الدفع الافتراضية',
                              style: TextStyle(fontSize: 13),
                            ),
                            value: _isDefault,
                            activeThumbColor:
                                PaymentMethodsPage.primary,
                            onChanged: (value) {
                              setState(() => _isDefault = value);
                            },
                          ),
                          SwitchListTile(
                            contentPadding: EdgeInsets.zero,
                            title: const Text(
                              'طريقة الدفع نشطة',
                              style: TextStyle(fontSize: 13),
                            ),
                            value: _isActive,
                            activeThumbColor:
                                PaymentMethodsPage.primary,
                            onChanged: (value) {
                              setState(() => _isActive = value);
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                _dialogActions(state),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _dialogHeader() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: const BoxDecoration(
        color: PaymentMethodsPage.primary,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.account_balance_wallet_outlined,
            color: Colors.white,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              _isEditing
                  ? 'تعديل طريقة الدفع'
                  : 'إضافة طريقة دفع جديدة',
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.close, color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _field({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    bool required = false,
    int maxLines = 1,
    TextInputType? keyboardType,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 7),
        TextFormField(
          controller: controller,
          maxLines: maxLines,
          keyboardType: keyboardType,
          textDirection: TextDirection.rtl,
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Icon(icon, size: 19),
            filled: true,
            fillColor: const Color(0xFFF7F9F7),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 13,
              vertical: 13,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: Color(0xFFE5ECE7),
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: Color(0xFFE5ECE7),
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: const BorderSide(
                color: PaymentMethodsPage.primary,
              ),
            ),
          ),
          validator: required
              ? (value) {
                  if (value == null || value.trim().isEmpty) {
                    return 'هذا الحقل مطلوب';
                  }
                  return null;
                }
              : null,
        ),
      ],
    );
  }

  Widget _typeDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'نوع الدفع',
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 7),
        DropdownButtonFormField<PaymentMethodType>(
          // ignore: deprecated_member_use
          value: _type,
          isExpanded: true,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.category_outlined),
            filled: true,
            fillColor: const Color(0xFFF7F9F7),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
          items: PaymentMethodType.values.map((type) {
            return DropdownMenuItem(
              value: type,
              child: Text(_typeName(type)),
            );
          }).toList(),
          onChanged: (value) {
            if (value != null) {
              setState(() => _type = value);
            }
          },
        ),
      ],
    );
  }

  Widget _dialogActions(PaymentMethodsState state) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 18),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: state.isSaving
                  ? null
                  : () => Navigator.pop(context),
              child: const Text('إلغاء'),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: PaymentMethodsPage.primary,
                padding: const EdgeInsets.symmetric(vertical: 13),
              ),
              onPressed: state.isSaving ? null : _save,
              icon: state.isSaving
                  ? const SizedBox(
                      width: 17,
                      height: 17,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.save_outlined, size: 18),
              label: Text(
                state.isSaving ? 'جارٍ الحفظ...' : 'حفظ',
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final now = DateTime.now();
    final old = widget.method;

    final paymentMethod = PaymentMethod(
      id: old?.id ?? 0,
      name: _nameController.text.trim(),
      code: _codeController.text.trim(),
      description: _descriptionController.text.trim().isEmpty
          ? null
          : _descriptionController.text.trim(),
      type: _type,
      accountName: _accountNameController.text.trim().isEmpty
          ? null
          : _accountNameController.text.trim(),
      accountNumber: _accountNumberController.text.trim().isEmpty
          ? null
          : _accountNumberController.text.trim(),
      bankName: _bankNameController.text.trim().isEmpty
          ? null
          : _bankNameController.text.trim(),
      isDefault: _isDefault,
      isActive: _isActive,
      sortOrder: int.tryParse(_sortOrderController.text) ?? 0,
      createdAt: old?.createdAt ?? now,
      updatedAt: now,
    );

    final bloc = context.read<PaymentMethodsBloc>();

    if (_isEditing) {
      bloc.add(
        PaymentMethodsEvent.update(paymentMethod),
      );
    } else {
      bloc.add(
        PaymentMethodsEvent.create(paymentMethod),
      );
    }

    Navigator.pop(context);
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
}
