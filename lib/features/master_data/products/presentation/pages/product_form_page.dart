import 'package:grocery_pos/features/master_data/products/data/catalog_repository.dart';
import 'package:grocery_pos/features/master_data/products/presentation/widgets/catalog_dialogs.dart';
import 'package:grocery_pos/features/master_data/products/presentation/widgets/classification_panel.dart';
import 'package:grocery_pos/features/master_data/products/presentation/widgets/draft_photos.dart';
import 'package:grocery_pos/core/services/product_media.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../brands/presentation/brand/brand_bloc.dart';
import '../../../brands/presentation/brand/brand_event.dart';
import '../../../brands/presentation/brand/brand_state.dart';
import '../../../categories/presentation/bloc/category_bloc.dart';
import '../../../categories/presentation/bloc/category_event.dart';
import '../../../categories/presentation/bloc/category_state.dart';
import '../../data/models/product/product_model.dart';
import '../../domain/entities/product/product.dart';
import '../bloc/products_bloc.dart';
import '../bloc/products_event.dart';
import '../bloc/products_state.dart';

class ProductFormPage extends StatefulWidget {
  final int? productId;

  const ProductFormPage({super.key, this.productId});

  @override
  State<ProductFormPage> createState() => _ProductFormPageState();
}

class _ProductFormPageState extends State<ProductFormPage> {
  final _barcode = TextEditingController();
  final _minimum = TextEditingController();
  ProductOptions? options;
  int? store;
  final photos = <String>[];
  bool importing = false;
  bool editUnits = false;
  String? optionError;
  Future<void> loadOptions() async {
    try {
      final data = await context.read<ProductsBloc>().catalog.options(
        widget.productId,
      );
      if (!mounted) return;
      setState(() {
        options = data;
        _barcode.text = data.barcode;
        chooseStore(data.mainStore);
      });
    } catch (e) {
      if (mounted) setState(() => optionError = e.toString());
    }
  }

  void chooseStore(int? id) {
    store = id;
    _minimum.text = options?.limits[id]?.toString() ?? '';
  }

  Future<void> addPhotos(List<String> paths) async {
    if (importing) return;
    setState(() => importing = true);
    try {
      for (final path in paths) {
        final stored = await ProductMedia.store(path);
        if (!mounted) return;
        photos.add(stored);
      }
    } catch (e) {
      if (mounted) _showMessage('$e', isError: true);
    } finally {
      if (mounted) setState(() => importing = false);
    }
  }

  Future<void> addGroup(bool brand) async {
    final id = await editClassification(context, brand);
    if (mounted && id != null) {
      setState(() {
        if (brand) {
          _brandId = id;
        } else {
          _categoryId = id;
        }
      });
    }
  }

  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _baseUnitController = TextEditingController(text: 'piece');
  final _costController = TextEditingController(text: '0');
  final _saleController = TextEditingController(text: '0');

  String _productType = 'piece';
  int? _categoryId;
  int? _brandId;
  bool _allowDecimalQuantity = false;
  bool _isActive = true;
  bool _loadedExistingProduct = false;

  bool get _isEditing => widget.productId != null;

  @override
  void initState() {
    super.initState();
    loadOptions();
    context.read<CategoryBloc>()
      ..add(const CategoryEvent.loadRequested())
      ..add(const CategoryEvent.watchRequested());
    context.read<BrandBloc>()
      ..add(const BrandEvent.loadRequested())
      ..add(const BrandEvent.watchRequested());
  }

  @override
  void dispose() {
    _barcode.dispose();
    _minimum.dispose();
    _nameController.dispose();
    _descriptionController.dispose();
    _baseUnitController.dispose();
    _costController.dispose();
    _saleController.dispose();
    super.dispose();
  }

  void _loadProduct(Product product) {
    _nameController.text = product.name;
    _descriptionController.text = product.description ?? '';
    _baseUnitController.text = product.baseUnit;
    _categoryId = product.categoryId;
    _brandId = product.brandId;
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
    await unitEditor(context, productId, _nameController.text);
    if (mounted) {
      context.read<ProductsBloc>().add(ProductsEvent.getById(id: productId));
    }
  }

  String? _validateNumber(String? value, String label) {
    final number = double.tryParse(value?.trim() ?? '');
    if (number == null || !number.isFinite || number < 0) {
      return 'أدخل قيمة صحيحة لـ $label';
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
      categoryId: _categoryId,
      brandId: _brandId,
      productType: _productType,
      baseUnit: _baseUnitController.text.trim(),
      allowDecimalQuantity: _allowDecimalQuantity,
      costPrice: double.parse(_costController.text.trim()),
      salePrice: double.parse(_saleController.text.trim()),
      minStock: existing?.minStock ?? 5,
      quantity: existing?.quantity ?? 0,
      isActive: _isActive,
      createdAt: existing?.createdAt ?? now,
      updatedAt: now,
    );

    final changes = (
      barcode: _barcode.text.trim() == options?.barcode
          ? ''
          : _barcode.text.trim(),
      store: store,
      minimum: double.tryParse(_minimum.text),
      photos: List<String>.of(photos),
    );
    if (_isEditing) {
      bloc.add(
        ProductsEvent.update(
          changes: changes,
          id: widget.productId!,
          product: product,
        ),
      );
    } else {
      bloc.add(
        ProductsEvent.createWithBaseUnit(
          changes: changes,
          product: product,
          unitName: _baseUnitController.text.trim(),
        ),
      );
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
      listener: (context, state) async {
        if (_isEditing &&
            !_loadedExistingProduct &&
            state.selectedProduct?.id == widget.productId) {
          _loadProduct(state.selectedProduct!);
        }
        if (_loadedExistingProduct && state.selectedProduct != null) {
          _baseUnitController.text = state.selectedProduct!.baseUnit;
        }
        if (state.successMessage != null) {
          if (editUnits && state.lastInsertedId != null) {
            await unitEditor(
              context,
              state.lastInsertedId!,
              _nameController.text,
            );
            if (!context.mounted) return;
          }
          Navigator.pop(context);
        } else if (state.errorMessage != null) {
          _showMessage(state.errorMessage!, isError: true);
        }
      },
      builder: (context, state) {
        final waiting = _isEditing && !_loadedExistingProduct;
        final missing =
            waiting &&
            !state.isLoading &&
            state.status == ProductsStatus.failure;
        return Scaffold(
          appBar: AppBar(
            title: Text(_isEditing ? 'تعديل المنتج' : 'إضافة منتج'),
          ),
          body: optionError != null
              ? Center(child: Text(optionError!))
              : options == null
              ? const Center(child: CircularProgressIndicator())
              : missing
              ? Center(child: Text(state.errorMessage ?? 'المنتج غير موجود'))
              : waiting
              ? const Center(child: CircularProgressIndicator())
              : Form(
                  key: _formKey,
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _textField(
                          controller: _nameController,
                          label: 'اسم المنتج',
                          icon: Icons.inventory_2_outlined,
                          required: true,
                        ),
                        const SizedBox(height: 14),
                        _textField(
                          controller: _descriptionController,
                          label: 'الوصف',
                          icon: Icons.description_outlined,
                          maxLines: 3,
                        ),
                        const SizedBox(height: 14),

                        _textField(
                          controller: _barcode,
                          label:
                              'الباركود الافتراضي • يحتفظ النظام بالأكواد السابقة',
                          icon: Icons.barcode_reader,
                        ),
                        if (_isEditing)
                          TextButton(
                            onPressed: () async {
                              await barcodeEditor(
                                context,
                                widget.productId!,
                                _nameController.text,
                              );
                              if (context.mounted) {
                                final data = await context
                                    .read<ProductsBloc>()
                                    .catalog
                                    .options(widget.productId);
                                if (mounted) {
                                  setState(() {
                                    options = data;
                                    _barcode.text = data.barcode;
                                  });
                                }
                              }
                            },
                            child: Text(
                              'كود المنتج #${widget.productId} • إدارة الباركود',
                            ),
                          ),
                        const SizedBox(height: 14),
                        _buildClassificationFields(),
                        const SizedBox(height: 14),
                        DropdownButtonFormField<String>(
                          // ignore: deprecated_member_use
                          value: _productType,
                          decoration: const InputDecoration(
                            labelText: 'نوع المنتج',
                            prefixIcon: Icon(Icons.category_outlined),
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
                          onChanged: (value) =>
                              setState(() => _productType = value!),
                        ),
                        const SizedBox(height: 14),
                        _textField(
                          controller: _baseUnitController,
                          label: 'الوحدة الأساسية',
                          icon: Icons.straighten_outlined,
                          readOnly: _isEditing,
                          suffixIcon: _isEditing
                              ? IconButton(
                                  tooltip: 'إدارة وحدات المنتج',
                                  onPressed: _openProductUnits,
                                  icon: const Icon(Icons.open_in_new),
                                )
                              : null,
                          required: true,
                        ),
                        const SizedBox(height: 14),
                        Row(
                          children: [
                            Expanded(
                              child: _priceField(
                                _costController,
                                'سعر التكلفة',
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _priceField(_saleController, 'سعر البيع'),
                            ),
                          ],
                        ),

                        const SizedBox(height: 16),
                        if (store != null)
                          Row(
                            children: [
                              Expanded(
                                child: DropdownButtonFormField<int>(
                                  initialValue: store,
                                  isExpanded: true,
                                  decoration: const InputDecoration(
                                    labelText: 'المخزن',
                                  ),
                                  items: [
                                    for (final e in options!.stores.entries)
                                      DropdownMenuItem(
                                        value: e.key,
                                        child: Text(e.value),
                                      ),
                                  ],
                                  onChanged: (v) =>
                                      setState(() => chooseStore(v)),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: TextFormField(
                                  controller: _minimum,
                                  decoration: const InputDecoration(
                                    labelText: 'الحد الأدنى للمخزون',
                                    border: OutlineInputBorder(),
                                  ),
                                  validator: (v) => v == null || v.isEmpty
                                      ? null
                                      : _validateNumber(v, 'الحد الأدنى'),
                                ),
                              ),
                            ],
                          )
                        else
                          const Text('أضف مخزناً نشطاً لتحديد الحد الأدنى'),
                        if (_isEditing)
                          TextButton.icon(
                            icon: const Icon(Icons.photo_library_outlined),
                            label: const Text('إدارة صور المنتج'),
                            onPressed: () =>
                                imageEditor(context, widget.productId!),
                          )
                        else
                          DraftPhotos(
                            photos: photos,
                            importing: importing,
                            addPhotos: addPhotos,
                            primary: (path) => setState(() {
                              photos.remove(path);
                              photos.insert(0, path);
                            }),
                            remove: (path) =>
                                setState(() => photos.remove(path)),
                          ),
                        if (!_isEditing)
                          CheckboxListTile(
                            contentPadding: EdgeInsets.zero,
                            title: const Text(
                              'فتح وحدات البيع والشراء بعد الحفظ',
                            ),
                            value: editUnits,
                            onChanged: (value) =>
                                setState(() => editUnits = value ?? false),
                          ),
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: const Text('السماح بالكمية العشرية'),
                          value: _allowDecimalQuantity,
                          onChanged: (value) =>
                              setState(() => _allowDecimalQuantity = value),
                        ),
                        SwitchListTile(
                          contentPadding: EdgeInsets.zero,
                          title: const Text('منتج نشط'),
                          value: _isActive,
                          onChanged: (value) =>
                              setState(() => _isActive = value),
                        ),
                        const SizedBox(height: 16),
                        FilledButton.icon(
                          onPressed: state.isSubmitting || importing
                              ? null
                              : _save,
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
                ),
        );
      },
    );
  }

  Widget _buildClassificationFields() {
    return Row(
      children: [
        Expanded(
          child: BlocBuilder<CategoryBloc, CategoryState>(
            builder: (context, state) {
              return _selectionField(
                label: 'التصنيف',
                icon: Icons.account_tree_outlined,
                value: _categoryId,
                items: state.categories
                    .where(
                      (category) =>
                          category.isActive || category.id == _categoryId,
                    )
                    .map(
                      (category) => DropdownMenuItem<int>(
                        value: category.id,
                        child: Text(
                          category.name,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    )
                    .toList(),
                hint: state.isLoading
                    ? 'جارٍ تحميل التصنيفات...'
                    : 'اختر التصنيف',
                onChanged: (value) => setState(() => _categoryId = value),
                onClear: _categoryId == null
                    ? null
                    : () => setState(() => _categoryId = null),
              );
            },
          ),
        ),
        IconButton(
          tooltip: 'إضافة تصنيف',
          onPressed: () => addGroup(false),
          icon: const Icon(Icons.add),
        ),
        Expanded(
          child: BlocBuilder<BrandBloc, BrandState>(
            builder: (context, state) {
              return _selectionField(
                label: 'العلامة التجارية',
                icon: Icons.branding_watermark_outlined,
                value: _brandId,
                items: state.brands
                    .where((brand) => brand.isActive || brand.id == _brandId)
                    .map(
                      (brand) => DropdownMenuItem<int>(
                        value: brand.id,
                        child: Text(
                          brand.name,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    )
                    .toList(),
                hint: state.isLoading
                    ? 'جارٍ تحميل العلامات...'
                    : 'اختر العلامة',
                onChanged: (value) => setState(() => _brandId = value),
                onClear: _brandId == null
                    ? null
                    : () => setState(() => _brandId = null),
              );
            },
          ),
        ),
        IconButton(
          tooltip: 'إضافة ماركة',
          onPressed: () => addGroup(true),
          icon: const Icon(Icons.add),
        ),
      ],
    );
  }

  Widget _selectionField({
    required String label,
    required IconData icon,
    required int? value,
    required List<DropdownMenuItem<int>> items,
    required String hint,
    required ValueChanged<int?> onChanged,
    required VoidCallback? onClear,
  }) {
    final hasValue = value != null && items.any((item) => item.value == value);
    return DropdownButtonFormField<int>(
      key: ValueKey((label, hasValue, value)),
      // ignore: deprecated_member_use
      value: hasValue ? value : null,
      isExpanded: true,
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon),
        suffixIcon: onClear == null
            ? null
            : IconButton(onPressed: onClear, icon: const Icon(Icons.clear)),
        border: const OutlineInputBorder(),
      ),
      items: items,
      onChanged: onChanged,
    );
  }

  Widget _textField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    bool required = false,
    bool readOnly = false,
    int maxLines = 1,
    Widget? suffixIcon,
  }) {
    return TextFormField(
      controller: controller,
      readOnly: readOnly,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        suffixIcon: suffixIcon,
        border: const OutlineInputBorder(),
      ),
      validator: required
          ? (value) =>
                value == null || value.trim().isEmpty ? '$label مطلوب' : null
          : null,
    );
  }

  Widget _priceField(TextEditingController controller, String label) {
    return TextFormField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [
        FilteringTextInputFormatter.allow(RegExp(r'^\d*\.?\d*$')),
      ],
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: const Icon(Icons.payments_outlined),
        border: const OutlineInputBorder(),
      ),
      validator: (value) => _validateNumber(value, label),
    );
  }
}
