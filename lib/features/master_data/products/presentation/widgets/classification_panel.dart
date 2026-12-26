import 'package:grocery_pos/features/master_data/categories/domain/usecases/create_category.dart';
import 'package:grocery_pos/features/master_data/brands/domain/usecases/create_brand.dart';
import 'package:grocery_pos/features/master_data/categories/domain/usecases/update_category.dart';
import 'package:grocery_pos/features/master_data/brands/domain/usecases/update_brand.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grocery_pos/app/di/injection.dart';
import 'package:grocery_pos/core/services/image_storage_service.dart';
import 'package:grocery_pos/features/master_data/categories/domain/entities/category.dart';
import 'package:grocery_pos/features/master_data/categories/domain/repositories/category_repository.dart';
import 'package:grocery_pos/features/master_data/categories/presentation/pages/category_page.dart';
import 'package:grocery_pos/features/master_data/brands/domain/entities/brand.dart';
import 'package:grocery_pos/features/master_data/brands/domain/repositories/brand_repository.dart';
import 'package:grocery_pos/features/master_data/brands/presentation/pages/brand_page.dart';
import 'package:grocery_pos/features/master_data/products/presentation/bloc/products_bloc.dart';

Future<int?> editClassification(
  BuildContext context,
  bool brand, {
  int? id,
}) async {
  try {
    if (brand) {
      final repo = getIt<BrandRepository>();
      final old = id == null
          ? null
          : (await repo.getAllBrands()).firstWhere((e) => e.id == id);
      if (!context.mounted) return null;
      final item = await showDialog<Brand>(
        context: context,
        builder: (_) => BrandFormDialog(
          brand: old,
          imageStorageService: getIt<ImageStorageService>(),
        ),
      );
      if (item == null) return null;
      if (id == null) return await getIt<CreateBrand>()(item);
      if (!await getIt<UpdateBrand>()(item)) {
        throw StateError('تعذر التعديل');
      }
    } else {
      final repo = getIt<CategoryRepository>();
      final items = await repo.getAllCategories();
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
      if (id == null) return await getIt<CreateCategory>()(value!);
      if (!await getIt<UpdateCategory>()(value!)) {
        throw StateError('تعذر التعديل');
      }
    }
    return id;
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
  String query = '';
  late final stream = widget.brand
      ? getIt<BrandRepository>().watchAllBrands().map(
          (list) => [for (final e in list) (e.id, e.name, e.isActive)],
        )
      : getIt<CategoryRepository>().watchAllCategories().map(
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
              onChanged: (v) => setState(() => query = v.trim().toLowerCase()),
            ),
          ),
          Expanded(
            child: StreamBuilder(
              stream: stream,
              builder: (context, s) {
                if (s.hasError) return Text('تعذر التحميل: ${s.error}');
                if (!s.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final list = s.data!
                    .where((e) => e.$2.toLowerCase().contains(query))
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
            ),
          ),
        ],
      ),
    );
  }
}
