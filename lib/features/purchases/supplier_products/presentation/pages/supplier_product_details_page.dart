import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../domain/entities/supplier_product.dart';
import '../bloc/supplier_products_bloc.dart';
import '../bloc/supplier_products_event.dart';
import '../bloc/supplier_products_state.dart';
import 'widgets/supplier_product_status_chip.dart';

class SupplierProductDetailsPage extends StatefulWidget {
  final int supplierId;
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
      if (mounted) _loadProduct();
    });
  }

  @override
  void didUpdateWidget(covariant SupplierProductDetailsPage oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.productId != widget.productId) {
      _loadProduct();
    }
  }

  void _loadProduct() {
    context.read<SupplierProductsBloc>().add(
          SupplierProductsEvent.getById(id: widget.productId),
        );
  }

  String _date(DateTime? value) {
    if (value == null) return 'غير محدد';

    return '${value.year}/${value.month.toString().padLeft(2, '0')}/${value.day.toString().padLeft(2, '0')}';
  }

  void _edit(SupplierProduct product) {
    context.pushNamed(
      'supplierProductEdit',
      pathParameters: {
        'supplierId': widget.supplierId.toString(),
        'id': product.id.toString(),
      },
      extra: product,
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SupplierProductsBloc, SupplierProductsState>(
      builder: (context, state) {
        final initialProduct =
            widget.initialProduct?.id == widget.productId
                ? widget.initialProduct
                : null;
        final product = state.selectedProduct ??
            (state.status == SupplierProductsStatus.success
                ? null
                : initialProduct);

        if (state.isLoading && product == null) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }

        if (product == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('تفاصيل المنتج')),
            body: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.error_outline, size: 55),
                  const SizedBox(height: 12),
                  Text(
                    state.errorMessage ?? 'لم يتم العثور على المنتج',
                  ),
                  const SizedBox(height: 12),
                  FilledButton(
                    onPressed: () {
                      _loadProduct();
                    },
                    child: const Text('إعادة المحاولة'),
                  ),
                ],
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
            onRefresh: () async {
              _loadProduct();
              await Future<void>.delayed(const Duration(milliseconds: 300));
            },
            child: ListView(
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
                          style: Theme.of(context).textTheme.titleLarge
                              ?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'المورد رقم ${product.supplierId}',
                        ),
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
                      value: '${product.purchasePrice} د.ل',
                    ),
                    _DetailRow(
                      label: 'آخر سعر شراء',
                      value: '${product.lastPurchasedPrice} د.ل',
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
                      value: '${product.lastPurchasedPrice} د.ل',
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