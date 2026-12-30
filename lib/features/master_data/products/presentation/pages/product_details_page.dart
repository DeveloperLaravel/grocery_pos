import 'package:grocery_pos/features/master_data/products/presentation/widgets/unit_text.dart';
import 'package:grocery_pos/features/master_data/products/presentation/widgets/catalog_dialogs.dart';
import 'package:grocery_pos/features/master_data/products/presentation/widgets/product_photo.dart';
import 'package:grocery_pos/features/master_data/products/presentation/bloc/products_event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/products_bloc.dart';
import '../bloc/products_state.dart';

class ProductDetailsPage extends StatelessWidget {
  final int productId;

  const ProductDetailsPage({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductsBloc, ProductsState>(
      builder: (context, state) {
        final product = state.selectedProduct;
        if (product == null || product.id != productId) {
          return Scaffold(
            appBar: AppBar(
              title: Text(trUnit(context, 'تفاصيل المنتج', 'Product details')),
            ),
            body: Center(
              child: state.isLoading || state.status == ProductsStatus.initial
                  ? const CircularProgressIndicator()
                  : Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          state.errorMessage ??
                              trUnit(
                                context,
                                'المنتج غير موجود.',
                                'Product not found.',
                              ),
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: Text(trUnit(context, 'رجوع', 'Back')),
                        ),
                      ],
                    ),
            ),
          );
        }

        return Scaffold(
          appBar: AppBar(
            title: Text(
              product.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            actions: [
              IconButton(
                tooltip: trUnit(context, 'تعديل المنتج', 'Edit product'),
                onPressed: () async {
                  await productEditor(context, productId);
                  if (context.mounted) {
                    context.read<ProductsBloc>().add(
                      ProductsEvent.getById(id: productId),
                    );
                  }
                },
                icon: const Icon(Icons.edit_outlined),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              SizedBox(
                height: 170,
                child: BlocSelector<ProductsBloc, ProductsState, String?>(
                  selector: (s) => s.index?.photos[productId],
                  builder: (_, path) => ProductPhoto(path, preview: true),
                ),
              ),
              _ProductInfoCard(
                icon: Icons.inventory_2_outlined,
                title: trUnit(context, 'معلومات المنتج', 'Product information'),
                children: [
                  _ProductInfoRow(
                    label: trUnit(context, 'الاسم', 'Name'),
                    value: product.name,
                  ),
                  _ProductInfoRow(
                    label: trUnit(context, 'النوع', 'Type'),
                    value: _productTypeLabel(context, product.productType),
                  ),
                  _ProductInfoRow(
                    label: trUnit(context, 'الوحدة الأساسية', 'Base unit'),
                    value: product.baseUnit,
                  ),
                  _ProductInfoRow(
                    label: trUnit(context, 'الحالة', 'Status'),
                    value: product.isActive
                        ? trUnit(context, 'نشط', 'Active')
                        : trUnit(context, 'غير نشط', 'Inactive'),
                  ),
                  if (product.description?.trim().isNotEmpty == true)
                    _ProductInfoRow(
                      label: trUnit(context, 'الوصف', 'Description'),
                      value: product.description!,
                    ),
                ],
              ),
              const SizedBox(height: 14),
              _ProductInfoCard(
                icon: Icons.sell_outlined,
                title: trUnit(context, 'الأسعار والمخزون', 'Prices and stock'),
                children: [
                  _ProductInfoRow(
                    label: trUnit(context, 'سعر التكلفة', 'Cost price'),
                    value: product.costPrice.toStringAsFixed(3),
                  ),
                  _ProductInfoRow(
                    label: trUnit(context, 'سعر البيع', 'Selling price'),
                    value: product.salePrice.toStringAsFixed(3),
                  ),
                  _ProductInfoRow(
                    label: trUnit(
                      context,
                      'الكمية المتاحة',
                      'Available quantity',
                    ),
                    value: product.quantity.toString(),
                  ),
                  _ProductInfoRow(
                    label: trUnit(context, 'حد إعادة الطلب', 'Reorder level'),
                    value: product.minStock.toString(),
                  ),
                  _ProductInfoRow(
                    label: trUnit(
                      context,
                      'يسمح بالكمية العشرية',
                      'Decimal quantities',
                    ),
                    value: product.allowDecimalQuantity
                        ? trUnit(context, 'نعم', 'Yes')
                        : trUnit(context, 'لا', 'No'),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              _ProductInfoCard(
                icon: Icons.tune_rounded,
                title: trUnit(context, 'إدارة المنتج', 'Manage product'),
                children: [
                  _ProductAction(
                    icon: Icons.photo_library_outlined,
                    label: trUnit(context, 'صور المنتج', 'Product images'),
                    onTap: () => imageEditor(context, productId),
                  ),
                  _ProductAction(
                    icon: Icons.straighten_outlined,
                    label: trUnit(context, 'وحدات المنتج', 'Product units'),
                    onTap: () async {
                      final id = await editUnitsResult(
                        context,
                        productId,
                        product.name,
                      );
                      if (id != null && context.mounted) Navigator.pop(context);
                    },
                  ),
                  _ProductAction(
                    icon: Icons.qr_code_2_rounded,
                    label: trUnit(context, 'باركود المنتج', 'Product barcodes'),
                    onTap: () =>
                        barcodeEditor(context, productId, product.name),
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  String _productTypeLabel(BuildContext context, String type) {
    switch (type) {
      case 'weight':
        return trUnit(context, 'وزني', 'Weight');
      case 'volume':
        return trUnit(context, 'حجمي', 'Volume');
      default:
        return trUnit(context, 'قطعة', 'Piece');
    }
  }
}

class _ProductInfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final List<Widget> children;

  const _ProductInfoCard({
    required this.icon,
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Icon(icon, color: colors.primary),
                const SizedBox(width: 10),
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    );
  }
}

class _ProductInfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _ProductInfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 130,
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          Expanded(child: Text(value, textAlign: TextAlign.start)),
        ],
      ),
    );
  }
}

class _ProductAction extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  const _ProductAction({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon),
      title: Text(label),
      trailing: const Icon(Icons.arrow_forward_ios_rounded),
      onTap: onTap,
    );
  }
}
