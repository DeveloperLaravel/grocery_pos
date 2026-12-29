part of '../pages/payment_methods_page.dart';

class _PaymentMethodFormDialog extends StatefulWidget {
  final PaymentMethod? method;

  const _PaymentMethodFormDialog({this.method});

  @override
  State<_PaymentMethodFormDialog> createState() =>
      _PaymentMethodFormDialogState();
}

class _PaymentMethodFormDialogState extends State<_PaymentMethodFormDialog> {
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

  bool _submitted = false;
  String? _failure;
  bool get _isEditing => widget.method != null;

  @override
  void initState() {
    super.initState();

    final method = widget.method;

    _nameController = TextEditingController(text: method?.name ?? '');
    _codeController = TextEditingController(text: method?.code ?? '');
    _descriptionController = TextEditingController(
      text: method?.description ?? '',
    );
    _accountNameController = TextEditingController(
      text: method?.accountName ?? '',
    );
    _accountNumberController = TextEditingController(
      text: method?.accountNumber ?? '',
    );
    _bankNameController = TextEditingController(text: method?.bankName ?? '');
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
      insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: BlocConsumer<PaymentMethodsBloc, PaymentMethodsState>(
        listenWhen: (a, b) => _submitted && a.isSaving && !b.isSaving,
        listener: (context, state) {
          if (state.successMessage != null) {
            Navigator.of(context).pop();
          } else {
            _submitted = false;
            _failure = state.errorMessage;
          }
        },
        builder: (context, state) {
          return PopScope(
            canPop: !state.isSaving,
            child: AbsorbPointer(
              absorbing: state.isSaving,
              child: ConstrainedBox(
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
                                activeThumbColor: Theme.of(
                                  context,
                                ).colorScheme.primary,
                                onChanged: (value) {
                                  setState(() {
                                    final flags = PaymentInput.flags(
                                      active: _isActive,
                                      preferred: _isDefault,
                                      setPreferred: value,
                                    );
                                    _isDefault = flags.preferred;
                                    _isActive = flags.active;
                                  });
                                },
                              ),
                              SwitchListTile(
                                contentPadding: EdgeInsets.zero,
                                title: const Text(
                                  'طريقة الدفع نشطة',
                                  style: TextStyle(fontSize: 13),
                                ),
                                value: _isActive,
                                activeThumbColor: Theme.of(
                                  context,
                                ).colorScheme.primary,
                                onChanged: (value) {
                                  setState(() {
                                    final flags = PaymentInput.flags(
                                      active: _isActive,
                                      preferred: _isDefault,
                                      setActive: value,
                                    );
                                    _isDefault = flags.preferred;
                                    _isActive = flags.active;
                                  });
                                },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    if (!_submitted && _failure != null)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          _failure!,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.error,
                          ),
                        ),
                      ),
                    _dialogActions(state),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _dialogHeader() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      child: Row(
        children: [
          Icon(
            Icons.account_balance_wallet_outlined,
            color: Theme.of(context).colorScheme.onPrimary,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              _isEditing ? 'تعديل طريقة الدفع' : 'إضافة طريقة دفع جديدة',
              style: TextStyle(
                color: Theme.of(context).colorScheme.onPrimary,
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
          ),
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(
              Icons.close,
              color: Theme.of(context).colorScheme.onPrimary,
            ),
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
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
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
            fillColor: Theme.of(context).colorScheme.surfaceContainerLow,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 13,
              vertical: 13,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: Theme.of(context).colorScheme.outlineVariant,
              ),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: Theme.of(context).colorScheme.outlineVariant,
              ),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide(
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
          ),
          validator: (v) => PaymentInput.validateField(
            v,
            required,
            controller == _sortOrderController,
            name: controller == _nameController,
            code: controller == _codeController,
          ),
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
          style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 7),
        DropdownButtonFormField<PaymentMethodType>(
          // ignore: deprecated_member_use
          value: _type,
          isExpanded: true,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.category_outlined),
            filled: true,
            fillColor: Theme.of(context).colorScheme.surfaceContainerLow,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
          ),
          items: PaymentMethodType.values.map((type) {
            return DropdownMenuItem(value: type, child: Text(_typeName(type)));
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
              onPressed: state.isSaving ? null : () => Navigator.pop(context),
              child: const Text('إلغاء'),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: FilledButton.icon(
              style: FilledButton.styleFrom(
                backgroundColor: Theme.of(context).colorScheme.primary,
                padding: const EdgeInsets.symmetric(vertical: 13),
              ),
              onPressed: state.isSaving ? null : _save,
              icon: state.isSaving
                  ? SizedBox(
                      width: 17,
                      height: 17,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Theme.of(context).colorScheme.onPrimary,
                      ),
                    )
                  : const Icon(Icons.save_outlined, size: 18),
              label: Text(state.isSaving ? 'جارٍ الحفظ...' : 'حفظ'),
            ),
          ),
        ],
      ),
    );
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final bloc = context.read<PaymentMethodsBloc>();
    if (_submitted || bloc.state.isSaving) return;
    _submitted = true;
    bloc.submitMethod(
      old: widget.method,
      name: _nameController.text,
      code: _codeController.text,
      description: _descriptionController.text,
      type: _type,
      accountName: _accountNameController.text,
      accountNumber: _accountNumberController.text,
      bankName: _bankNameController.text,
      active: _isActive,
      preferred: _isDefault,
      order: _sortOrderController.text,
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
}
