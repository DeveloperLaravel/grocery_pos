import 'quick_entry_page.dart';
import '../../domain/usecases/quick_units.dart';
import '../widgets/quick_units_dialog.dart';
import 'package:grocery_pos/features/master_data/products/presentation/widgets/unit_text.dart';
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

class ProductFormPage extends StatelessWidget {
  final int? productId;
  const ProductFormPage({super.key, this.productId});

  @override
  Widget build(BuildContext context) => productId == null
      ? const QuickEntryPage()
      : AdvancedProductFormPage(productId: productId);
}

class AdvancedProductFormPage extends StatefulWidget {
  final int? productId;

  const AdvancedProductFormPage({super.key, this.productId});

  @override
  State<AdvancedProductFormPage> createState() => _AdvancedProductFormPageState();
}

class _AdvancedProductFormPageState extends State<AdvancedProductFormPage> {
  final _barcode = TextEditingController();
  final _minimum = TextEditingController();
  ProductOptions? get options => context.read<ProductsBloc>().state.options;
  int _seenOptions = 0;
  int? store;
  final stockKey = GlobalKey<StockFieldsState>();
  List<PackDraft> extras = const [];
  bool pieceBarcode = false;

  Future<void> chooseDraftUnit(String name) async {
    final names = unitNames(context, _productType);
    if (_productType == 'piece' && (name == names[2] || name == names[3])) {
      final result = await showDialog<UnitPlan>(
        context: context,
        builder: (_) => QuickUnitsDialog(
          units: packs,
          carton: name == names[3],
          barcode: _barcode.text,
          names: names,
          cost: _costController.text,
          sale: _saleController.text,
        ),
      );
      if (!mounted || result == null) return;
      final base = result.units.first;
      _barcode.text = result.productCode;
      _costController.text = amountText(base.cost);
      _saleController.text = amountText(base.sale);
      setState(() {
        pieceBarcode = true;
        extras = result.units.skip(1).toList();
      });
      stockKey.currentState?.suggestUnit(name);
      return;
    }
    _baseUnitController.text = name;
  }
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
            code: pieceBarcode ? _barcode.text.trim() : '',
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

  bool initialUnit = true;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (initialUnit && !_isEditing) {
      initialUnit = false;
      _baseUnitController.text = unitNames(context, _productType).first;
    }
  }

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
    final converted = await editUnitsResult(
      context,
      productId,
      _nameController.text,
    );
    if (mounted && converted != null) {
      Navigator.pop(context);
      return;
    }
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
      return trUnit(
        context,
        'أدخل قيمة صحيحة لـ $label',
        'Enter a valid value for $label',
      );
    }
    if ((number * 1000 - (number * 1000).round()).abs() > 0.000001) {
      return trUnit(
        context,
        'أدخل حتى ثلاث خانات عشرية',
        'Enter up to three decimal places',
      );
    }
    return null;
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    if (_barcode.text.trim().isNotEmpty &&
        packs.any((u) => (!pieceBarcode || !u.base) && u.code == _barcode.text.trim()) &&
        _barcode.text.trim() != options?.barcode) {
      _showMessage(
        trUnit(
          context,
          'الباركود مرتبط بوحدة بالفعل',
          'Barcode already assigned to a unit',
        ),
        isError: true,
      );
      return;
    }
    final bloc = context.read<ProductsBloc>();
    final existing = _isEditing ? bloc.state.selectedProduct : null;
    if (_isEditing && (existing == null || existing.id != widget.productId)) {
      _showMessage(
        trUnit(context, 'تعذر تحميل بيانات المنتج', 'Unable to load product'),
        isError: true,
      );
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
      barcode: pieceBarcode || _barcode.text.trim() == options?.barcode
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
            title: Text(
              _isEditing
                  ? trUnit(context, 'تعديل المنتج', 'Edit product')
                  : trUnit(context, 'إضافة متقدمة', 'Advanced entry'),
            ),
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
                          child: Text(trUnit(context, 'إلغاء', 'Cancel')),
                        ),
                        FilledButton.icon(
                          onPressed: state.isSubmitting || state.importing
                              ? null
                              : _save,
                          icon: const Icon(Icons.save_outlined),
                          label: Text(
                            state.isSubmitting
                                ? trUnit(context, 'جارٍ الحفظ...', 'Saving…')
                                : trUnit(context, 'حفظ', 'Save'),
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
                    child: Text(
                      trUnit(
                        context,
                        'تعذر تحميل المخازن • إعادة المحاولة',
                        'Unable to load warehouses • Retry',
                      ),
                    ),
                  ),
                )
              : options == null
              ? const Center(child: CircularProgressIndicator())
              : missing
              ? Center(
                  child: Text(
                    state.errorMessage ??
                        trUnit(
                          context,
                          'المنتج غير موجود',
                          'Product not found',
                        ),
                  ),
                )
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
                          initiallyExpanded: icon != Icons.warehouse_outlined && icon != Icons.straighten,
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
                        trUnit(
                          context,
                          'معلومات المنتج',
                          'Product information',
                        ),
                        Icons.inventory_2_outlined,
                        [
                          _textField(
                            controller: _nameController,
                            label: trUnit(
                              context,
                              'اسم المنتج',
                              'Product name',
                            ),
                            icon: Icons.inventory_2_outlined,
                            required: true,
                          ),
                          _buildClassificationFields(),
                          _textField(
                            controller: _barcode,
                            label: trUnit(
                              context,
                              pieceBarcode ? 'باركود الحبة' : 'الباركود الافتراضي',
                              pieceBarcode ? 'Piece barcode' : 'Default barcode',
                            ),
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
                              child: Text(
                                trUnit(
                                  context,
                                  'إدارة الباركود',
                                  'Manage barcodes',
                                ),
                              ),
                            ),
                          _textField(
                            controller: _descriptionController,
                            label: trUnit(context, 'الوصف', 'Description'),
                            icon: Icons.description_outlined,
                            maxLines: 2,
                          ),
                          if (_isEditing)
                            TextButton.icon(
                              icon: const Icon(Icons.photo_library_outlined),
                              label: Text(
                                trUnit(
                                  context,
                                  'إدارة صور المنتج',
                                  'Manage product images',
                                ),
                              ),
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
                            title: Text(
                              trUnit(context, 'منتج نشط', 'Active product'),
                            ),
                            value: _isActive,
                            onChanged: (v) => setState(() => _isActive = v),
                          ),
                        ],
                      );
                      final units = section(
                        trUnit(
                          context,
                          'نوع المنتج والوحدات',
                          'Product type and units',
                        ),
                        Icons.straighten,
                        [
                          DropdownButtonFormField<String>(
                            initialValue: _productType,
                            decoration: InputDecoration(
                              labelText: trUnit(
                                context,
                                'نوع المنتج',
                                'Product type',
                              ),
                            ),
                            items: [
                              DropdownMenuItem(
                                value: 'piece',
                                child: Text(trUnit(context, 'قطعة', 'Piece')),
                              ),
                              DropdownMenuItem(
                                value: 'weight',
                                child: Text(trUnit(context, 'وزني', 'Weight')),
                              ),
                              DropdownMenuItem(
                                value: 'volume',
                                child: Text(trUnit(context, 'حجمي', 'Volume')),
                              ),
                            ],
                            onChanged: pieceBarcode || (_isEditing && !options!.untouched)
                                ? null
                                : (v) => setState(() {
                                    _productType = v!;
                                    if (!_isEditing) {
                                      _baseUnitController.text = unitNames(
                                        context,
                                        v,
                                      ).first;
                                      _allowDecimalQuantity = v != 'piece';
                                    }
                                  }),
                          ),
                          _textField(
                            controller: _baseUnitController,
                            label: trUnit(
                              context,
                              'الوحدة الأساسية',
                              'Base unit',
                            ),
                            icon: Icons.straighten,
                            readOnly: _isEditing || pieceBarcode,
                            required: true,
                          ),
                          if (!_isEditing)
                            Wrap(
                              spacing: 6,
                              children: [
                                for (final name in unitNames(
                                  context,
                                  _productType,
                                ))
                                  ChoiceChip(
                                    label: Text(name),
                                    selected: _baseUnitController.text == name,
                                    onSelected: pieceBarcode &&
                                            !unitNames(context, 'piece').sublist(2, 4).contains(name)
                                        ? null : (_) => chooseDraftUnit(name),
                                  ),
                              ],
                            ),
                          if (!_isEditing && _productType == 'piece')
                            Text(trUnit(context,
                              'اختر استيكة أو كرتونة لحساب الحبات ومسح باركود كل وحدة. تبقى الحبة هي الأساس.',
                              'Choose Pack or Carton to calculate pieces and scan each barcode. Piece stays the base.')),
                          SwitchListTile(
                            contentPadding: EdgeInsets.zero,
                            title: Text(
                              trUnit(
                                context,
                                'السماح بالكمية العشرية',
                                'Allow decimal quantities',
                              ),
                            ),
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
                              label: Text(
                                trUnit(
                                  context,
                                  'إدارة وحدات المنتج',
                                  'Manage product units',
                                ),
                              ),
                            )
                          else
                            PackEditor(
                              packs: packs,
                              type: _productType,
                              decimal: _allowDecimalQuantity,
                              changed: (v) => setState(
                                () {
                                  extras = v.where((u) => !u.base).toList();
                                  if (extras.isEmpty) pieceBarcode = false;
                                },
                              ),
                            ),
                        ],
                      );
                      final prices = section(
                        trUnit(context, 'الأسعار', 'Prices'),
                        Icons.payments_outlined,
                        [
                          _priceField(
                            _costController,
                            trUnit(context, 'سعر التكلفة', 'Cost price'),
                          ),
                          _priceField(
                            _saleController,
                            trUnit(context, 'سعر البيع', 'Selling price'),
                          ),
                          LiveSummary(
                            unitProfit(context, cost, sale),
                            warning: sale < cost,
                          ),
                        ],
                      );
                      final inventory = section(
                        trUnit(
                          context,
                          'المخزون والرصيد الافتتاحي',
                          'Stock and opening balance',
                        ),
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
                              decoration: InputDecoration(
                                labelText: trUnit(
                                  context,
                                  'الحد الأدنى للمخزون',
                                  'Minimum stock',
                                ),
                              ),
                              validator: (v) => v == null || v.isEmpty
                                  ? null
                                  : _validateNumber(
                                      v,
                                      trUnit(context, 'الحد الأدنى', 'Minimum'),
                                    ),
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
                                    child: Column(children: [info, units]),
                                  ),
                                  Expanded(
                                    child: Column(children: [prices, inventory]),
                                  ),
                                ],
                              )
                            else ...[
                              info,
                              prices,
                              units,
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
              label: trUnit(context, 'التصنيف', 'Category'),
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
                  ? trUnit(
                      context,
                      'جارٍ تحميل التصنيفات...',
                      'Loading categories…',
                    )
                  : trUnit(context, 'اختر التصنيف', 'Choose category'),
              onChanged: (value) => setState(() => _categoryId = value),
              onClear: _categoryId == null
                  ? null
                  : () => setState(() => _categoryId = null),
            );
          },
        ),
      ),
      IconButton(
        tooltip: trUnit(context, 'إضافة تصنيف', 'Add category'),
        onPressed: () => addGroup(false),
        icon: const Icon(Icons.add),
      ),
      Expanded(
        child: BlocBuilder<BrandBloc, BrandState>(
          builder: (context, state) {
            return _selectionField(
              label: trUnit(context, 'العلامة التجارية', 'Brand'),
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
              hint: state.isLoading
                  ? trUnit(context, 'جارٍ تحميل العلامات...', 'Loading brands…')
                  : trUnit(context, 'اختر العلامة', 'Choose brand'),
              onChanged: (value) => setState(() => _brandId = value),
              onClear: _brandId == null
                  ? null
                  : () => setState(() => _brandId = null),
            );
          },
        ),
      ),
      IconButton(
        tooltip: trUnit(context, 'إضافة ماركة', 'Add brand'),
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
          ? (value) => value == null || value.trim().isEmpty
                ? trUnit(context, '$label مطلوب', '$label is required')
                : null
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
