
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../app/router/app_navigation.dart';
import '../../domain/entities/supplier_product.dart';
import '../bloc/supplier_products_bloc.dart';
import '../bloc/supplier_products_event.dart';
import '../bloc/supplier_products_state.dart';
import 'widgets/supplier_product_status_chip.dart';

class SupplierProductDetailsPage extends StatefulWidget {
  /// معرّف المورد.
  final int supplierId;

  /// معرّف سجل ربط المنتج بالمورد (SupplierProduct.id).
  final int productId;

  final SupplierProduct? initialProduct;

  const SupplierProductDetailsPage({
    super.key,
    required this.supplierId,
    required this.productId,
    this.initialProduct,
  });

  @override
  State<SupplierProductDetailsPage> createState() =>
      _SupplierProductDetailsPageState();
}

class _SupplierProductDetailsPageState
    extends State<SupplierProductDetailsPage> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _loadProduct();
      }
    });
  }

  @override
  void didUpdateWidget(covariant SupplierProductDetailsPage oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.productId != widget.productId ||
        oldWidget.supplierId != widget.supplierId) {
      _loadProduct();
    }
  }

  /// تحميل سجل المنتج لدى المورد.
  Future<void> _loadProduct() async {
    if (!mounted) return;

    final bloc = context.read<SupplierProductsBloc>();

    // نبدأ الاستماع قبل إرسال الحدث حتى لا نفقد حالة التحميل.
    final loadingFuture = bloc.stream.firstWhere(
      (state) => state.isLoading,
    );

    bloc.add(
      SupplierProductsEvent.getById(id: widget.productId),
    );

    try {
      await loadingFuture;

      // انتظار انتهاء التحميل سواء بالنجاح أو بالفشل.
      await bloc.stream.firstWhere(
        (state) => !state.isLoading,
      );
    } catch (_) {
      // أخطاء التحميل تعرض من خلال حالة Bloc.
    }
  }

  String _date(DateTime? value) {
    if (value == null) return 'غير محدد';

    return '${value.year}/'
        '${value.month.toString().padLeft(2, '0')}/'
        '${value.day.toString().padLeft(2, '0')}';
  }

  String _price(num? value) {
    return '${value ?? 0} د.ل';
  }

  void _edit(SupplierProduct product) {
    AppNavigation.supplierProductEdit(
      context,
      supplierId: widget.supplierId,
      product: product,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SupplierProductsBloc, SupplierProductsState>(
      builder: (context, state) {
        final initialProduct =
            widget.initialProduct?.id == widget.productId &&
                    widget.initialProduct?.supplierId == widget.supplierId
                ? widget.initialProduct
                : null;

        final selectedProduct = state.selectedProduct;

        // منع عرض سجل سابق أو تابع لمورد آخر.
        final validSelectedProduct =
            selectedProduct?.id == widget.productId &&
                    selectedProduct?.supplierId == widget.supplierId
                ? selectedProduct
                : null;

        final product = validSelectedProduct ??
            (state.status == SupplierProductsStatus.success
                ? null
                : initialProduct);

        if (state.isLoading && product == null) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }

        if (product == null) {
          return Scaffold(
            appBar: AppBar(
              title: const Text('تفاصيل المنتج'),
            ),
            body: Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 55,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      state.errorMessage ?? 'لم يتم العثور على المنتج',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 12),
                    FilledButton.icon(
                      onPressed: state.isLoading ? null : _loadProduct,
                      icon: const Icon(Icons.refresh),
                      label: const Text('إعادة المحاولة'),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        return Scaffold(
          appBar: AppBar(
            title: const Text('تفاصيل المنتج لدى المورد'),
            actions: [
              IconButton(
                onPressed: () => _edit(product),
                icon: const Icon(Icons.edit_outlined),
                tooltip: 'تعديل',
              ),
            ],
          ),
          body: RefreshIndicator(
            onRefresh: _loadProduct,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.all(16),
              children: [
                if (state.status == SupplierProductsStatus.failure &&
                    state.errorMessage != null) ...[
                  Card(
                    color: Theme.of(context).colorScheme.errorContainer,
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              state.errorMessage!,
                              style: TextStyle(
                                color: Theme.of(context)
                                    .colorScheme
                                    .onErrorContainer,
                              ),
                            ),
                          ),
                          IconButton(
                            tooltip: 'إعادة المحاولة',
                            onPressed: _loadProduct,
                            icon: const Icon(Icons.refresh),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],

                // بيانات المنتج الرئيسية.
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 36,
                          backgroundColor:
                              Theme.of(context).colorScheme.primaryContainer,
                          child: Icon(
                            Icons.inventory_2_outlined,
                            size: 35,
                            color: Theme.of(context).colorScheme.primary,
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text(
                          'المنتج رقم ${product.productId}',
                          style:
                              Theme.of(context).textTheme.titleLarge?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                        ),
                        const SizedBox(height: 6),
                        Text('المورد رقم ${product.supplierId}'),
                        const SizedBox(height: 14),
                        SupplierProductStatusChip(
                          isActive: product.isActive,
                          isPreferred: product.isPreferred,
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                _DetailsSection(
                  title: 'بيانات المنتج',
                  icon: Icons.inventory_outlined,
                  children: [
                    _DetailRow(
                      label: 'رقم الربط',
                      value: product.id.toString(),
                    ),
                    _DetailRow(
                      label: 'رقم المنتج',
                      value: product.productId.toString(),
                    ),
                    _DetailRow(
                      label: 'رقم الوحدة',
                      value: product.productUnitId?.toString() ?? 'غير محدد',
                    ),
                    _DetailRow(
                      label: 'كود المورد',
                      value: product.supplierProductCode ?? 'غير محدد',
                    ),
                    _DetailRow(
                      label: 'الباركود',
                      value: product.supplierBarcode ?? 'غير محدد',
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                _DetailsSection(
                  title: 'الأسعار',
                  icon: Icons.payments_outlined,
                  children: [
                    _DetailRow(
                      label: 'سعر الشراء',
                      value: _price(product.purchasePrice),
                    ),
                    _DetailRow(
                      label: 'آخر سعر شراء',
                      value: _price(product.lastPurchasedPrice),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                _DetailsSection(
                  title: 'الطلب والتوصيل',
                  icon: Icons.local_shipping_outlined,
                  children: [
                    _DetailRow(
                      label: 'الحد الأدنى',
                      value: product.minimumOrderQuantity.toString(),
                    ),
                    _DetailRow(
                      label: 'الحد الأعلى',
                      value: product.maximumOrderQuantity == 0
                          ? 'غير محدد'
                          : product.maximumOrderQuantity.toString(),
                    ),
                    _DetailRow(
                      label: 'مدة التوصيل',
                      value: '${product.deliveryDays} يوم',
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                _DetailsSection(
                  title: 'سجل الشراء',
                  icon: Icons.history,
                  children: [
                    _DetailRow(
                      label: 'آخر تاريخ شراء',
                      value: _date(product.lastPurchaseAt),
                    ),
                    _DetailRow(
                      label: 'آخر سعر شراء',
                      value: _price(product.lastPurchasedPrice),
                    ),
                    _DetailRow(
                      label: 'تاريخ الإنشاء',
                      value: _date(product.createdAt),
                    ),
                    _DetailRow(
                      label: 'آخر تحديث',
                      value: _date(product.updatedAt),
                    ),
                  ],
                ),

                if (product.notes != null &&
                    product.notes!.trim().isNotEmpty) ...[
                  const SizedBox(height: 16),
                  _DetailsSection(
                    title: 'ملاحظات',
                    icon: Icons.notes,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(14),
                        child: Text(product.notes!),
                      ),
                    ],
                  ),
                ],

                const SizedBox(height: 25),

                FilledButton.icon(
                  onPressed: () => _edit(product),
                  icon: const Icon(Icons.edit_outlined),
                  label: const Text('تعديل بيانات المنتج'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _DetailsSection extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Widget> children;

  const _DetailsSection({
    required this.title,
    required this.icon,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Padding(
            padding: const EdgeInsets.all(14),
            child: Row(
              children: [
                Icon(icon, color: colors.primary),
                const SizedBox(width: 10),
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          ...children,
        ],
      ),
    );
  }
}

class _DetailRow extends StatelessWidget {
  final String label;
  final String value;

  const _DetailRow({
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 11,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                color: colors.onSurfaceVariant,
                fontSize: 13,
              ),
            ),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 13,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
