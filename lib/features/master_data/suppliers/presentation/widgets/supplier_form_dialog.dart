import '../../domain/entities/supplier_input.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/supplier.dart';
import '../bloc/supplier_bloc.dart';
import '../bloc/supplier_event.dart';
import '../bloc/supplier_state.dart';

class SupplierFormDialog extends StatefulWidget {
  final Supplier? supplier;

  const SupplierFormDialog({super.key, this.supplier});

  @override
  State<SupplierFormDialog> createState() => _SupplierFormDialogState();
}

class _SupplierFormDialogState extends State<SupplierFormDialog> {
  final _formKey = GlobalKey<FormState>();

  final Map<String, TextEditingController> _controllers = {};

  String supplierType = 'company';
  String supplierCategory = 'general';
  String supplierLevel = 'regular';
  String preferredPaymentMethod = 'cash';

  bool isPreferred = false;
  bool allowCredit = false;
  bool isActive = true;

  bool get isEditing => widget.supplier != null;

  ColorScheme get colors => Theme.of(context).colorScheme;
  Color get primary => colors.primary;
  String? _failure;

  @override
  void initState() {
    super.initState();

    final s = widget.supplier;

    _createController('supplierCode', s?.supplierCode);
    _createController('name', s?.name);
    _createController('companyName', s?.companyName);
    _createController('contactPerson', s?.contactPerson);
    _createController('phone', s?.phone);
    _createController('secondaryPhone', s?.secondaryPhone);
    _createController('whatsapp', s?.whatsapp);
    _createController('email', s?.email);
    _createController('website', s?.website);
    _createController('nationalId', s?.nationalId);
    _createController('taxNumber', s?.taxNumber);
    _createController('commercialRegister', s?.commercialRegister);
    _createController('address', s?.address);
    _createController('country', s?.country ?? 'ليبيا');
    _createController('city', s?.city);
    _createController('region', s?.region);
    _createController('street', s?.street);
    _createController('buildingNumber', s?.buildingNumber);
    _createController('postalCode', s?.postalCode);
    _createController('billingAddress', s?.billingAddress);
    _createController('shippingAddress', s?.shippingAddress);
    _createController('rating', s?.rating.toString() ?? '0');
    _createController('creditLimit', s?.creditLimit.toString() ?? '0');
    _createController('openingBalance', s?.openingBalance.toString() ?? '0');

    _createController(
      'paymentTermsDays',
      s?.paymentTermsDays.toString() ?? '0',
    );
    _createController('bankName', s?.bankName);
    _createController('bankBranch', s?.bankBranch);
    _createController('bankAccountName', s?.bankAccountName);
    _createController('bankAccountNumber', s?.bankAccountNumber);
    _createController('iban', s?.iban);
    _createController('swiftCode', s?.swiftCode);
    _createController('notes', s?.notes);

    if (s != null) {
      supplierType = s.supplierType;
      supplierCategory = s.supplierCategory;
      supplierLevel = s.supplierLevel;
      preferredPaymentMethod = s.preferredPaymentMethod;
      isPreferred = s.isPreferred;
      allowCredit = s.allowCredit;
      isActive = s.isActive;
    }
  }

  void _createController(String key, String? value) {
    _controllers[key] = TextEditingController(text: value ?? '');
  }

  TextEditingController _c(String key) => _controllers[key]!;

  @override
  void dispose() {
    for (final controller in _controllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  String? _requiredValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'هذا الحقل مطلوب';
    }
    return null;
  }

  double _double(String key) => double.tryParse(_c(key).text.trim()) ?? 0;

  int _int(String key) => int.tryParse(_c(key).text.trim()) ?? 0;

  String? _optional(String key) {
    final value = _c(key).text.trim();
    return value.isEmpty ? null : value;
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final now = DateTime.now();
    final old = widget.supplier;

    final supplier = Supplier(
      id: old?.id ?? 0,
      supplierCode: _optional('supplierCode'),
      supplierType: supplierType,
      name: _c('name').text.trim(),
      companyName: _optional('companyName'),
      contactPerson: _optional('contactPerson'),
      imagePath: old?.imagePath,
      phone: _optional('phone'),
      secondaryPhone: _optional('secondaryPhone'),
      whatsapp: _optional('whatsapp'),
      email: _optional('email'),
      website: _optional('website'),
      nationalId: _optional('nationalId'),
      taxNumber: _optional('taxNumber'),
      commercialRegister: _optional('commercialRegister'),
      address: _optional('address'),
      country: _optional('country'),
      city: _optional('city'),
      region: _optional('region'),
      street: _optional('street'),
      buildingNumber: _optional('buildingNumber'),
      postalCode: _optional('postalCode'),
      billingAddress: _optional('billingAddress'),
      shippingAddress: _optional('shippingAddress'),
      supplierCategory: supplierCategory,
      supplierLevel: supplierLevel,
      rating: _double('rating'),
      isPreferred: isPreferred,
      allowCredit: allowCredit,
      creditLimit: _double('creditLimit'),
      openingBalance: _double('openingBalance'),
      currentBalance: old?.currentBalance ?? 0,
      paymentTermsDays: _int('paymentTermsDays'),
      preferredPaymentMethod: preferredPaymentMethod,
      bankName: _optional('bankName'),
      bankBranch: _optional('bankBranch'),
      bankAccountName: _optional('bankAccountName'),
      bankAccountNumber: _optional('bankAccountNumber'),
      iban: _optional('iban'),
      swiftCode: _optional('swiftCode'),
      lastPurchaseAt: old?.lastPurchaseAt,
      lastPaymentAt: old?.lastPaymentAt,
      isActive: isActive,
      notes: _optional('notes'),
      createdAt: old?.createdAt ?? now,
      updatedAt: now,
    );

    final bloc = context.read<SupplierBloc>();

    bloc.add(
      SupplierEvent(
        type: isEditing ? SupplierEventType.update : SupplierEventType.insert,
        id: old?.id,
        supplier: supplier,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SupplierBloc, SupplierState>(
      listenWhen: (a, b) => a.isSubmitting && !b.isSubmitting,
      listener: (ctx, state) {
        if (state.successMessage != null) {
          Navigator.of(ctx).pop();
        } else {
          setState(() => _failure = state.errorMessage ?? 'تعذر الحفظ');
        }
      },
      builder: (ctx, state) => PopScope(
        canPop: !state.isSubmitting,
        child: AbsorbPointer(
          absorbing: state.isSubmitting,
          child: Dialog(
            insetPadding: const EdgeInsets.all(16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(18),
            ),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 850, maxHeight: 850),
              child: Column(
                children: [
                  _header(),
                  Expanded(
                    child: Form(
                      key: _formKey,
                      child: SingleChildScrollView(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          children: [
                            _section(
                              'البيانات الأساسية',
                              Icons.person_outline,
                              [
                                _textField(
                                  'name',
                                  'اسم المورد',
                                  required: true,
                                ),
                                _dropdown(
                                  'نوع المورد',
                                  supplierType,
                                  {
                                    'individual': 'فرد',
                                    'company': 'شركة',
                                    'government': 'جهة حكومية',
                                  },
                                  (v) => setState(() => supplierType = v),
                                ),
                                _textField('supplierCode', 'رقم المورد'),
                                _textField('companyName', 'اسم الشركة'),
                                _textField('contactPerson', 'الشخص المسؤول'),
                                _dropdown(
                                  'التصنيف',
                                  supplierCategory,
                                  {
                                    'general': 'عام',
                                    'food': 'مواد غذائية',
                                    'beverages': 'مشروبات',
                                    'cleaning': 'مواد تنظيف',
                                    'packaging': 'مواد تغليف',
                                    'equipment': 'معدات',
                                    'other': 'أخرى',
                                  },
                                  (v) => setState(() => supplierCategory = v),
                                ),
                                _dropdown(
                                  'مستوى المورد',
                                  supplierLevel,
                                  {
                                    'regular': 'عادي',
                                    'silver': 'فضي',
                                    'gold': 'ذهبي',
                                    'platinum': 'بلاتيني',
                                    'strategic': 'استراتيجي',
                                  },
                                  (v) => setState(() => supplierLevel = v),
                                ),
                              ],
                            ),
                            _section(
                              'بيانات الاتصال',
                              Icons.contact_phone_outlined,
                              [
                                _textField('phone', 'رقم الهاتف'),
                                _textField('secondaryPhone', 'هاتف إضافي'),
                                _textField('whatsapp', 'رقم واتساب'),
                                _textField('email', 'البريد الإلكتروني'),
                                _textField('website', 'الموقع الإلكتروني'),
                              ],
                            ),
                            _section(
                              'البيانات القانونية',
                              Icons.gavel_outlined,
                              [
                                _textField('nationalId', 'الرقم الوطني'),
                                _textField('taxNumber', 'الرقم الضريبي'),
                                _textField(
                                  'commercialRegister',
                                  'رقم السجل التجاري',
                                ),
                              ],
                            ),
                            _section('العنوان', Icons.location_on_outlined, [
                              _textField('country', 'الدولة'),
                              _textField('city', 'المدينة'),
                              _textField('region', 'المنطقة'),
                              _textField('street', 'الشارع'),
                              _textField('buildingNumber', 'رقم المبنى'),
                              _textField('postalCode', 'الرمز البريدي'),
                              _textField('address', 'العنوان الكامل'),
                              _textField('billingAddress', 'عنوان الفواتير'),
                              _textField('shippingAddress', 'عنوان التوصيل'),
                            ]),
                            _section(
                              'الحسابات والائتمان',
                              Icons.account_balance_wallet_outlined,
                              [
                                _textField(
                                  'openingBalance',
                                  'الرصيد الافتتاحي',
                                  number: true,
                                ),
                                _textField(
                                  'creditLimit',
                                  'حد الائتمان',
                                  number: true,
                                ),
                                _textField(
                                  'paymentTermsDays',
                                  'مدة السداد بالأيام',
                                  number: true,
                                ),
                                _dropdown(
                                  'طريقة الدفع المفضلة',
                                  preferredPaymentMethod,
                                  {
                                    'cash': 'نقداً',
                                    'bank_transfer': 'تحويل مصرفي',
                                    'card': 'بطاقة مصرفية',
                                    'cheque': 'صك',
                                    'credit': 'آجل',
                                  },
                                  (v) => setState(
                                    () => preferredPaymentMethod = v,
                                  ),
                                ),
                              ],
                            ),
                            _section(
                              'البيانات المصرفية',
                              Icons.account_balance_outlined,
                              [
                                _textField('bankName', 'اسم المصرف'),
                                _textField('bankBranch', 'الفرع'),
                                _textField(
                                  'bankAccountName',
                                  'اسم صاحب الحساب',
                                ),
                                _textField('bankAccountNumber', 'رقم الحساب'),
                                _textField('iban', 'IBAN'),
                                _textField('swiftCode', 'SWIFT Code'),
                              ],
                            ),
                            _section('التقييم والتفضيلات', Icons.star_outline, [
                              _textField(
                                'rating',
                                'التقييم من 0 إلى 5',
                                number: true,
                              ),
                              _switchTile(
                                'مورد مفضل',
                                'إضافة المورد إلى قائمة المفضلين',
                                isPreferred,
                                (v) => setState(() => isPreferred = v),
                              ),
                              _switchTile(
                                'السماح بالشراء الآجل',
                                'السماح بإنشاء مشتريات على الحساب',
                                allowCredit,
                                (v) => setState(() => allowCredit = v),
                              ),
                              _switchTile(
                                'حالة المورد',
                                'المورد نشط ويمكن التعامل معه',
                                isActive,
                                (v) => setState(() => isActive = v),
                              ),
                            ]),
                            _section('ملاحظات إضافية', Icons.notes_outlined, [
                              _textField('notes', 'الملاحظات', maxLines: 4),
                            ]),
                          ],
                        ),
                      ),
                    ),
                  ),
                  if (_failure != null)
                    Padding(
                      padding: const EdgeInsets.all(8),
                      child: Text(
                        _failure!,
                        style: TextStyle(color: colors.error),
                      ),
                    ),
                  _footer(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _header() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: primary,
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      child: Row(
        children: [
          Icon(Icons.local_shipping_outlined, color: colors.onPrimary),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              isEditing ? 'تعديل بيانات المورد' : 'إضافة مورد جديد',
              style: TextStyle(
                color: colors.onPrimary,
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: Icon(Icons.close, color: colors.onPrimary),
          ),
        ],
      ),
    );
  }

  Widget _section(String title, IconData icon, List<Widget> children) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      decoration: BoxDecoration(
        border: Border.all(color: colors.outlineVariant),
        borderRadius: BorderRadius.circular(12),
      ),
      child: ExpansionTile(
        maintainState: true,
        initiallyExpanded: title == 'البيانات الأساسية',
        leading: Icon(icon, color: primary),
        title: Text(
          title,
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
        ),
        childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 15),
        children: [
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth > 550 ? 2 : 1;
              final width =
                  (constraints.maxWidth - (columns - 1) * 12) / columns;

              return Wrap(
                spacing: 12,
                runSpacing: 13,
                children: children.map((child) {
                  return SizedBox(width: width, child: child);
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _textField(
    String key,
    String label, {
    bool required = false,
    bool number = false,
    int maxLines = 1,
  }) {
    return TextFormField(
      controller: _c(key),
      readOnly: isEditing && key == 'openingBalance',
      keyboardType: number
          ? const TextInputType.numberWithOptions(decimal: true)
          : maxLines > 1
          ? TextInputType.multiline
          : TextInputType.text,
      maxLines: maxLines,
      validator: number
          ? (v) => SupplierInput.validate(key, v)
          : required
          ? _requiredValidator
          : null,
      decoration: InputDecoration(
        labelText: required ? '$label *' : label,
        isDense: true,
        filled: true,
        fillColor: colors.surfaceContainerLow,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(9)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(9),
          borderSide: BorderSide(color: colors.outlineVariant),
        ),
      ),
    );
  }

  Widget _dropdown(
    String label,
    String value,
    Map<String, String> options,
    ValueChanged<String> onChanged,
  ) {
    return DropdownButtonFormField<String>(
      initialValue: options.containsKey(value) ? value : options.keys.first,
      decoration: InputDecoration(
        labelText: label,
        isDense: true,
        filled: true,
        fillColor: colors.surfaceContainerLow,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(9)),
      ),
      items: options.entries.map((entry) {
        return DropdownMenuItem(
          value: entry.key,
          child: Text(entry.value, overflow: TextOverflow.ellipsis),
        );
      }).toList(),
      onChanged: (v) {
        if (v != null) onChanged(v);
      },
    );
  }

  Widget _switchTile(
    String title,
    String subtitle,
    bool value,
    ValueChanged<bool> onChanged,
  ) {
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      activeThumbColor: primary,
      title: Text(title, style: TextStyle(fontSize: 13)),
      subtitle: Text(subtitle, style: TextStyle(fontSize: 11)),
      value: value,
      onChanged: onChanged,
    );
  }

  Widget _footer() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: colors.outlineVariant)),
      ),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('إلغاء'),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: BlocBuilder<SupplierBloc, SupplierState>(
              builder: (context, state) {
                return FilledButton.icon(
                  onPressed: state.isSubmitting ? null : _submit,
                  style: FilledButton.styleFrom(
                    backgroundColor: primary,
                    foregroundColor: colors.onPrimary,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                  icon: state.isSubmitting
                      ? SizedBox(
                          width: 17,
                          height: 17,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: colors.onPrimary,
                          ),
                        )
                      : Icon(Icons.save_outlined),
                  label: Text(
                    state.isSubmitting
                        ? 'جارٍ الحفظ'
                        : isEditing
                        ? 'حفظ التعديلات'
                        : 'إضافة المورد',
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
