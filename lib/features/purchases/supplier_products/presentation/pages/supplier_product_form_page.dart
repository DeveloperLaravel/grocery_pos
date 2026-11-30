import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../master_data/products/presentation/bloc/products_bloc.dart';
import '../../../../master_data/products/presentation/bloc/products_state.dart';
import '../../domain/entities/supplier_product.dart';
import '../bloc/supplier_products_bloc.dart';
import '../bloc/supplier_products_event.dart';
import '../bloc/supplier_products_state.dart';

class SupplierProductFormPage extends StatefulWidget {
  final int supplierId;
  final SupplierProduct? product;

  const SupplierProductFormPage({
    super.key,
    required this.supplierId,
    this.product,
  });

  bool get isEditing => product != null;

  @override
  State<SupplierProductFormPage> createState() =>
      _SupplierProductFormPageState();
}

class _SupplierProductFormPageState extends State<SupplierProductFormPage> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _unitIdController;
  late final TextEditingController _codeController;
  late final TextEditingController _barcodeController;
  late final TextEditingController _purchasePriceController;
  late final TextEditingController _minimumQuantityController;
  late final TextEditingController _maximumQuantityController;
  late final TextEditingController _deliveryDaysController;
  late final TextEditingController _lastPriceController;
  late final TextEditingController _notesController;

  bool _isPreferred = false;
  bool _isActive = true;
  bool _isSubmitting = false;
  int? _selectedProductId;

  DateTime? _lastPurchaseAt;

  @override
  void initState() {
    super.initState();

    final product = widget.product;

    _selectedProductId = product?.productId;

    _unitIdController = TextEditingController(
      text: product?.productUnitId?.toString() ?? '',
    );

    _codeController = TextEditingController(
      text: product?.supplierProductCode ?? '',
    );

    _barcodeController = TextEditingController(
      text: product?.supplierBarcode ?? '',
    );

    _purchasePriceController = TextEditingController(
      text: product?.purchasePrice.toString() ?? '0',
    );

    _minimumQuantityController = TextEditingController(
      text: product?.minimumOrderQuantity.toString() ?? '1',
    );

    _maximumQuantityController = TextEditingController(
      text: product?.maximumOrderQuantity.toString() ?? '0',
    );

    _deliveryDaysController = TextEditingController(
      text: product?.deliveryDays.toString() ?? '0',
    );

    _lastPriceController = TextEditingController(
      text: product?.lastPurchasedPrice.toString() ?? '0',
    );

    _notesController = TextEditingController(
      text: product?.notes ?? '',
    );

    _isPreferred = product?.isPreferred ?? false;
    _isActive = product?.isActive ?? true;
    _lastPurchaseAt = product?.lastPurchaseAt;
  }

  @override
  void dispose() {
    _unitIdController.dispose();
    _codeController.dispose();
    _barcodeController.dispose();
    _purchasePriceController.dispose();
    _minimumQuantityController.dispose();
    _maximumQuantityController.dispose();
    _deliveryDaysController.dispose();
    _lastPriceController.dispose();
    _notesController.dispose();
    super.dispose();
  }

  double _number(TextEditingController controller, {double fallback = 0}) {
    return double.tryParse(controller.text.trim()) ?? fallback;
  }

  int? _optionalInt(TextEditingController controller) {
    final value = controller.text.trim();
    if (value.isEmpty) return null;
    return int.tryParse(value);
  }

  String? _requiredNumber(
    String? value, {
    bool allowZero = true,
  }) {
    final number = double.tryParse(value?.trim() ?? '');

    if (number == null || !number.isFinite) {
      return 'أدخل رقماً صالحاً';
    }

    if (allowZero ? number < 0 : number <= 0) {
      return allowZero
          ? 'لا يمكن أن تكون القيمة سالبة'
          : 'يجب أن تكون القيمة أكبر من صفر';
    }

    return null;
  }

  Future<void> _selectPurchaseDate() async {
    final selected = await showDatePicker(
      context: context,
      initialDate: _lastPurchaseAt ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
      helpText: 'تاريخ آخر عملية شراء',
    );

    if (selected != null) {
      setState(() {
        _lastPurchaseAt = selected;
      });
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final productId = _selectedProductId;
    if (productId == null || productId <= 0) {
      _showError('معرّف المنتج غير صالح');
      return;
    }

    final unitId = _optionalInt(_unitIdController);

    if (unitId != null && unitId <= 0) {
      _showError('معرّف الوحدة غير صالح');
      return;
    }

    final product = SupplierProduct(
      id: widget.product?.id ?? 0,
      supplierId: widget.supplierId,
      productId: productId,
      productUnitId: unitId,
      supplierProductCode: _codeController.text.trim().isEmpty
          ? null
          : _codeController.text.trim(),
      supplierBarcode: _barcodeController.text.trim().isEmpty
          ? null
          : _barcodeController.text.trim(),
      purchasePrice: _number(_purchasePriceController),
      minimumOrderQuantity: _number(_minimumQuantityController),
      maximumOrderQuantity: _number(_maximumQuantityController),
      deliveryDays: int.tryParse(_deliveryDaysController.text.trim()) ?? 0,
      isPreferred: _isPreferred,
      isActive: _isActive,
      lastPurchaseAt: _lastPurchaseAt,
      lastPurchasedPrice: _number(_lastPriceController),
      notes: _notesController.text.trim().isEmpty
          ? null
          : _notesController.text.trim(),
      createdAt: widget.product?.createdAt,
      updatedAt: DateTime.now(),
    );

    setState(() {
      _isSubmitting = true;
    });

    final bloc = context.read<SupplierProductsBloc>();

    bloc.add(
      widget.isEditing
          ? SupplierProductsEvent.update(product: product)
          : SupplierProductsEvent.insert(product: product),
    );
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Theme.of(context).colorScheme.error,
      ),
    );
  }

  Widget _sectionTitle(String title, IconData icon) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 14, top: 8),
      child: Row(
        children: [
          Icon(icon, color: colors.primary),
          const SizedBox(width: 8),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
          ),
        ],
      ),
    );
  }

  Widget _productPicker() {
    return BlocBuilder<ProductsBloc, ProductsState>(
      builder: (context, state) {
        final products = state.products;
        final selectedProductExists =
            products.any((product) => product.id == _selectedProductId);
        final items = <DropdownMenuItem<int>>[
          if (_selectedProductId != null && !selectedProductExists)
            DropdownMenuItem(
              value: _selectedProductId,
              child: Text('المنتج رقم $_selectedProductId'),
            ),
          ...products.map(
            (product) => DropdownMenuItem(
              value: product.id,
              child: Text(
                product.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ];

        return DropdownButtonFormField<int>(
          initialValue: _selectedProductId,
          decoration: InputDecoration(
            labelText: 'المنتج',
            prefixIcon: const Icon(Icons.inventory_2_outlined),
            helperText: state.isLoading ? 'جارٍ تحميل المنتجات...' : null,
            errorMaxLines: 2,
          ),
          items: items,
          onChanged: widget.isEditing
              ? null
              : (value) => setState(() => _selectedProductId = value),
          validator: (value) =>
              value == null ? 'اختر منتجاً من دليل المنتجات' : null,
        );
      },
    );
  }

  Widget _field({
    required String label,
    required TextEditingController controller,
    String? hint,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
    IconData? icon,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      inputFormatters: keyboardType ==
              const TextInputType.numberWithOptions(
                decimal: true,
              )
          ? [
              FilteringTextInputFormatter.allow(
                RegExp(r'^\d*\.?\d*'),
              ),
            ]
          : null,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: icon == null ? null : Icon(icon),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SupplierProductsBloc, SupplierProductsState>(
      listenWhen: (previous, current) =>
          previous.isSaving != current.isSaving ||
          previous.successMessage != current.successMessage ||
          previous.errorMessage != current.errorMessage,
      listener: (context, state) {
        if (!mounted) return;

        if (state.isSaving) {
          setState(() => _isSubmitting = true);
        }

        if (!state.isSaving) {
          setState(() => _isSubmitting = false);
        }

        if (state.successMessage != null) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.successMessage!)),
          );

          context.read<SupplierProductsBloc>().add(
                const SupplierProductsEvent.clearMessages(),
              );

          Navigator.of(context).pop(true);
        } else if (state.errorMessage != null) {
          _showError(state.errorMessage!);

          context.read<SupplierProductsBloc>().add(
                const SupplierProductsEvent.clearMessages(),
              );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            widget.isEditing ? 'تعديل منتج المورد' : 'إضافة منتج للمورد',
          ),
        ),
        body: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _sectionTitle(
                'بيانات المنتج',
                Icons.inventory_2_outlined,
              ),
              _productPicker(),
              const SizedBox(height: 12),
              _field(
                label: 'معرّف وحدة المنتج (اختياري)',
                controller: _unitIdController,
                keyboardType: TextInputType.number,
                icon: Icons.scale_outlined,
              ),
              const SizedBox(height: 22),
              _sectionTitle(
                'أكواد المورد',
                Icons.qr_code,
              ),
              _field(
                label: 'كود المنتج لدى المورد',
                controller: _codeController,
                icon: Icons.tag,
              ),
              const SizedBox(height: 12),
              _field(
                label: 'باركود المورد',
                controller: _barcodeController,
                icon: Icons.qr_code_scanner,
              ),
              const SizedBox(height: 22),
              _sectionTitle(
                'أسعار الشراء',
                Icons.payments_outlined,
              ),
              _field(
                label: 'سعر الشراء',
                controller: _purchasePriceController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: _requiredNumber,
              ),
              const SizedBox(height: 12),
              _field(
                label: 'آخر سعر شراء',
                controller: _lastPriceController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: _requiredNumber,
              ),
              const SizedBox(height: 22),
              _sectionTitle(
                'كميات الطلب والتوصيل',
                Icons.local_shipping_outlined,
              ),
              _field(
                label: 'الحد الأدنى للطلب',
                controller: _minimumQuantityController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: (value) => _requiredNumber(
                  value,
                  allowZero: false,
                ),
              ),
              const SizedBox(height: 12),
              _field(
                label: 'الحد الأعلى للطلب (0 = غير محدد)',
                controller: _maximumQuantityController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                validator: (value) => _requiredNumber(value),
              ),
              const SizedBox(height: 12),
              _field(
                label: 'مدة التوصيل بالأيام',
                controller: _deliveryDaysController,
                keyboardType: TextInputType.number,
                validator: (value) {
                  final days = int.tryParse(value?.trim() ?? '');
                  if (days == null || days < 0) {
                    return 'أدخل مدة توصيل صحيحة';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 22),
              _sectionTitle(
                'آخر عملية شراء',
                Icons.history,
              ),
              OutlinedButton.icon(
                onPressed: _selectPurchaseDate,
                icon: const Icon(Icons.calendar_month),
                label: Text(
                  _lastPurchaseAt == null
                      ? 'تحديد تاريخ آخر شراء'
                      : '${_lastPurchaseAt!.year}/${_lastPurchaseAt!.month}/${_lastPurchaseAt!.day}',
                ),
              ),
              const SizedBox(height: 22),
              _sectionTitle(
                'إعدادات المورد',
                Icons.settings_outlined,
              ),
              SwitchListTile(
                value: _isPreferred,
                onChanged: (value) {
                  setState(() => _isPreferred = value);
                },
                title: const Text('المورد المفضل'),
                subtitle: const Text(
                  'تحديد هذا المورد كمورد مفضل للمنتج',
                ),
                contentPadding: EdgeInsets.zero,
              ),
              SwitchListTile(
                value: _isActive,
                onChanged: (value) {
                  setState(() => _isActive = value);
                },
                title: const Text('نشط'),
                subtitle: const Text(
                  'السماح بالتعامل مع هذا المنتج من المورد',
                ),
                contentPadding: EdgeInsets.zero,
              ),
              const SizedBox(height: 16),
              _field(
                label: 'ملاحظات',
                controller: _notesController,
                icon: Icons.notes,
              ),
              const SizedBox(height: 28),
              SizedBox(
                height: 52,
                child: FilledButton.icon(
                  onPressed: _isSubmitting ? null : _save,
                  icon: _isSubmitting
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                          ),
                        )
                      : const Icon(Icons.save_outlined),
                  label: Text(
                    _isSubmitting
                        ? 'جارٍ الحفظ...'
                        : widget.isEditing
                            ? 'حفظ التعديلات'
                            : 'إضافة المنتج',
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
