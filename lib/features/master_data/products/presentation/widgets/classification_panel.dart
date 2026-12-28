import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grocery_pos/features/master_data/categories/domain/entities/category.dart';
import 'package:grocery_pos/features/master_data/categories/presentation/pages/category_page.dart';
import 'package:grocery_pos/features/master_data/brands/domain/entities/brand.dart';
import 'package:grocery_pos/features/master_data/brands/presentation/pages/brand_page.dart';
import 'package:grocery_pos/features/master_data/products/presentation/bloc/products_bloc.dart';

Future<int?> editClassification(
  BuildContext context,
  bool brand, {
  int? id,
}) async {
  final bloc = context.read<ProductsBloc>();
  try {
    if (brand) {
      final old = id == null
          ? null
          : (await bloc.brands()).firstWhere((e) => e.id == id);
      if (!context.mounted) return null;
      final item = await showDialog<Brand>(
        context: context,
        builder: (_) => BrandFormDialog(
          brand: old,
          imageStorageService: bloc.imageStorageService,
        ),
      );
      if (item == null) return null;
      return await bloc.saveBrand(id, item);
    } else {
      final items = await bloc.categories();
      if (!context.mounted) return null;
      Category? value;
      await showDialog<void>(
        context: context,
        builder: (_) => CategoryFormDialog(
          category: items.where((e) => e.id == id).firstOrNull,
          categories: items,
          onSave: (v) => value = v,
        ),
      );
      if (value == null) return null;
      return await bloc.saveCategory(id, value!);
    }
  } catch (e) {
    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('تعذر الحفظ: $e')));
    }
    return null;
  }
}

class ClassificationPanel extends StatefulWidget {
  final bool brand;
  const ClassificationPanel({super.key, required this.brand});
  @override
  State<ClassificationPanel> createState() => _ClassificationPanelState();
}

class _ClassificationPanelState extends State<ClassificationPanel> {
  final query = ValueNotifier<String>('');
  @override
  void dispose() { query.dispose(); super.dispose(); }
  late final stream = widget.brand
      ? context.read<ProductsBloc>().watchBrands().map(
          (list) => [for (final e in list) (e.id, e.name, e.isActive)],
        )
      : context.read<ProductsBloc>().watchCategories().map(
          (list) => [for (final e in list) (e.id, e.name, e.isActive)],
        );
  @override
  Widget build(BuildContext context) {
    final counts = <int?, int>{};
    for (final p in context.watch<ProductsBloc>().state.products) {
      final key = widget.brand ? p.brandId : p.categoryId;
      counts[key] = (counts[key] ?? 0) + 1;
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.brand ? 'الماركات' : 'التصنيفات'),
        actions: [
          IconButton(
            onPressed: () => editClassification(context, widget.brand),
            icon: const Icon(Icons.add),
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: TextField(
              decoration: const InputDecoration(
                prefixIcon: Icon(Icons.search),
                hintText: 'بحث بالاسم',
              ),
              onChanged: (v) => query.value = v.trim().toLowerCase(),
            ),
          ),
          Expanded(
            child: ValueListenableBuilder<String>(
              valueListenable: query,
              builder: (_, term, _) => StreamBuilder(
              stream: stream,
              builder: (context, s) {
                if (s.hasError) return Text('تعذر التحميل: ${s.error}');
                if (!s.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final list = s.data!
                    .where((e) => e.$2.toLowerCase().contains(term))
                    .toList();
                if (list.isEmpty) {
                  return const Center(child: Text('لا توجد نتائج'));
                }
                return ListView.builder(
                  itemCount: list.length,
                  itemBuilder: (_, i) {
                    final (id, name, active) = list[i];
                    return ListTile(
                      title: Text(name),
                      subtitle: Text(
                        'المنتجات: ${counts[id] ?? 0} • ${active ? 'نشط' : 'معطّل'}',
                      ),
                      onTap: () => Navigator.pop(context, id),
                      trailing: IconButton(
                        tooltip: 'تعديل وتغيير الحالة',
                        icon: const Icon(Icons.edit_outlined),
                        onPressed: () =>
                            editClassification(context, widget.brand, id: id),
                      ),
                    );
                  },
                );
              },
            )),
          ),
        ],
      ),
    );
  }
}
