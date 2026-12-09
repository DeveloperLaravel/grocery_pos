
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/product_unit.dart';
import '../bloc/product_units_bloc.dart';
import '../bloc/product_units_event.dart';
import '../bloc/product_units_state.dart';

// =====================================================
// COLORS
// =====================================================

class ProductUnitsColors {
  static const primary = Color(0xFF087F5B);
  static const secondary = Color(0xFF2B8C83);
  static const gold = Color(0xFFD6A84F);
  static const background = Color(0xFFF5F8F6);
  static const surface = Colors.white;
  static const text = Color(0xFF26332D);
  static const muted = Color(0xFF84918A);
  static const danger = Color(0xFFE05252);
  static const border = Color(0xFFE6ECE8);
}

// =====================================================
// PRODUCT UNITS PAGE
// =====================================================

class ProductUnitsPage extends StatelessWidget {
  final int productId;
  final String productName;
  final ProductUnitsBloc bloc;

  const ProductUnitsPage({
    super.key,
    required this.productId,
    required this.bloc,
    this.productName = '',
  });

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => bloc,
      child: _ProductUnitsView(
        productId: productId,
        productName: productName,
      ),
    );
  }
}

class _ProductUnitsView extends StatefulWidget {
  final int productId;
  final String productName;

  const _ProductUnitsView({
    required this.productId,
    required this.productName,
  });

  @override
  State<_ProductUnitsView> createState() =>
      _ProductUnitsViewState();
}

class _ProductUnitsViewState extends State<_ProductUnitsView> {
  @override
  void initState() {
    super.initState();

    context.read<ProductUnitsBloc>().add(
      ProductUnitsEvent.watch(
        productId: widget.productId,
      ),
    );
  }

  Future<void> _refresh() async {
    final bloc = context.read<ProductUnitsBloc>();
    final loading = bloc.stream.firstWhere((state) => state.isLoading);

    bloc.add(
      ProductUnitsEvent.load(
        productId: widget.productId,
      ),
    );

    await loading;
    await bloc.stream.firstWhere((state) => !state.isLoading);
  }

  // =====================================================
  // ADD UNIT
  // =====================================================

  Future<void> _addUnit() async {
    final result = await showDialog<ProductUnit>(
      context: context,
      builder: (_) => ProductUnitFormDialog(
        productId: widget.productId,
      ),
    );

    if (!mounted || result == null) return;

    context.read<ProductUnitsBloc>().add(
      ProductUnitsEvent.insert(unit: result),
    );
  }

  // =====================================================
  // EDIT UNIT
  // =====================================================

  Future<void> _editUnit(ProductUnit unit) async {
    final result = await showDialog<ProductUnit>(
      context: context,
      builder: (_) => ProductUnitFormDialog(
        productId: widget.productId,
        unit: unit,
      ),
    );

    if (!mounted || result == null) return;

    context.read<ProductUnitsBloc>().add(
      ProductUnitsEvent.update(unit: result),
    );
  }

  // =====================================================
  // DELETE UNIT
  // =====================================================

  Future<void> _deleteUnit(ProductUnit unit) async {
    if (unit.isBaseUnit) {
      _showMessage('لا يمكن حذف الوحدة الأساسية');
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('حذف الوحدة'),
          content: Text(
            'هل أنت متأكد من حذف وحدة "${unit.unitName}"؟',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: const Text('إلغاء'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: ProductUnitsColors.danger,
              ),
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text('حذف'),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !mounted) return;

    context.read<ProductUnitsBloc>().add(
      ProductUnitsEvent.delete(id: unit.id),
    );
  }

  // =====================================================
  // SET BASE
  // =====================================================

  void _setBase(ProductUnit unit) {
    context.read<ProductUnitsBloc>().add(
      ProductUnitsEvent.setBase(
        productId: widget.productId,
        unitId: unit.id,
      ),
    );
  }

  // =====================================================
  // SET DEFAULT
  // =====================================================

  void _setDefault(ProductUnit unit) {
    context.read<ProductUnitsBloc>().add(
      ProductUnitsEvent.setDefault(
        productId: widget.productId,
        unitId: unit.id,
      ),
    );
  }

  // =====================================================
  // TOGGLE
  // =====================================================

  void _toggleUnit(ProductUnit unit) {
    context.read<ProductUnitsBloc>().add(
      ProductUnitsEvent.toggle(
        id: unit.id,
        isActive: !unit.isActive,
      ),
    );
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(message)),
      );
  }

  // =====================================================
  // BUILD
  // =====================================================

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: ProductUnitsColors.background,
        appBar: AppBar(
          backgroundColor: ProductUnitsColors.primary,
          foregroundColor: Colors.white,
          elevation: 0,
          title: const Text(
            'وحدات المنتج',
            style: TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          actions: [
            IconButton(
              tooltip: 'تحديث',
              onPressed: _refresh,
              icon: const Icon(Icons.refresh),
            ),
          ],
        ),
        body: BlocConsumer<ProductUnitsBloc, ProductUnitsState>(
          listenWhen: (previous, current) =>
              previous.successMessage != current.successMessage ||
              previous.errorMessage != current.errorMessage,
          listener: (context, state) {
            final message =
                state.successMessage ?? state.errorMessage;

            if (message != null) {
              _showMessage(message);

              context.read<ProductUnitsBloc>().add(
                const ProductUnitsEvent.clearMessages(),
              );
            }
          },
          builder: (context, state) {
            return Column(
              children: [
                _buildHeader(state),
                Expanded(
                  child: _buildContent(state),
                ),
              ],
            );
          },
        ),
        floatingActionButton: FloatingActionButton.extended(
          heroTag: 'product-units-add',
          backgroundColor: ProductUnitsColors.primary,
          foregroundColor: Colors.white,
          onPressed: _addUnit,
          icon: const Icon(Icons.add),
          label: const Text('إضافة وحدة'),
        ),
      ),
    );
  }

  // =====================================================
  // HEADER
  // =====================================================

  Widget _buildHeader(ProductUnitsState state) {
    final units = state.units;

    final activeCount =
        units.where((unit) => unit.isActive).length;

    final baseUnit =
        units.where((unit) => unit.isBaseUnit).firstOrNull;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: const BoxDecoration(
        color: ProductUnitsColors.primary,
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(24),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.productName.isEmpty
                ? 'إدارة وحدات المنتج'
                : widget.productName,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 18),
          Row(
            children: [
              _headerStat(
                'إجمالي الوحدات',
                units.length.toString(),
                Icons.straighten,
              ),
              const SizedBox(width: 10),
              _headerStat(
                'الوحدات النشطة',
                activeCount.toString(),
                Icons.check_circle_outline,
              ),
              const SizedBox(width: 10),
              _headerStat(
                'الوحدة الأساسية',
                baseUnit?.unitName ?? 'غير محددة',
                Icons.inventory_2_outlined,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _headerStat(
    String title,
    String value,
    IconData icon,
  ) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 8,
          vertical: 12,
        ),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: ProductUnitsColors.gold,
              size: 22,
            ),
            const SizedBox(height: 7),
            Text(
              value,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =====================================================
  // CONTENT
  // =====================================================

  Widget _buildContent(ProductUnitsState state) {
    if (state.isLoading && state.units.isEmpty) {
      return const Center(
        child: CircularProgressIndicator(
          color: ProductUnitsColors.primary,
        ),
      );
    }

    if (state.errorMessage != null && state.units.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.error_outline,
              color: ProductUnitsColors.danger,
              size: 45,
            ),
            const SizedBox(height: 12),
            Text(state.errorMessage!),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () {
                context.read<ProductUnitsBloc>().add(
                  ProductUnitsEvent.watch(
                    productId: widget.productId,
                  ),
                );
              },
              child: const Text('إعادة المحاولة'),
            ),
          ],
        ),
      );
    }

    if (state.units.isEmpty) {
      return _buildEmpty();
    }

    final units = [...state.units]
      ..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));

    return RefreshIndicator(
      color: ProductUnitsColors.primary,
      onRefresh: _refresh,
      child: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 18, 16, 90),
        itemCount: units.length,
        separatorBuilder: (_, __) =>
            const SizedBox(height: 12),
        itemBuilder: (context, index) {
          return _buildUnitCard(units[index]);
        },
      ),
    );
  }

  // =====================================================
  // EMPTY
  // =====================================================

  Widget _buildEmpty() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: ProductUnitsColors.primary.withValues(
                  alpha: 0.08,
                ),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.straighten,
                size: 48,
                color: ProductUnitsColors.primary,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'لا توجد وحدات لهذا المنتج',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 17,
                color: ProductUnitsColors.text,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'أضف وحدة مثل قطعة أو كرتونة أو كيلو',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: ProductUnitsColors.muted,
              ),
            ),
            const SizedBox(height: 18),
            FilledButton.icon(
              onPressed: _addUnit,
              icon: const Icon(Icons.add),
              label: const Text('إضافة أول وحدة'),
              style: FilledButton.styleFrom(
                backgroundColor: ProductUnitsColors.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // =====================================================
  // UNIT CARD
  // =====================================================

  Widget _buildUnitCard(ProductUnit unit) {
    return Container(
      decoration: BoxDecoration(
        color: ProductUnitsColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: unit.isBaseUnit
              ? ProductUnitsColors.gold
              : ProductUnitsColors.border,
          width: unit.isBaseUnit ? 1.5 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.025),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(11),
                  decoration: BoxDecoration(
                    color: ProductUnitsColors.primary.withValues(
                      alpha: 0.08,
                    ),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.straighten,
                    color: ProductUnitsColors.primary,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        unit.unitName,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: ProductUnitsColors.text,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        'معامل التحويل: ${unit.conversionFactor}',
                        style: const TextStyle(
                          color: ProductUnitsColors.muted,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
                PopupMenuButton<String>(
                  onSelected: (value) {
                    switch (value) {
                      case 'edit':
                        _editUnit(unit);
                        break;
                      case 'base':
                        _setBase(unit);
                        break;
                      case 'default':
                        _setDefault(unit);
                        break;
                      case 'delete':
                        _deleteUnit(unit);
                        break;
                    }
                  },
                  itemBuilder: (_) => [
                    const PopupMenuItem(
                      value: 'edit',
                      child: Text('تعديل الوحدة'),
                    ),
                    if (!unit.isBaseUnit)
                      const PopupMenuItem(
                        value: 'base',
                        child: Text('تحديد كوحدة أساسية'),
                      ),
                    if (!unit.isDefault)
                      const PopupMenuItem(
                        value: 'default',
                        child: Text('تحديد كوحدة افتراضية'),
                      ),
                    if (!unit.isBaseUnit)
                      const PopupMenuItem(
                        value: 'delete',
                        child: Text(
                          'حذف الوحدة',
                          style: TextStyle(
                            color: ProductUnitsColors.danger,
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 14),
            Wrap(
              spacing: 7,
              runSpacing: 7,
              children: [
                if (unit.isBaseUnit)
                  _unitBadge(
                    'أساسية',
                    ProductUnitsColors.gold,
                  ),
                if (unit.isDefault)
                  _unitBadge(
                    'افتراضية',
                    ProductUnitsColors.secondary,
                  ),
                _unitBadge(
                  unit.isActive ? 'نشطة' : 'متوقفة',
                  unit.isActive
                      ? ProductUnitsColors.primary
                      : ProductUnitsColors.muted,
                ),
              ],
            ),
            const Divider(height: 24),
            Row(
              children: [
                Expanded(
                  child: _priceInfo(
                    'سعر التكلفة',
                    unit.costPrice,
                  ),
                ),
                Expanded(
                  child: _priceInfo(
                    'سعر البيع',
                    unit.salePrice,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'حالة الوحدة',
                    style: TextStyle(
                      fontSize: 13,
                      color: ProductUnitsColors.text,
                    ),
                  ),
                ),
                Switch.adaptive(
                  value: unit.isActive,
                  activeThumbColor: ProductUnitsColors.primary,
                  onChanged: (_) => _toggleUnit(unit),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _priceInfo(String title, double price) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 11,
            color: ProductUnitsColors.muted,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          '${price.toStringAsFixed(2)} د.ل',
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: ProductUnitsColors.text,
          ),
        ),
      ],
    );
  }

  Widget _unitBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: color,
          fontSize: 11,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

// =====================================================
// PRODUCT UNIT FORM DIALOG
// =====================================================

class ProductUnitFormDialog extends StatefulWidget {
  final int productId;
  final ProductUnit? unit;

  const ProductUnitFormDialog({
    super.key,
    required this.productId,
    this.unit,
  });

  @override
  State<ProductUnitFormDialog> createState() =>
      _ProductUnitFormDialogState();
}

class _ProductUnitFormDialogState
    extends State<ProductUnitFormDialog> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nameController;
  late final TextEditingController _conversionController;
  late final TextEditingController _costController;
  late final TextEditingController _saleController;
  late final TextEditingController _sortController;

  late bool _isBaseUnit;
  late bool _isDefault;
  late bool _isActive;

  bool get isEditing => widget.unit != null;

  @override
  void initState() {
    super.initState();

    final unit = widget.unit;

    _nameController = TextEditingController(
      text: unit?.unitName ?? '',
    );

    _conversionController = TextEditingController(
      text: unit?.conversionFactor.toString() ?? '1',
    );

    _costController = TextEditingController(
      text: unit?.costPrice.toString() ?? '0',
    );

    _saleController = TextEditingController(
      text: unit?.salePrice.toString() ?? '0',
    );

    _sortController = TextEditingController(
      text: unit?.sortOrder.toString() ?? '0',
    );

    _isBaseUnit = unit?.isBaseUnit ?? false;
    _isDefault = unit?.isDefault ?? false;
    _isActive = unit?.isActive ?? true;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _conversionController.dispose();
    _costController.dispose();
    _saleController.dispose();
    _sortController.dispose();

    super.dispose();
  }

  // =====================================================
  // VALIDATION
  // =====================================================

  String? _requiredValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'هذا الحقل مطلوب';
    }

    return null;
  }

  String? _positiveValidator(String? value) {
    final number = double.tryParse(value ?? '');

    if (number == null || !number.isFinite || number <= 0) {
      return 'أدخل رقماً أكبر من صفر';
    }

    return null;
  }

  String? _priceValidator(String? value) {
    final number = double.tryParse(value ?? '');

    if (number == null || !number.isFinite || number < 0) {
      return 'أدخل سعراً صحيحاً';
    }

    return null;
  }

  // =====================================================
  // SAVE
  // =====================================================

  void _save() {
    if (!_formKey.currentState!.validate()) return;

    final now = DateTime.now();
    final oldUnit = widget.unit;

    final name = _nameController.text.trim();

    final conversion = double.parse(
      _conversionController.text.trim(),
    );

    final cost = double.parse(
      _costController.text.trim(),
    );

    final sale = double.parse(
      _saleController.text.trim(),
    );

    final sortOrder = int.tryParse(
      _sortController.text.trim(),
    ) ?? 0;

    // منع تكرار معاملات الوحدة الأساسية.
    if (_isBaseUnit && conversion != 1) {
      _showError('معامل تحويل الوحدة الأساسية يجب أن يساوي 1');
      return;
    }

    final result = _ProductUnitValue(
      id: oldUnit?.id ?? 0,
      productId: widget.productId,
      unitName: name,
      conversionFactor: conversion,
      costPrice: cost,
      salePrice: sale,
      isBaseUnit: _isBaseUnit,
      isDefault: _isDefault,
      isActive: _isActive,
      sortOrder: sortOrder,
      createdAt: oldUnit?.createdAt ?? now,
      updatedAt: now,
    );

    Navigator.pop(context, result);
  }

  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  // =====================================================
  // BUILD
  // =====================================================

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Dialog(
        insetPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 24,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 520,
            maxHeight: 700,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildDialogHeader(),
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(18),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        _buildTextField(
                          controller: _nameController,
                          label: 'اسم الوحدة',
                          hint: 'مثال: قطعة، كرتونة، كيلو',
                          icon: Icons.straighten,
                          validator: _requiredValidator,
                        ),
                        const SizedBox(height: 14),
                        _buildTextField(
                          controller: _conversionController,
                          label: 'معامل التحويل',
                          hint: 'مثال: 12',
                          icon: Icons.calculate_outlined,
                          keyboardType:
                              const TextInputType.numberWithOptions(
                            decimal: true,
                          ),
                          validator: _positiveValidator,
                        ),
                        const SizedBox(height: 14),
                        Row(
                          children: [
                            Expanded(
                              child: _buildTextField(
                                controller: _costController,
                                label: 'سعر التكلفة',
                                hint: '0.00',
                                icon: Icons.payments_outlined,
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                  decimal: true,
                                ),
                                validator: _priceValidator,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: _buildTextField(
                                controller: _saleController,
                                label: 'سعر البيع',
                                hint: '0.00',
                                icon: Icons.sell_outlined,
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                  decimal: true,
                                ),
                                validator: _priceValidator,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        _buildTextField(
                          controller: _sortController,
                          label: 'ترتيب العرض',
                          hint: '0',
                          icon: Icons.sort,
                          keyboardType: TextInputType.number,
                          validator: (value) {
                            if (value == null ||
                                int.tryParse(value) == null ||
                                int.parse(value) < 0) {
                              return 'أدخل ترتيباً صحيحاً';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 18),
                        _buildSwitch(
                          title: 'الوحدة الأساسية',
                          subtitle: 'تستخدم كوحدة مرجعية للمخزون',
                          value: _isBaseUnit,
                          icon: Icons.inventory_2_outlined,
                          onChanged: (value) {
                            setState(() {
                              _isBaseUnit = value;

                              if (value) {
                                _conversionController.text = '1';
                              }
                            });
                          },
                        ),
                        _buildSwitch(
                          title: 'الوحدة الافتراضية',
                          subtitle: 'الوحدة المحددة تلقائياً عند البيع',
                          value: _isDefault,
                          icon: Icons.star_outline,
                          onChanged: (value) {
                            setState(() {
                              _isDefault = value;
                            });
                          },
                        ),
                        _buildSwitch(
                          title: 'وحدة نشطة',
                          subtitle: 'السماح باستخدام الوحدة',
                          value: _isActive,
                          icon: Icons.check_circle_outline,
                          onChanged: (value) {
                            setState(() {
                              _isActive = value;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              _buildDialogActions(),
            ],
          ),
        ),
      ),
    );
  }

  // =====================================================
  // DIALOG HEADER
  // =====================================================

  Widget _buildDialogHeader() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: const BoxDecoration(
        color: ProductUnitsColors.primary,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      child: Row(
        children: [
          const Icon(
            Icons.straighten,
            color: Colors.white,
            size: 25,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              isEditing ? 'تعديل وحدة المنتج' : 'إضافة وحدة جديدة',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(
              Icons.close,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  // =====================================================
  // TEXT FIELD
  // =====================================================

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String hint,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    String? Function(String?)? validator,
  }) {
    return TextFormField(
      controller: controller,
      keyboardType: keyboardType,
      validator: validator,
      inputFormatters: keyboardType == TextInputType.number
          ? [
              FilteringTextInputFormatter.digitsOnly,
            ]
          : keyboardType == TextInputType.text
              ? []
              : [
                  FilteringTextInputFormatter.allow(
                    RegExp(r'^\d*\.?\d{0,4}'),
                  ),
                ],
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(
          icon,
          color: ProductUnitsColors.primary,
        ),
        filled: true,
        fillColor: ProductUnitsColors.background,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: ProductUnitsColors.border,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: ProductUnitsColors.border,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: ProductUnitsColors.primary,
            width: 1.5,
          ),
        ),
      ),
    );
  }

  // =====================================================
  // SWITCH
  // =====================================================

  Widget _buildSwitch({
    required String title,
    required String subtitle,
    required bool value,
    required IconData icon,
    required ValueChanged<bool> onChanged,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: ProductUnitsColors.background,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: ProductUnitsColors.primary,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: ProductUnitsColors.muted,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
          ),
          Switch.adaptive(
            value: value,
            activeThumbColor: ProductUnitsColors.primary,
            onChanged: onChanged,
          ),
        ],
      ),
    );
  }

  // =====================================================
  // ACTIONS
  // =====================================================

  Widget _buildDialogActions() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 10, 18, 18),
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
            child: FilledButton.icon(
              onPressed: _save,
              icon: const Icon(Icons.save_outlined),
              label: Text(
                isEditing ? 'حفظ التعديلات' : 'إضافة الوحدة',
              ),
              style: FilledButton.styleFrom(
                backgroundColor: ProductUnitsColors.primary,
                padding: const EdgeInsets.symmetric(vertical: 13),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// =====================================================
// CONCRETE PRODUCT UNIT
// =====================================================

class _ProductUnitValue implements ProductUnit {
  @override
  final int id;

  @override
  final int productId;

  @override
  final String unitName;

  @override
  final double conversionFactor;

  @override
  final double costPrice;

  @override
  final double salePrice;

  @override
  final bool isBaseUnit;

  @override
  final bool isDefault;

  @override
  final bool isActive;

  @override
  final int sortOrder;

  @override
  final DateTime createdAt;

  @override
  final DateTime updatedAt;

  const _ProductUnitValue({
    required this.id,
    required this.productId,
    required this.unitName,
    required this.conversionFactor,
    required this.costPrice,
    required this.salePrice,
    required this.isBaseUnit,
    required this.isDefault,
    required this.isActive,
    required this.sortOrder,
    required this.createdAt,
    required this.updatedAt,
  });
}
