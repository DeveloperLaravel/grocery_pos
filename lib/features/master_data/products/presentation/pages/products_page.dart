import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grocery_pos/app/di/injection.dart';
import 'package:grocery_pos/features/master_data/products/presentation/bloc/products_bloc.dart';
import 'package:grocery_pos/features/master_data/products/presentation/bloc/products_state.dart';
import 'package:grocery_pos/features/master_data/products/presentation/bloc/products_event.dart';
import 'package:grocery_pos/features/master_data/products/domain/entities/product/product.dart';
import 'package:grocery_pos/features/master_data/products/data/catalog_repository.dart';
import 'package:grocery_pos/features/master_data/products/presentation/pages/product_details_page.dart';
import 'package:grocery_pos/features/master_data/products/presentation/widgets/catalog_results.dart';
import 'package:grocery_pos/features/master_data/products/presentation/widgets/classification_panel.dart';
import 'package:grocery_pos/features/master_data/products/presentation/widgets/catalog_dialogs.dart';

class ProductsPage extends StatefulWidget {
  final bool pos;
  const ProductsPage({super.key, this.pos = false});
  @override
  State<ProductsPage> createState() => _ProductsPageState();
}

class _ProductsPageState extends State<ProductsPage> {
  final search = TextEditingController();
  late final bloc = context.read<ProductsBloc>();
  late Stream<CatalogIndex> stream = bloc.catalog.watch();
  bool grid = true;
  int? category, brand;
  int activity = 0, stock = 0, sort = 0;
  bool missing = false;
  @override
  void initState() {
    super.initState();
    bloc.add(const WatchProducts());
  }

  @override
  void dispose() {
    search.dispose();
    super.dispose();
  }

  void reload() {
    setState(() => stream = bloc.catalog.watch());
    bloc.add(const WatchProducts());
  }

  void clear() {
    setState(() {
      search.clear();
      category = brand = null;
      activity = stock = sort = 0;
      missing = false;
    });
  }

  Future<void> groups(bool isBrand) async {
    final id = await panel<int>(
      context,
      BlocProvider.value(
        value: bloc,
        child: ClassificationPanel(brand: isBrand),
      ),
      width: 480,
      side: true,
    );
    if (id != null && mounted) {
      setState(() {
        if (isBrand) {
          brand = id;
        } else {
          category = id;
        }
      });
    }
  }

  void open(Product p) {
    if (widget.pos) {
      showDialog<void>(
        context: context,
        builder: (_) => AlertDialog(
          title: Text(p.name),
          content: Text(
            '${money(p.salePrice)} • المتاح ${p.quantity} ${p.baseUnit}',
          ),
        ),
      );
      return;
    }
    panel<void>(
      context,
      BlocProvider(
        create: (_) =>
            getIt<ProductsBloc>()..add(ProductsEvent.getById(id: p.id)),
        child: ProductDetailsPage(productId: p.id),
      ),
      side: true,
      width: 520,
    );
  }

  Future<void> _confirmDelete(Product product) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        icon: const Icon(
          Icons.delete_outline_rounded,
          color: Colors.red,
          size: 34,
        ),
        title: const Text('حذف المنتج'),
        content: Text(
          'هل أنت متأكد من حذف المنتج «${product.name}»؟',
          textAlign: TextAlign.center,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('حذف'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      context.read<ProductsBloc>().add(ProductsEvent.delete(product.id));
    }
  }

  void more(Product p) {
    showModalBottomSheet<void>(
      context: context,
      builder: (sheet) => Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (final (label, icon, action) in [
            ('تفاصيل المنتج', Icons.visibility_outlined, () => open(p)),
            (
              'تعديل المنتج',
              Icons.edit_outlined,
              () => productEditor(context, p.id),
            ),
            (
              'صور المنتج',
              Icons.photo_library_outlined,
              () => imageEditor(context, p.id),
            ),
            (
              'وحدات البيع والشراء',
              Icons.straighten,
              () => unitEditor(context, p.id, p.name),
            ),
            (
              'الباركود',
              Icons.barcode_reader,
              () => barcodeEditor(context, p.id, p.name),
            ),
            ('حذف المنتج', Icons.delete_outline, () => _confirmDelete(p)),
          ])
            ListTile(
              leading: Icon(icon),
              title: Text(label),
              onTap: () {
                Navigator.pop(sheet);
                action();
              },
            ),
        ],
      ),
    );
  }

  Widget choice(List<String> options, int value, ValueChanged<int> change) =>
      DropdownButton<int>(
        value: value,
        items: [
          for (final (i, label) in options.indexed)
            DropdownMenuItem(value: i, child: Text(label)),
        ],
        onChanged: (v) => setState(() => change(v!)),
      );
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: const Color(0xfff5f8f6),
    body: BlocConsumer<ProductsBloc, ProductsState>(
      listener: (_, state) {
        final msg = state.errorMessage ?? state.successMessage;
        if (msg != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(msg)));
        }
      },
      listenWhen: (a, b) =>
          a.errorMessage != b.errorMessage ||
          a.successMessage != b.successMessage,
      builder: (_, state) => StreamBuilder(
        stream: stream,
        builder: (_, snapshot) {
          if (snapshot.hasError ||
              state.errorMessage != null && state.products.isEmpty) {
            return Center(
              child: TextButton(
                onPressed: reload,
                child: Text(
                  'تعذر تحميل البيانات • إعادة المحاولة\n${snapshot.error ?? state.errorMessage}',
                ),
              ),
            );
          }
          if (!snapshot.hasData || state.status == ProductsStatus.initial) {
            return const Center(child: CircularProgressIndicator());
          }
          final index = snapshot.data!;
          final all = state.products;
          final q = search.text.trim().toLowerCase();
          final items =
              all.where((p) {
                if (widget.pos && !p.isActive ||
                    category != null && category != p.categoryId ||
                    brand != null && brand != p.brandId ||
                    activity == 1 && !p.isActive ||
                    activity == 2 && p.isActive ||
                    stock == 1 && !low(p) ||
                    stock == 2 && p.quantity > 0 ||
                    missing && index.photos.containsKey(p.id)) {
                  return false;
                }
                return q.isEmpty ||
                    [
                      p.name,
                      p.id.toString(),
                      index.categories[p.categoryId] ?? '',
                      index.brands[p.brandId] ?? '',
                      ...?index.codes[p.id],
                    ].any((v) => v.toLowerCase().contains(q));
              }).toList()..sort(
                (a, b) => switch (sort) {
                  1 => a.salePrice.compareTo(b.salePrice),
                  2 => a.quantity.compareTo(b.quantity),
                  3 => b.id.compareTo(a.id),
                  _ => a.name.compareTo(b.name),
                },
              );
          return CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.all(18),
                sliver: SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          if (widget.pos) const CloseButton(),
                          Text(
                            widget.pos ? 'منتجات نقطة البيع' : 'إدارة المنتجات',
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          if (!widget.pos) ...[
                            FilledButton.icon(
                              onPressed: () => productEditor(context),
                              icon: const Icon(Icons.add),
                              label: const Text('إضافة منتج'),
                            ),
                            for (final b in [false, true])
                              OutlinedButton.icon(
                                onPressed: () => editClassification(context, b),
                                icon: const Icon(Icons.add),
                                label: Text(b ? 'إضافة ماركة' : 'إضافة تصنيف'),
                              ),
                          ],
                          IconButton(
                            tooltip: 'تحديث البيانات',
                            onPressed: reload,
                            icon: const Icon(Icons.refresh),
                          ),
                        ],
                      ),
                      if (!widget.pos)
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 14),
                          child: Wrap(
                            spacing: 8,
                            runSpacing: 6,
                            children: [
                              for (final (label, n, icon, tap) in [
                                (
                                  'المنتجات',
                                  all.length,
                                  Icons.inventory_2_outlined,
                                  clear,
                                ),
                                (
                                  'التصنيفات',
                                  index.categories.length,
                                  Icons.category_outlined,
                                  () => groups(false),
                                ),
                                (
                                  'الماركات',
                                  index.brands.length,
                                  Icons.sell_outlined,
                                  () => groups(true),
                                ),
                                (
                                  'منخفض',
                                  all.where(low).length,
                                  Icons.warning_amber,
                                  () => setState(() => stock = 1),
                                ),
                                (
                                  'نافد',
                                  all.where((p) => p.quantity <= 0).length,
                                  Icons.remove_shopping_cart,
                                  () => setState(() => stock = 2),
                                ),
                              ])
                                ActionChip(
                                  avatar: Icon(icon),
                                  label: Text('$label   $n'),
                                  onPressed: tap,
                                ),
                            ],
                          ),
                        ),
                      TextField(
                        controller: search,
                        autofocus: true,
                        decoration: InputDecoration(
                          filled: true,
                          fillColor: Colors.white,
                          prefixIcon: const Icon(Icons.search),
                          hintText:
                              'الاسم، الباركود، رقم المنتج، التصنيف أو الماركة',
                          suffixIcon: IconButton(
                            onPressed: clear,
                            tooltip: 'مسح الفلاتر',
                            icon: const Icon(Icons.clear),
                          ),
                        ),
                        onChanged: (_) => setState(() {}),
                        onSubmitted: (_) {
                          final exact = items
                              .where(
                                (p) =>
                                    index.codes[p.id]?.contains(
                                      search.text.trim(),
                                    ) ??
                                    false,
                              )
                              .firstOrNull;
                          if (exact != null) open(exact);
                        },
                      ),
                      Wrap(
                        spacing: 16,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          if (category != null)
                            InputChip(
                              label: Text(
                                index.categories[category] ?? 'تصنيف',
                              ),
                              onDeleted: () => setState(() => category = null),
                            ),
                          if (brand != null)
                            InputChip(
                              label: Text(index.brands[brand] ?? 'ماركة'),
                              onDeleted: () => setState(() => brand = null),
                            ),
                          if (!widget.pos)
                            choice(
                              ['كل الحالات', 'نشط', 'غير نشط'],
                              activity,
                              (v) => activity = v,
                            ),
                          choice(
                            ['كل الأرصدة', 'منخفض المخزون', 'نافد'],
                            stock,
                            (v) => stock = v,
                          ),
                          choice(
                            [
                              'حسب الاسم',
                              'الأقل سعراً',
                              'الأقل كمية',
                              'الأحدث',
                            ],
                            sort,
                            (v) => sort = v,
                          ),
                          FilterChip(
                            label: const Text('بلا صور'),
                            selected: missing,
                            onSelected: (v) => setState(() => missing = v),
                          ),
                          Text('${items.length} نتيجة'),
                          IconButton(
                            tooltip: grid ? 'جدول' : 'بطاقات',
                            onPressed: () => setState(() => grid = !grid),
                            icon: Icon(
                              grid
                                  ? Icons.table_rows_outlined
                                  : Icons.grid_view,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                sliver: CatalogResults(
                  items: items,
                  index: index,
                  grid: grid,
                  open: open,
                  more: widget.pos ? null : more,
                ),
              ),
            ],
          );
        },
      ),
    ),
  );
}
