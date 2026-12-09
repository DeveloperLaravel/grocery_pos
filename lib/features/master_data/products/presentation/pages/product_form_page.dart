import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../app/router/app_navigation.dart';
import '../../data/models/product/product_model.dart';
import '../../domain/entities/product/product.dart';
import '../bloc/products_bloc.dart';
import '../bloc/products_event.dart';
import '../bloc/products_state.dart';

class ProductFormPage extends StatefulWidget {
  final int? productId;

  const ProductFormPage({
    super.key,
    this.productId,
  });

  @override
  State<ProductFormPage> createState() => _ProductFormPageState();
}

class _ProductFormPageState extends State<ProductFormPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _baseUnitController = TextEditingController(text: 'piece');
  final _categoryController = TextEditingController();
  final _brandController = TextEditingController();
  final _costController = TextEditingController(text: '0');
  final _saleController = TextEditingController(text: '0');

  String _productType = 'piece';
  bool _allowDecimalQuantity = false;
  bool _isActive = true;
  bool _loadedExistingProduct = false;

  bool get _isEditing => widget.productId != null;

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    _baseUnitController.dispose();
    _categoryController.dispose();
    _brandController.dispose();
    _costController.dispose();
    _saleController.dispose();
    super.dispose();
  }

  void _loadProduct(Product product) {
    _nameController.text = product.name;
    _descriptionController.text = product.description ?? '';
    _baseUnitController.text = product.baseUnit;
    _categoryController.text = product.categoryId?.toString() ?? '';
    _brandController.text = product.brandId?.toString() ?? '';
    _costController.text = product.costPrice.toString();
    _saleController.text = product.salePrice.toString();

    setState(() {
      _productType = product.productType;
      _allowDecimalQuantity = product.allowDecimalQuantity;
      _isActive = product.isActive;
      _loadedExistingProduct = true;
    });
  }

  Future<void> _openProductUnits() async {
    final productId = widget.productId;
    if (productId == null) return;

    await AppNavigation.productUnits(
      context,
      productId: productId,
      productName: _nameController.text.trim(),
    );

    if (!mounted) return;
    context.read<ProductsBloc>().add(
          ProductsEvent.getById(id: productId),
        );
  }

  String? _validateNumber(String? value, {required String label}) {
    final normalized = value?.trim() ?? '';
    if (normalized.isEmpty) return '$label مطلوب';

    final number = double.tryParse(normalized);
    if (number == null || !number.isFinite || number < 0) {
      return 'أدخل قيمة صحيحة لـ$label';
    }
    return null;
  }

  String? _validateOptionalId(String? value, {required String label}) {
    final normalized = value?.trim() ?? '';
    if (normalized.isEmpty) return null;

    final id = int.tryParse(normalized);
    if (id == null || id <= 0) {
      return 'أدخل رقم $label صحيحاً';
    }
    return null;
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    final bloc = context.read<ProductsBloc>();
    final existing = _isEditing ? bloc.state.selectedProduct : null;
    if (_isEditing && (existing == null || existing.id != widget.productId)) {
      _showMessage('تعذر تحميل بيانات المنتج', isError: true);
      return;
    }

    final now = DateTime.now();
    final product = ProductModel(
      id: existing?.id ?? 0,
      name: _nameController.text.trim(),
      description: _descriptionController.text.trim().isEmpty
          ? null
          : _descriptionController.text.trim(),
      categoryId: int.tryParse(_categoryController.text.trim()),
      brandId: int.tryParse(_brandController.text.trim()),
      productType: _productType,
      baseUnit: _baseUnitController.text.trim(),
      allowDecimalQuantity: _allowDecimalQuantity,
      costPrice: double.parse(_costController.text.trim()),
      salePrice: double.parse(_saleController.text.trim()),
      quantity: existing?.quantity ?? 0,
      isActive: _isActive,
      createdAt: existing?.createdAt ?? now,
      updatedAt: now,
    );

    if (_isEditing) {
      bloc.add(ProductsEvent.update(
        id: widget.productId!,
        product: product,
      ));
    } else {
      bloc.add(ProductsEvent.createWithBaseUnit(
        product: product,
        unitName: _baseUnitController.text.trim(),
      ));
    }
  }

  void _showMessage(String message, {required bool isError}) {
    final colors = Theme.of(context).colorScheme;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: isError ? colors.error : colors.primary,
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return BlocConsumer<ProductsBloc, ProductsState>(
      listenWhen: (previous, current) =>
          previous.selectedProduct != current.selectedProduct ||
          previous.successMessage != current.successMessage ||
          previous.errorMessage != current.errorMessage,
      listener: (context, state) {
        final product = state.selectedProduct;
        if (_isEditing &&
            !_loadedExistingProduct &&
            product != null &&
            product.id == widget.productId) {
          _loadProduct(product);
        }

        if (state.successMessage != null && mounted) {
          AppNavigation.back(context);
        } else if (state.errorMessage != null) {
          _showMessage(state.errorMessage!, isError: true);
        }
      },
      builder: (context, state) {
        final missingProduct = _isEditing &&
            !_loadedExistingProduct &&
            !state.isLoading &&
            state.status != ProductsStatus.initial;
        final waitingForProduct =
            _isEditing && !_loadedExistingProduct && !missingProduct;

        return Scaffold(
          appBar: AppBar(
            title: Text(_isEditing ? 'تعديل المنتج' : 'إضافة منتج'),
          ),
          body: missingProduct
              ? Center(
                  child: Text(state.errorMessage ?? 'المنتج غير موجود'),
                )
              : waitingForProduct
                  ? const Center(child: CircularProgressIndicator())
                  : Form(
                      key: _formKey,
                      child: ListView(
                        padding: const EdgeInsets.all(20),
                        children: [
                          TextFormField(
                            controller: _nameController,
                            textInputAction: TextInputAction.next,
                            decoration: const InputDecoration(
                              labelText: 'اسم المنتج',
                              border: OutlineInputBorder(),
                            ),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'اسم المنتج مطلوب';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 14),
                          TextFormField(
                            controller: _descriptionController,
                            minLines: 2,
                            maxLines: 4,
                            decoration: const InputDecoration(
                              labelText: 'الوصف',
                              border: OutlineInputBorder(),
                            ),
                          ),
                          const SizedBox(height: 14),
                          DropdownButtonFormField<String>(
                            // ignore: deprecated_member_use
                            value: _productType,
                            decoration: const InputDecoration(
                              labelText: 'نوع المنتج',
                              border: OutlineInputBorder(),
                            ),
                            items: const [
                              DropdownMenuItem(
                                value: 'piece',
                                child: Text('قطعة'),
                              ),
                              DropdownMenuItem(
                                value: 'weight',
                                child: Text('وزني'),
                              ),
                              DropdownMenuItem(
                                value: 'volume',
                                child: Text('حجمي'),
                              ),
                            ],
                            onChanged: (value) {
                              if (value != null) {
                                setState(() => _productType = value);
                              }
                            },
                          ),
                          const SizedBox(height: 14),
                          TextFormField(
                            controller: _baseUnitController,
                            readOnly: _isEditing,
                            decoration: InputDecoration(
                              labelText: 'الوحدة الأساسية',
                              helperText: _isEditing
                                  ? 'تُدار الوحدة الأساسية من صفحة وحدات المنتج'
                                  : null,
                              suffixIcon: _isEditing
                                  ? IconButton(
                                      tooltip: 'إدارة وحدات المنتج',
                                      onPressed: _openProductUnits,
                                      icon: const Icon(
                                        Icons.open_in_new_rounded,
                                      ),
                                    )
                                  : null,
                              border: const OutlineInputBorder(),
                            ),
                            validator: (value) {
                              if (value == null || value.trim().isEmpty) {
                                return 'الوحدة الأساسية مطلوبة';
                              }
                              return null;
                            },
                          ),
                          const SizedBox(height: 14),
                          Row(
                            children: [
                              Expanded(
                                child: TextFormField(
                                  controller: _costController,
                                  keyboardType:
                                      const TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                                  inputFormatters: [
                                    FilteringTextInputFormatter.allow(
                                      RegExp(r'^\d*\.?\d*$'),
                                    ),
                                  ],
                                  decoration: const InputDecoration(
                                    labelText: 'سعر التكلفة',
                                    border: OutlineInputBorder(),
                                  ),
                                  validator: (value) => _validateNumber(
                                    value,
                                    label: 'سعر التكلفة',
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: TextFormField(
                                  controller: _saleController,
                                  keyboardType:
                                      const TextInputType.numberWithOptions(
                                    decimal: true,
                                  ),
                                  inputFormatters: [
                                    FilteringTextInputFormatter.allow(
                                      RegExp(r'^\d*\.?\d*$'),
                                    ),
                                  ],
                                  decoration: const InputDecoration(
                                    labelText: 'سعر البيع',
                                    border: OutlineInputBorder(),
                                  ),
                                  validator: (value) => _validateNumber(
                                    value,
                                    label: 'سعر البيع',
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          // Stock thresholds are managed by ProductStocks.
                            TextFormField(
                              controller: TextEditingController(text: '0'),
                            keyboardType: const TextInputType.numberWithOptions(
                              decimal: true,
                            ),
                            inputFormatters: [
                              FilteringTextInputFormatter.allow(
                                RegExp(r'^\d*\.?\d*$'),
                              ),
                            ],
                            decoration: const InputDecoration(
                              labelText: 'حد إعادة الطلب',
                              border: OutlineInputBorder(),
                            ),
                            validator: (value) => _validateNumber(
                              value,
                              label: 'حد إعادة الطلب',
                            ),
                          ),
                          const SizedBox(height: 14),
                          ],
                       
                          Row(
                            children: [
                              Expanded(
                                child: TextFormField(
                                  controller: _categoryController,
                                  keyboardType: TextInputType.number,
                                  decoration: const InputDecoration(
                                    labelText: 'رقم التصنيف (اختياري)',
                                    border: OutlineInputBorder(),
                                  ),
                                  validator: (value) => _validateOptionalId(
                                    value,
                                    label: 'التصنيف',
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: TextFormField(
                                  controller: _brandController,
                                  keyboardType: TextInputType.number,
                                  decoration: const InputDecoration(
                                    labelText: 'رقم العلامة (اختياري)',
                                    border: OutlineInputBorder(),
                                  ),
                                  validator: (value) => _validateOptionalId(
                                    value,
                                    label: 'العلامة التجارية',
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SwitchListTile(
                            contentPadding: EdgeInsets.zero,
                            title: const Text('السماح بالكمية العشرية'),
                            value: _allowDecimalQuantity,
                            onChanged: (value) {
                              setState(() => _allowDecimalQuantity = value);
                            },
                          ),
                          SwitchListTile(
                            contentPadding: EdgeInsets.zero,
                            title: const Text('منتج نشط'),
                            value: _isActive,
                            onChanged: (value) {
                              setState(() => _isActive = value);
                            },
                          ),
                          const SizedBox(height: 20),
                          FilledButton.icon(
                            onPressed: state.isSubmitting ? null : _save,
                            icon: state.isSubmitting
                                ? const SizedBox.square(
                                    dimension: 18,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                    ),
                                  )
                                : const Icon(Icons.save_outlined),
                            label: Text(
                              state.isSubmitting ? 'جارٍ الحفظ...' : 'حفظ',
                            ),
                          ),
                          if (state.errorMessage != null) ...[
                            const SizedBox(height: 12),
                            Text(
                              state.errorMessage!,
                              style: TextStyle(color: colors.error),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ],
                      ),
                    ),
        );
      },
    );
  }
}
