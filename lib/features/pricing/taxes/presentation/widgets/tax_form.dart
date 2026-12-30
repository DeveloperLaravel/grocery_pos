part of '../pages/taxe_page.dart';

class _TaxFormDialog extends StatefulWidget {
  final Tax? tax;

  const _TaxFormDialog({this.tax});

  @override
  State<_TaxFormDialog> createState() => _TaxFormDialogState();
}

class _TaxFormDialogState extends State<_TaxFormDialog> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _codeController;
  late final TextEditingController _rateController;
  late final TextEditingController _descriptionController;

  TaxType _taxType = TaxType.percentage;

  bool _isInclusive = false;
  bool _isCompound = false;
  bool _isDefault = false;
  bool _isActive = true;

  bool get _isEditing => widget.tax != null;

  @override
  void initState() {
    super.initState();

    final tax = widget.tax;

    _nameController = TextEditingController(text: tax?.name ?? '');

    _codeController = TextEditingController(text: tax?.code ?? '');

    _rateController = TextEditingController(text: tax?.rate.toString() ?? '');

    _descriptionController = TextEditingController(
      text: tax?.description ?? '',
    );

    if (tax != null) {
      _taxType = tax.taxType;
      _isInclusive = tax.isInclusive;
      _isCompound = tax.isCompound;
      _isDefault = tax.isDefault;
      _isActive = tax.isActive;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _codeController.dispose();
    _rateController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  // =====================================================
  // SAVE
  // =====================================================

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final tax = TaxRules.build(
      oldTax: widget.tax,
      name: _nameController.text,
      code: _codeController.text,
      rateText: _rateController.text,
      description: _descriptionController.text,
      type: _taxType,
      inclusive: _isInclusive,
      compound: _isCompound,
      isDefault: _isDefault,
      active: _isActive,
    );

    Navigator.of(context).pop(tax);
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: AlertDialog(
        insetPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
        contentPadding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Row(
          children: [
            Icon(
              _isEditing
                  ? Icons.edit_rounded
                  : Icons.add_circle_outline_rounded,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                _isEditing ? 'تعديل الضريبة' : 'إضافة ضريبة جديدة',
                style: const TextStyle(
                  fontWeight: FontWeight.w800,
                  fontFamily: 'Cairo',
                ),
              ),
            ),
          ],
        ),
        content: SizedBox(
          width: width > 600 ? 500 : width,
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // NAME
                  _field(
                    controller: _nameController,
                    label: 'اسم الضريبة',
                    hint: 'مثال: ضريبة القيمة المضافة',
                    icon: Icons.label_outline_rounded,
                    validator: TaxRules.nameError,
                  ),

                  const SizedBox(height: 12),

                  // CODE
                  _field(
                    controller: _codeController,
                    label: 'رمز الضريبة (اختياري)',
                    hint: 'مثال: VAT',
                    icon: Icons.qr_code_rounded,
                  ),

                  const SizedBox(height: 12),

                  // TAX TYPE
                  DropdownButtonFormField<TaxType>(
                    // ignore: deprecated_member_use
                    value: _taxType,
                    decoration: const InputDecoration(
                      labelText: 'نوع الضريبة',
                      prefixIcon: Icon(Icons.category_outlined),
                      border: OutlineInputBorder(),
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: TaxType.percentage,
                        child: Text('نسبة مئوية (%)'),
                      ),
                      DropdownMenuItem(
                        value: TaxType.fixed,
                        child: Text('مبلغ ثابت (د.ل)'),
                      ),
                    ],
                    onChanged: (value) {
                      if (value != null) {
                        setState(() => _taxType = value);
                      }
                    },
                  ),

                  const SizedBox(height: 12),

                  // RATE
                  _field(
                    controller: _rateController,
                    label: _taxType == TaxType.percentage
                        ? 'نسبة الضريبة (%)'
                        : 'قيمة الضريبة (د.ل)',
                    hint: '0.00',
                    icon: Icons.percent_rounded,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    validator: (value) => TaxRules.rateError(value, _taxType),
                  ),

                  const SizedBox(height: 12),

                  // DESCRIPTION
                  _field(
                    controller: _descriptionController,
                    label: 'الوصف (اختياري)',
                    hint: 'وصف مختصر للضريبة',
                    icon: Icons.notes_rounded,
                    maxLines: 2,
                  ),

                  const SizedBox(height: 12),

                  _optionTile(
                    title: 'الضريبة شاملة',
                    subtitle: 'السعر المدخل يتضمن قيمة الضريبة',
                    value: _isInclusive,
                    onChanged: (value) {
                      setState(() => _isInclusive = value);
                    },
                    icon: Icons.price_check_rounded,
                  ),

                  _optionTile(
                    title: 'ضريبة مركبة',
                    subtitle: 'تُحسب فوق ضرائب سابقة',
                    value: _isCompound,
                    onChanged: (value) {
                      setState(() => _isCompound = value);
                    },
                    icon: Icons.layers_outlined,
                  ),

                  _optionTile(
                    title: 'ضريبة افتراضية',
                    subtitle: 'تُستخدم كضريبة افتراضية للمبيعات',
                    value: _isDefault,
                    onChanged: (value) {
                      setState(() => _isDefault = value);
                    },
                    icon: Icons.star_outline_rounded,
                  ),

                  _optionTile(
                    title: 'تفعيل الضريبة',
                    subtitle: 'السماح باستخدام الضريبة في المبيعات',
                    value: _isActive,
                    onChanged: (value) {
                      setState(() => _isActive = value);
                    },
                    icon: Icons.toggle_on_outlined,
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
          FilledButton.icon(
            onPressed: _save,
            icon: const Icon(Icons.save_rounded),
            label: Text(_isEditing ? 'حفظ التعديلات' : 'إضافة الضريبة'),
          ),
        ],
      ),
    );
  }

  // =====================================================
  // TEXT FIELD
  // =====================================================

  Widget _field({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    String? Function(String?)? validator,
    TextInputType? keyboardType,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      validator: validator,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  // =====================================================
  // OPTION TILE
  // =====================================================

  Widget _optionTile({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
    required IconData icon,
  }) {
    return SwitchListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 4),
      secondary: Icon(icon, color: Theme.of(context).colorScheme.primary),
      title: Text(
        title,
        style: const TextStyle(
          fontWeight: FontWeight.w700,
          fontSize: 13,
          fontFamily: 'Cairo',
        ),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(fontSize: 11, fontFamily: 'Cairo'),
      ),
      value: value,
      onChanged: onChanged,
    );
  }
}
