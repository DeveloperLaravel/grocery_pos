import '../widgets/pack_editor.dart';
import '../widgets/stock_entry.dart';
import '../widgets/stock_actions.dart';
import 'package:grocery_pos/features/master_data/products/domain/entities/catalog.dart';
import 'package:grocery_pos/features/master_data/products/presentation/widgets/catalog_dialogs.dart';
import 'package:grocery_pos/features/master_data/products/presentation/widgets/classification_panel.dart';
import 'package:grocery_pos/features/master_data/products/presentation/widgets/draft_photos.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../brands/presentation/bloc/brand_bloc.dart';
import '../../../brands/presentation/bloc/brand_event.dart';
import '../../../brands/presentation/bloc/brand_state.dart';
import '../../../categories/presentation/bloc/category_bloc.dart';
import '../../../categories/presentation/bloc/category_event.dart';
import '../../../categories/presentation/bloc/category_state.dart';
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
  ProductOptions? get options => context.read<ProductsBloc>().state.options;
  int _seenOptions = 0;
  int? store;
  final stockKey = GlobalKey<StockFieldsState>();
  List<PackDraft> extras = const [];
  List<PackDraft> get packs => _isEditing
      ? [
          for (final u in options!.units)
            if (u.base)
              PackDraft(
                id: u.id,
                name: u.name,
                code: u.code,
                order: u.order,
                base: true,
                preferred: u.preferred,
                cost: double.tryParse(_costController.text) ?? u.cost,
                sale: double.tryParse(_saleController.text) ?? u.sale,
              )
            else
              u,
        ]
      : [
          PackDraft(
            name: _baseUnitController.text.trim(),
            base: true,
            preferred: !extras.any((u) => u.preferred),
            cost: double.tryParse(_costController.text) ?? 0,
            sale: double.tryParse(_saleController.text) ?? 0,
          ),
          ...extras,
        ];
  void refreshDraft() {
    if (mounted) setState(() {});
  }

  void loadOptions() => context.read<ProductsBloc>().add(
    ProductsEvent.loadOptions(widget.productId),
  );

  void chooseStore(int? id) {
    store = id;
    _minimum.text = options?.limits[id]?.toString() ?? '';
  }

  Future<void> addPhotos(List<String> paths) async {
    context.read<ProductsBloc>().add(
      ProductsEvent.importPhotos(List.unmodifiable(paths)),
    );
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
  final _baseUnitController = TextEditingController(text: 'حبة');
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
    for (final c in [_baseUnitController, _costController, _saleController]) {
      c.addListener(refreshDraft);
    }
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
    final before = options?.units.where((u) => u.base).firstOrNull;
    await unitEditor(context, productId, _nameController.text);
    if (!mounted) return;
    final updated = await context.read<ProductsBloc>().optionsFor(productId);
    if (!mounted) return;
    final after = updated.units.where((u) => u.base).firstOrNull;
    if (after != null && after.cost != before?.cost) {
      _costController.text = amountText(after.cost);
    }
    if (after != null && after.sale != before?.sale) {
      _saleController.text = amountText(after.sale);
    }
    if (mounted) {
      loadOptions();
      context.read<ProductsBloc>().add(ProductsEvent.getById(id: productId));
    }
  }

  String? _validateNumber(String? value, String label) {
    final number = double.tryParse(value?.trim() ?? '');
    if (number == null || !number.isFinite || number < 0) {
      return 'أدخل قيمة صحيحة لـ $label';
    }
    if ((number * 1000 - (number * 1000).round()).abs() > 0.000001) {
      return 'أدخل حتى ثلاث خانات عشرية';
    }
    return null;
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    if (_barcode.text.trim().isNotEmpty &&
        packs.any((u) => u.code == _barcode.text.trim()) &&
        _barcode.text.trim() != options?.barcode) {
      _showMessage('الباركود مرتبط بوحدة بالفعل', isError: true);
      return;
    }
    final bloc = context.read<ProductsBloc>();
    final existing = _isEditing ? bloc.state.selectedProduct : null;
    if (_isEditing && (existing == null || existing.id != widget.productId)) {
      _showMessage('تعذر تحميل بيانات المنتج', isError: true);
      return;
    }

    final now = DateTime.now();
    final product = ProductDraft(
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

    if (!_isEditing) {
      try {
        PackDraft.validate(packs, _allowDecimalQuantity);
      } catch (e) {
        _showMessage(e.toString(), isError: true);
        return;
      }
    }
    final changes = CatalogChanges(
      units: _isEditing ? null : List.unmodifiable(packs),
      opening: options!.untouched ? stockKey.currentState?.entry : null,
      barcode: _barcode.text.trim() == options?.barcode
          ? ''
          : _barcode.text.trim(),
      store: store,
      minimum: double.tryParse(_minimum.text),
      photos: bloc.state.draftPhotos,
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
          previous.optionsRevision != current.optionsRevision ||
          previous.selectedProduct != current.selectedProduct ||
          previous.successMessage != current.successMessage ||
          previous.errorMessage != current.errorMessage,
      listener: (context, state) async {
        final data = state.options;
        if (_seenOptions != state.optionsRevision &&
            data != null &&
            state.optionsError == null) {
          _barcode.text = data.barcode;
          if (_seenOptions == 0) chooseStore(data.mainStore);
          _seenOptions = state.optionsRevision;
        }
        if (_isEditing &&
            !_loadedExistingProduct &&
            state.selectedProduct?.id == widget.productId) {
          _loadProduct(state.selectedProduct!);
        }
        if (_loadedExistingProduct && state.selectedProduct != null) {
          _baseUnitController.text = state.selectedProduct!.baseUnit;
        }
        if (state.successMessage != null) {
          _showMessage(state.successMessage!, isError: false);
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
          bottomNavigationBar: options == null || waiting
              ? null
              : SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: OverflowBar(
                      spacing: 12,
                      children: [
                        TextButton(
                          onPressed: state.isSubmitting
                              ? null
                              : () => Navigator.pop(context),
                          child: const Text('إلغاء'),
                        ),
                        FilledButton.icon(
                          onPressed: state.isSubmitting || state.importing
                              ? null
                              : _save,
                          icon: const Icon(Icons.save_outlined),
                          label: Text(
                            state.isSubmitting ? 'جارٍ الحفظ...' : 'حفظ',
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
          body: state.optionsError != null
              ? Center(
                  child: TextButton(
                    onPressed: loadOptions,
                    child: const Text('تعذر تحميل المخازن • إعادة المحاولة'),
                  ),
                )
              : options == null
              ? const Center(child: CircularProgressIndicator())
              : missing
              ? Center(child: Text(state.errorMessage ?? 'المنتج غير موجود'))
              : waiting
              ? const Center(child: CircularProgressIndicator())
              : Form(
                  key: _formKey,
                  child: LayoutBuilder(
                    builder: (context, size) {
                      final wide = size.maxWidth >= 850;
                      final cost = double.tryParse(_costController.text) ?? 0,
                          sale = double.tryParse(_saleController.text) ?? 0;
                      Widget section(
                        String title,
                        IconData icon,
                        List<Widget> children,
                      ) => Card(
                        clipBehavior: Clip.antiAlias,
                        child: ExpansionTile(
                          initiallyExpanded: true,
                          maintainState: true,
                          leading: Icon(icon),
                          title: Text(title),
                          childrenPadding: const EdgeInsets.all(14),
                          children: [
                            for (final child in children)
                              Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: SizedBox(
                                  width: double.infinity,
                                  child: child,
                                ),
                              ),
                          ],
                        ),
                      );
                      final info = section(
                        'معلومات المنتج',
                        Icons.inventory_2_outlined,
                        [
                          _textField(
                            controller: _nameController,
                            label: 'اسم المنتج',
                            icon: Icons.inventory_2_outlined,
                            required: true,
                          ),
                          _buildClassificationFields(),
                          _textField(
                            controller: _barcode,
                            label: 'الباركود الافتراضي',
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
                                if (mounted) loadOptions();
                              },
                              child: const Text('إدارة الباركود'),
                            ),
                          _textField(
                            controller: _descriptionController,
                            label: 'الوصف',
                            icon: Icons.description_outlined,
                            maxLines: 2,
                          ),
                          if (_isEditing)
                            TextButton.icon(
                              icon: const Icon(Icons.photo_library_outlined),
                              label: const Text('إدارة صور المنتج'),
                              onPressed: () =>
                                  imageEditor(context, widget.productId!),
                            )
                          else
                            DraftPhotos(
                              photos: state.draftPhotos,
                              importing: state.importing,
                              addPhotos: addPhotos,
                              primary: (path) => context
                                  .read<ProductsBloc>()
                                  .add(ProductsEvent.primaryPhoto(path)),
                              remove: (path) => context
                                  .read<ProductsBloc>()
                                  .add(ProductsEvent.removePhoto(path)),
                            ),
                          SwitchListTile(
                            contentPadding: EdgeInsets.zero,
                            title: const Text('منتج نشط'),
                            value: _isActive,
                            onChanged: (v) => setState(() => _isActive = v),
                          ),
                        ],
                      );
                      final units = section(
                        'نوع المنتج والوحدات',
                        Icons.straighten,
                        [
                          DropdownButtonFormField<String>(
                            initialValue: _productType,
                            decoration: const InputDecoration(
                              labelText: 'نوع المنتج',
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
                            onChanged: _isEditing && !options!.untouched
                                ? null
                                : (v) => setState(() {
                                    _productType = v!;
                                    if (!_isEditing) {
                                      _baseUnitController.text =
                                          packSuggestions[v]!.first;
                                      _allowDecimalQuantity = v != 'piece';
                                    }
                                  }),
                          ),
                          _textField(
                            controller: _baseUnitController,
                            label: 'الوحدة الأساسية',
                            icon: Icons.straighten,
                            readOnly: _isEditing,
                            required: true,
                          ),
                          if (!_isEditing)
                            Wrap(
                              spacing: 6,
                              children: [
                                for (final name
                                    in packSuggestions[_productType]!)
                                  ChoiceChip(
                                    label: Text(name),
                                    selected: _baseUnitController.text == name,
                                    onSelected: (_) =>
                                        _baseUnitController.text = name,
                                  ),
                              ],
                            ),
                          SwitchListTile(
                            contentPadding: EdgeInsets.zero,
                            title: const Text('السماح بالكمية العشرية'),
                            value: _allowDecimalQuantity,
                            onChanged: _isEditing && !options!.untouched
                                ? null
                                : (v) =>
                                      setState(() => _allowDecimalQuantity = v),
                          ),
                          if (_isEditing)
                            OutlinedButton.icon(
                              icon: const Icon(Icons.tune),
                              onPressed: _openProductUnits,
                              label: const Text('إدارة وحدات المنتج'),
                            )
                          else
                            PackEditor(
                              packs: packs,
                              type: _productType,
                              decimal: _allowDecimalQuantity,
                              changed: (v) => setState(
                                () => extras = v.where((u) => !u.base).toList(),
                              ),
                            ),
                        ],
                      );
                      final prices =
                          section('الأسعار', Icons.payments_outlined, [
                            _priceField(_costController, 'سعر التكلفة'),
                            _priceField(_saleController, 'سعر البيع'),
                            LiveSummary(
                              profitText(cost, sale),
                              warning: sale < cost,
                            ),
                          ]);
                      final inventory = section(
                        'المخزون والرصيد الافتتاحي',
                        Icons.warehouse_outlined,
                        [
                          StockFields(
                            key: stockKey,
                            options: options!,
                            packs: packs,
                            optional: true,
                            decimal: _allowDecimalQuantity,
                            onStore: (v) => setState(() => chooseStore(v)),
                          ),
                          if (store != null)
                            TextFormField(
                              controller: _minimum,
                              decoration: const InputDecoration(
                                labelText: 'الحد الأدنى للمخزون',
                              ),
                              validator: (v) => v == null || v.isEmpty
                                  ? null
                                  : _validateNumber(v, 'الحد الأدنى'),
                            ),
                          if (_isEditing)
                            Wrap(
                              children: [
                                for (final pair in stockActions)
                                  TextButton(
                                    onPressed: () async {
                                      await stockDialog(
                                        context,
                                        context.read<ProductsBloc>(),
                                        widget.productId!,
                                        _nameController.text,
                                        pair.action,
                                      );
                                      if (context.mounted) loadOptions();
                                    },
                                    child: Text(pair.label),
                                  ),
                              ],
                            ),
                        ],
                      );
                      return SingleChildScrollView(
                        padding: EdgeInsets.all(wide ? 18 : 6),
                        child: Column(
                          children: [
                            if (wide)
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Column(children: [info, prices]),
                                  ),
                                  Expanded(
                                    child: Column(children: [units, inventory]),
                                  ),
                                ],
                              )
                            else ...[
                              info,
                              units,
                              prices,
                              inventory,
                            ],
                            if (state.errorMessage != null)
                              Text(
                                state.errorMessage!,
                                style: TextStyle(color: colors.error),
                              ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
        );
      },
    );
  }

  Widget _buildClassificationFields() {
    final children = <Widget>[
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
                      child: Text(brand.name, overflow: TextOverflow.ellipsis),
                    ),
                  )
                  .toList(),
              hint: state.isLoading ? 'جارٍ تحميل العلامات...' : 'اختر العلامة',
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
    ];
    return LayoutBuilder(
      builder: (context, size) {
        if (size.maxWidth >= 580) {
          return Row(children: children);
        }
        return Column(
          children: [
            Row(children: children.take(2).toList()),
            const SizedBox(height: 12),
            Row(children: children.skip(2).toList()),
          ],
        );
      },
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
