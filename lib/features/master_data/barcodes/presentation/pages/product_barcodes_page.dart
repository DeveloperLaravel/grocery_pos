import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import '../../../../../app/router/app_navigation.dart';
import '../../../products/presentation/bloc/products_bloc.dart';
import '../../../products/presentation/bloc/products_event.dart';
import '../../../products/presentation/bloc/products_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../app/theme/app_colors.dart';
import '../../domain/entities/product_barcode.dart';
import '../bloc/product_barcodes_bloc.dart';
import '../bloc/product_barcodes_event.dart';
import '../bloc/product_barcodes_state.dart';

class BarcodeProductsPage extends StatefulWidget {
  const BarcodeProductsPage({super.key});
  @override
  State<BarcodeProductsPage> createState() => _BarcodeProductsPageState();
}

class _BarcodeProductsPageState extends State<BarcodeProductsPage> {
  String query = '';
  @override
  Widget build(BuildContext context) => Scaffold(
        appBar:
            AppBar(title: const Text('اختر منتجاً لإدارة الباركود والطباعة')),
        body: Column(children: [
          Padding(
              padding: const EdgeInsets.all(16),
              child: TextField(
                decoration: const InputDecoration(
                    labelText: 'بحث باسم المنتج',
                    prefixIcon: Icon(Icons.search)),
                onChanged: (text) =>
                    setState(() => query = text.trim().toLowerCase()),
              )),
          Expanded(child: BlocBuilder<ProductsBloc, ProductsState>(
              builder: (context, state) {
            if (state.isLoading || state.status == ProductsStatus.initial) {
              return const Center(child: CircularProgressIndicator());
            }
            if (state.errorMessage != null) {
              return Center(
                  child: TextButton(
                      onPressed: () => context
                          .read<ProductsBloc>()
                          .add(const WatchProducts()),
                      child: Text('${state.errorMessage} • إعادة المحاولة')));
            }
            final products = state.products
                .where((p) => p.name.toLowerCase().contains(query))
                .toList();
            if (products.isEmpty) {
              return Center(
                  child: Text(query.isEmpty
                      ? 'لا توجد منتجات'
                      : 'لا توجد نتائج مطابقة'));
            }
            return ListView.builder(
                itemCount: products.length,
                itemBuilder: (context, index) {
                  final product = products[index];
                  return ListTile(
                      leading: const Icon(Icons.barcode_reader),
                      title: Text(product.name),
                      subtitle: Text('رقم المنتج: ${product.id}'),
                      trailing: const Icon(Icons.chevron_right),
                      onTap: () => AppNavigation.productBarcodes(context,
                          productId: product.id, productName: product.name));
                });
          })),
        ]),
      );
}

const _labelFormat = PdfPageFormat(50 * PdfPageFormat.mm, 30 * PdfPageFormat.mm,
    marginAll: 3 * PdfPageFormat.mm);

Future<Uint8List> buildBarcodeLabel(String name, String code) async {
  final font = pw.Font.ttf(
      await rootBundle.load('assets/fonts/cairo/Cairo-Regular.ttf'));
  final document = pw.Document();
  document.addPage(pw.Page(
      pageFormat: _labelFormat,
      build: (_) => pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.stretch,
            mainAxisAlignment: pw.MainAxisAlignment.spaceEvenly,
            children: [
              pw.FittedBox(
                  fit: pw.BoxFit.scaleDown,
                  child: pw.Text(name,
                      textDirection: pw.TextDirection.rtl,
                      style: pw.TextStyle(font: font, fontSize: 10))),
              pw.BarcodeWidget(
                  barcode: pw.Barcode.code128(),
                  data: code,
                  drawText: false,
                  height: 34),
              pw.Text(code,
                  textAlign: pw.TextAlign.center,
                  style: const pw.TextStyle(fontSize: 9)),
            ],
          )));
  return document.save();
}

class ProductBarcodesPage extends StatefulWidget {
  final int productId;
  final String? productName;

  const ProductBarcodesPage({
    super.key,
    required this.productId,
    this.productName,
  });

  @override
  State<ProductBarcodesPage> createState() => _ProductBarcodesPageState();
}

class _ProductBarcodesPageState extends State<ProductBarcodesPage> {
  final TextEditingController _searchController = TextEditingController();

  String _searchQuery = '';

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      context.read<ProductBarcodesBloc>().add(
            ProductBarcodesEvent.watch(
              productId: widget.productId,
            ),
          );
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<ProductBarcode> _filterBarcodes(
    List<ProductBarcode> barcodes,
  ) {
    if (_searchQuery.trim().isEmpty) {
      return barcodes;
    }

    final query = _searchQuery.trim().toLowerCase();

    return barcodes.where((barcode) {
      return barcode.barcode.toLowerCase().contains(query) ||
          barcode.barcodeType.toLowerCase().contains(query) ||
          (barcode.source ?? '').toLowerCase().contains(query);
    }).toList();
  }

  Future<void> _printLabel(ProductBarcode item) async {
    try {
      pw.Barcode.code128().verify(item.barcode);
      final bytes = await buildBarcodeLabel(
          widget.productName ?? 'منتج رقم ${widget.productId}', item.barcode);
      if (!mounted) return;
      await Printing.layoutPdf(
          name: 'Barcode-${item.id}',
          format: _labelFormat,
          dynamicLayout: false,
          onLayout: (_) => bytes);
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
            content: Text(
                'تعذرت طباعة الملصق. تحقق من الطابعة وصلاحية الرمز لنوع Code 128.')));
      }
    }
  }

  Future<void> _showBarcodeForm({
    ProductBarcode? barcode,
  }) async {
    final result = await showDialog<_BarcodeDraft>(
      context: context,
      barrierDismissible: false,
      builder: (_) => _BarcodeFormDialog(
        barcode: barcode,
      ),
    );

    if (!mounted || result == null) return;

    final bloc = context.read<ProductBarcodesBloc>();

    final now = DateTime.now();

    final productBarcode = _ProductBarcodeValue(
      id: barcode?.id ?? 0,
      productId: widget.productId,
      productUnitId: result.productUnitId,
      barcode: result.barcode,
      barcodeType: result.barcodeType,
      source: result.source,
      isDefault: barcode?.isDefault ?? false,
      isActive: result.isActive,
      createdAt: barcode?.createdAt ?? now,
      updatedAt: now,
    );

    if (barcode == null) {
      bloc.add(
        ProductBarcodesEvent.insert(
          barcode: productBarcode,
        ),
      );
    } else {
      bloc.add(
        ProductBarcodesEvent.update(
          barcode: productBarcode,
        ),
      );
    }
  }

  Future<void> _deleteBarcode(
    ProductBarcode barcode,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('حذف الباركود'),
          content: Text(
            'هل أنت متأكد من حذف الباركود ${barcode.barcode}؟',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('إلغاء'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.error,
              ),
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('حذف'),
            ),
          ],
        );
      },
    );

    if (!mounted || confirmed != true) return;

    context.read<ProductBarcodesBloc>().add(
          ProductBarcodesEvent.delete(
            id: barcode.id,
          ),
        );
  }

  void _toggleBarcode(
    ProductBarcode barcode,
    bool value,
  ) {
    context.read<ProductBarcodesBloc>().add(
          ProductBarcodesEvent.toggle(
            id: barcode.id,
            isActive: value,
          ),
        );
  }

  void _setDefaultBarcode(ProductBarcode barcode) {
    context.read<ProductBarcodesBloc>().add(
          ProductBarcodesEvent.setDefault(
            productId: widget.productId,
            barcodeId: barcode.id,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return BlocConsumer<ProductBarcodesBloc, ProductBarcodesState>(
      listener: (context, state) {
        if (state.successMessage != null) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(state.successMessage!),
                backgroundColor: AppColors.success,
                behavior: SnackBarBehavior.floating,
              ),
            );
        }

        if (state.errorMessage != null) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(state.errorMessage!),
                backgroundColor: AppColors.error,
                behavior: SnackBarBehavior.floating,
              ),
            );
        }
      },
      builder: (context, state) {
        final barcodes = _filterBarcodes(state.barcodes);

        final total = state.barcodes.length;

        final active = state.barcodes.where((item) => item.isActive).length;

        final inactive = total - active;

        return Scaffold(
          appBar: AppBar(
            title: const Text('باركودات المنتج'),
            actions: [
              IconButton(
                tooltip: 'تحديث',
                onPressed: () {
                  context.read<ProductBarcodesBloc>().add(
                        ProductBarcodesEvent.load(
                          productId: widget.productId,
                        ),
                      );
                },
                icon: const Icon(Icons.refresh_rounded),
              ),
              const SizedBox(width: 8),
            ],
          ),
          floatingActionButton: FloatingActionButton.extended(
            heroTag: 'barcodes-add',
            onPressed: state.isSaving ? null : () => _showBarcodeForm(),
            icon: const Icon(Icons.add_rounded),
            label: const Text('إضافة باركود'),
          ),
          body: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: RefreshIndicator(
                    onRefresh: () async {
                      context.read<ProductBarcodesBloc>().add(
                            ProductBarcodesEvent.load(
                              productId: widget.productId,
                            ),
                          );

                      await Future.delayed(
                        const Duration(milliseconds: 400),
                      );
                    },
                    child: CustomScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      slivers: [
                        SliverPadding(
                          padding: const EdgeInsets.all(20),
                          sliver: SliverList(
                            delegate: SliverChildListDelegate([
                              _buildProductHeader(theme),
                              const SizedBox(height: 20),
                              _buildStatistics(
                                total: total,
                                active: active,
                                inactive: inactive,
                              ),
                              const SizedBox(height: 20),
                              _buildSearch(),
                              const SizedBox(height: 16),
                              Row(
                                children: [
                                  const Icon(
                                    Icons.qr_code_2_rounded,
                                    color: AppColors.primary,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    'قائمة الباركودات',
                                    style:
                                        theme.textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const Spacer(),
                                  Text(
                                    '${barcodes.length} باركود',
                                    style: theme.textTheme.bodySmall,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                            ]),
                          ),
                        ),
                        if (state.isLoading && state.barcodes.isEmpty)
                          const SliverFillRemaining(
                            hasScrollBody: false,
                            child: Center(
                              child: CircularProgressIndicator(),
                            ),
                          )
                        else if (barcodes.isEmpty)
                          SliverFillRemaining(
                            hasScrollBody: false,
                            child: state.errorMessage == null
                                ? _buildEmptyState()
                                : Center(child: Text(state.errorMessage!)),
                          )
                        else
                          SliverPadding(
                            padding: const EdgeInsets.fromLTRB(
                              20,
                              0,
                              20,
                              100,
                            ),
                            sliver: SliverList.separated(
                              itemCount: barcodes.length,
                              separatorBuilder: (_, __) =>
                                  const SizedBox(height: 12),
                              itemBuilder: (context, index) {
                                return _buildBarcodeCard(
                                  barcodes[index],
                                );
                              },
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
                if (state.isSaving || state.isDeleting)
                  const LinearProgressIndicator(
                    minHeight: 2,
                  ),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildProductHeader(ThemeData theme) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: BoxDecoration(
              color: theme.colorScheme.surface,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(
              Icons.qr_code_2_rounded,
              color: theme.colorScheme.primary,
              size: 30,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.productName ?? 'إدارة باركودات المنتج',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: theme.colorScheme.onPrimaryContainer,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'رقم المنتج: ${widget.productId}',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onPrimaryContainer,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatistics({
    required int total,
    required int active,
    required int inactive,
  }) {
    return Row(
      children: [
        Expanded(
          child: _StatisticCard(
            title: 'الإجمالي',
            value: total,
            icon: Icons.qr_code_rounded,
            color: AppColors.primary,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _StatisticCard(
            title: 'نشط',
            value: active,
            icon: Icons.check_circle_outline,
            color: AppColors.success,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _StatisticCard(
            title: 'غير نشط',
            value: inactive,
            icon: Icons.pause_circle_outline,
            color: AppColors.warning,
          ),
        ),
      ],
    );
  }

  Widget _buildSearch() {
    return TextField(
      controller: _searchController,
      onChanged: (value) {
        setState(() => _searchQuery = value);
      },
      decoration: InputDecoration(
        hintText: 'ابحث برقم الباركود أو المصدر...',
        prefixIcon: const Icon(Icons.search_rounded),
        suffixIcon: _searchQuery.isNotEmpty
            ? IconButton(
                onPressed: () {
                  _searchController.clear();
                  setState(() => _searchQuery = '');
                },
                icon: const Icon(Icons.close_rounded),
              )
            : null,
      ),
    );
  }

  Widget _buildBarcodeCard(ProductBarcode barcode) {
    final theme = Theme.of(context);

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          children: [
            Row(
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: theme.colorScheme.primaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    Icons.barcode_reader,
                    color: theme.colorScheme.primary,
                    size: 27,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SelectableText(
                        barcode.barcode,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1.1,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Wrap(
                        spacing: 6,
                        runSpacing: 5,
                        children: [
                          _StatusChip(
                            label: barcode.barcodeType == 'internal'
                                ? 'داخلي'
                                : 'خارجي',
                            color: AppColors.info,
                          ),
                          if (barcode.isDefault)
                            const _StatusChip(
                              label: 'افتراضي',
                              color: AppColors.accentDark,
                            ),
                          _StatusChip(
                            label: barcode.isActive ? 'نشط' : 'معطل',
                            color: barcode.isActive
                                ? AppColors.success
                                : AppColors.warning,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                IconButton(
                    tooltip: 'طباعة ملصق 50 × 30 مم',
                    icon: const Icon(Icons.print_outlined),
                    onPressed:
                        barcode.isActive ? () => _printLabel(barcode) : null),
                PopupMenuButton<String>(
                  tooltip: 'المزيد',
                  onSelected: (value) {
                    switch (value) {
                      case 'edit':
                        _showBarcodeForm(barcode: barcode);
                        break;
                      case 'default':
                        _setDefaultBarcode(barcode);
                        break;
                      case 'delete':
                        _deleteBarcode(barcode);
                        break;
                    }
                  },
                  itemBuilder: (_) => [
                    const PopupMenuItem(
                      value: 'edit',
                      child: ListTile(
                        leading: Icon(Icons.edit_outlined),
                        title: Text('تعديل'),
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                    if (!barcode.isDefault)
                      const PopupMenuItem(
                        value: 'default',
                        child: ListTile(
                          leading: Icon(Icons.star_outline),
                          title: Text('تعيين كافتراضي'),
                          contentPadding: EdgeInsets.zero,
                        ),
                      ),
                    const PopupMenuItem(
                      value: 'delete',
                      child: ListTile(
                        leading: Icon(
                          Icons.delete_outline,
                          color: AppColors.error,
                        ),
                        title: Text(
                          'حذف',
                          style: TextStyle(color: AppColors.error),
                        ),
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const Divider(height: 22),
            Row(
              children: [
                const Icon(
                  Icons.source_outlined,
                  size: 17,
                  color: AppColors.lightSecondaryText,
                ),
                const SizedBox(width: 7),
                Expanded(
                  child: Text(
                    barcode.source?.isNotEmpty == true
                        ? barcode.source!
                        : 'بدون مصدر',
                    style: theme.textTheme.bodySmall,
                  ),
                ),
                Text(
                  barcode.isActive ? 'التفعيل' : 'التعطيل',
                  style: theme.textTheme.bodySmall,
                ),
                const SizedBox(width: 5),
                Switch.adaptive(
                  value: barcode.isActive,
                  // ignore: deprecated_member_use
                  activeColor: AppColors.primary,
                  onChanged: (value) {
                    _toggleBarcode(barcode, value);
                  },
                ),
              ],
            ),
            if (barcode.isDefault)
              Align(
                alignment: Alignment.centerRight,
                child: Text(
                  'هذا هو الباركود الافتراضي للمنتج',
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: AppColors.success,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.qr_code_2_rounded,
              size: 70,
              color: Theme.of(context).colorScheme.outline,
            ),
            const SizedBox(height: 16),
            const Text(
              'لا توجد باركودات',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _searchQuery.isNotEmpty
                  ? 'لم يتم العثور على نتائج مطابقة'
                  : 'أضف باركوداً لهذا المنتج للبدء',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            if (_searchQuery.isEmpty) ...[
              const SizedBox(height: 18),
              FilledButton.icon(
                onPressed: () => _showBarcodeForm(),
                icon: const Icon(Icons.add),
                label: const Text('إضافة باركود'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

// =====================================================
// Statistics Card
// =====================================================

class _StatisticCard extends StatelessWidget {
  final String title;
  final int value;
  final IconData icon;
  final Color color;

  const _StatisticCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 14,
          horizontal: 8,
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 23),
            const SizedBox(height: 8),
            Text(
              '$value',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
            ),
            const SizedBox(height: 3),
            Text(
              title,
              style: Theme.of(context).textTheme.bodySmall,
            ),
          ],
        ),
      ),
    );
  }
}

// =====================================================
// Status Chip
// =====================================================

class _StatusChip extends StatelessWidget {
  final String label;
  final Color color;

  const _StatusChip({
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(7),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }
}

// =====================================================
// Form Draft
// =====================================================

class _BarcodeDraft {
  final String barcode;
  final String barcodeType;
  final int? productUnitId;
  final String? source;
  final bool isActive;

  const _BarcodeDraft({
    required this.barcode,
    required this.barcodeType,
    required this.productUnitId,
    required this.source,
    required this.isActive,
  });
}

// =====================================================
// Form Dialog
// =====================================================

class _BarcodeFormDialog extends StatefulWidget {
  final ProductBarcode? barcode;

  const _BarcodeFormDialog({
    this.barcode,
  });

  @override
  State<_BarcodeFormDialog> createState() => _BarcodeFormDialogState();
}

class _BarcodeFormDialogState extends State<_BarcodeFormDialog> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _barcodeController;
  late final TextEditingController _unitController;
  late final TextEditingController _sourceController;

  late String _barcodeType;
  late bool _isActive;

  String _generateCode() =>
      '2${Random.secure().nextInt(1000000000).toString().padLeft(9, '0')}';

  bool get isEditing => widget.barcode != null;

  @override
  void initState() {
    super.initState();

    final barcode = widget.barcode;

    _barcodeController = TextEditingController(
      text: barcode?.barcode ?? _generateCode(),
    );

    _unitController = TextEditingController(
      text: barcode?.productUnitId?.toString() ?? '',
    );

    _sourceController = TextEditingController(
      text: barcode?.source ?? '',
    );

    _barcodeType = barcode?.barcodeType ?? 'internal';
    _isActive = barcode?.isActive ?? true;
  }

  @override
  void dispose() {
    _barcodeController.dispose();
    _unitController.dispose();
    _sourceController.dispose();
    super.dispose();
  }

  void _submit() {
    if (!_formKey.currentState!.validate()) return;

    final unitText = _unitController.text.trim();
    final unitId = unitText.isEmpty ? null : int.tryParse(unitText);

    if (unitText.isNotEmpty && (unitId == null || unitId <= 0)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('رقم وحدة المنتج غير صحيح'),
        ),
      );
      return;
    }

    Navigator.pop(
      context,
      _BarcodeDraft(
        barcode: _barcodeController.text.trim(),
        barcodeType: _barcodeType,
        productUnitId: unitId,
        source: _sourceController.text.trim().isEmpty
            ? null
            : _sourceController.text.trim(),
        isActive: _isActive,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: Text(
        isEditing ? 'تعديل الباركود' : 'إضافة باركود جديد',
      ),
      content: SizedBox(
        width: 440,
        child: SingleChildScrollView(
          child: Form(
            key: _formKey,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextFormField(
                  controller: _barcodeController,
                  autofocus: true,
                  textDirection: TextDirection.ltr,
                  textAlign: TextAlign.left,
                  decoration: InputDecoration(
                    suffixIcon: _barcodeType == 'internal'
                        ? IconButton(
                            tooltip: 'توليد باركود داخلي',
                            icon: const Icon(Icons.autorenew),
                            onPressed: () =>
                                _barcodeController.text = _generateCode())
                        : null,
                    labelText: 'رقم الباركود',
                    hintText: 'أدخل رقم الباركود',
                    prefixIcon: const Icon(Icons.qr_code_2),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'يرجى إدخال رقم الباركود';
                    }

                    if (value.trim().length < 3) {
                      return 'رقم الباركود قصير جداً';
                    }

                    return null;
                  },
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  // ignore: deprecated_member_use
                  value: _barcodeType,
                  decoration: const InputDecoration(
                    labelText: 'نوع الباركود',
                    prefixIcon: Icon(Icons.category_outlined),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: 'internal',
                      child: Text('باركود داخلي'),
                    ),
                    DropdownMenuItem(
                      value: 'external',
                      child: Text('باركود خارجي'),
                    ),
                  ],
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _barcodeType = value);
                    }
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _unitController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: 'معرف وحدة المنتج (اختياري)',
                    hintText: 'اتركه فارغاً للمنتج الأساسي',
                    prefixIcon: Icon(Icons.straighten_rounded),
                  ),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _sourceController,
                  decoration: const InputDecoration(
                    labelText: 'مصدر الباركود (اختياري)',
                    hintText: 'مثال: الشركة المصنعة',
                    prefixIcon: Icon(Icons.source_outlined),
                  ),
                ),
                const SizedBox(height: 12),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('الباركود نشط'),
                  subtitle: const Text(
                    'السماح باستخدام هذا الباركود',
                  ),
                  value: _isActive,
                  onChanged: (value) {
                    setState(() => _isActive = value);
                  },
                ),
                if (widget.barcode?.isDefault == true)
                  const Align(
                    alignment: Alignment.centerRight,
                    child: Text(
                      'هذا الباركود هو الافتراضي حالياً',
                      style: TextStyle(
                        color: AppColors.success,
                        fontSize: 12,
                      ),
                    ),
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
          onPressed: _submit,
          icon: Icon(
            isEditing ? Icons.save_outlined : Icons.add,
          ),
          label: Text(
            isEditing ? 'حفظ التعديلات' : 'إضافة',
          ),
        ),
      ],
    );
  }
}

// =====================================================
// ProductBarcode Value Implementation
// =====================================================

class _ProductBarcodeValue implements ProductBarcode {
  @override
  final int id;

  @override
  final int productId;

  @override
  final int? productUnitId;

  @override
  final String barcode;

  @override
  final String barcodeType;

  @override
  final String? source;

  @override
  final bool isDefault;

  @override
  final bool isActive;

  @override
  final DateTime createdAt;

  @override
  final DateTime updatedAt;

  const _ProductBarcodeValue({
    required this.id,
    required this.productId,
    required this.productUnitId,
    required this.barcode,
    required this.barcodeType,
    required this.source,
    required this.isDefault,
    required this.isActive,
    required this.createdAt,
    required this.updatedAt,
  });
}
