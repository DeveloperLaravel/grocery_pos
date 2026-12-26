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
            appBar: AppBar(title: const Text('تفاصيل المنتج')),
            body: Center(
              child: state.isLoading || state.status == ProductsStatus.initial
                  ? const CircularProgressIndicator()
                  : Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          state.errorMessage ?? 'المنتج غير موجود.',
                          textAlign: TextAlign.center,
                        ),
                        const SizedBox(height: 12),
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text('رجوع'),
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
                tooltip: 'تعديل المنتج',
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
                child: StreamBuilder(
                  stream: context.read<ProductsBloc>().catalog.watch(),
                  builder: (_, s) =>
                      ProductPhoto(s.data?.photos[productId], preview: true),
                ),
              ),
              _ProductInfoCard(
                icon: Icons.inventory_2_outlined,
                title: 'معلومات المنتج',
                children: [
                  _ProductInfoRow(label: 'الاسم', value: product.name),
                  _ProductInfoRow(
                    label: 'النوع',
                    value: _productTypeLabel(product.productType),
                  ),
                  _ProductInfoRow(
                    label: 'الوحدة الأساسية',
                    value: product.baseUnit,
                  ),
                  _ProductInfoRow(
                    label: 'الحالة',
                    value: product.isActive ? 'نشط' : 'غير نشط',
                  ),
                  if (product.description?.trim().isNotEmpty == true)
                    _ProductInfoRow(
                      label: 'الوصف',
                      value: product.description!,
                    ),
                ],
              ),
              const SizedBox(height: 14),
              _ProductInfoCard(
                icon: Icons.sell_outlined,
                title: 'الأسعار والمخزون',
                children: [
                  _ProductInfoRow(
                    label: 'سعر التكلفة',
                    value: product.costPrice.toStringAsFixed(3),
                  ),
                  _ProductInfoRow(
                    label: 'سعر البيع',
                    value: product.salePrice.toStringAsFixed(3),
                  ),
                  _ProductInfoRow(
                    label: 'الكمية المتاحة',
                    value: product.quantity.toString(),
                  ),
                  _ProductInfoRow(
                    label: 'حد إعادة الطلب',
                    value: product.minStock.toString(),
                  ),
                  _ProductInfoRow(
                    label: 'يسمح بالكمية العشرية',
                    value: product.allowDecimalQuantity ? 'نعم' : 'لا',
                  ),
                ],
              ),
              const SizedBox(height: 14),
              _ProductInfoCard(
                icon: Icons.tune_rounded,
                title: 'إدارة المنتج',
                children: [
                  _ProductAction(
                    icon: Icons.photo_library_outlined,
                    label: 'صور المنتج',
                    onTap: () => imageEditor(context, productId),
                  ),
                  _ProductAction(
                    icon: Icons.straighten_outlined,
                    label: 'وحدات المنتج',
                    onTap: () => unitEditor(context, productId, product.name),
                  ),
                  _ProductAction(
                    icon: Icons.qr_code_2_rounded,
                    label: 'باركود المنتج',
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

  String _productTypeLabel(String type) {
    switch (type) {
      case 'weight':
        return 'وزني';
      case 'volume':
        return 'حجمي';
      default:
        return 'قطعة';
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
      trailing: const Icon(Icons.chevron_left_rounded),
      onTap: onTap,
    );
  }
}
