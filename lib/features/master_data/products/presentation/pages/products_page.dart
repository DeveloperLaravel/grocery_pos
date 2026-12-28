import '../widgets/stock_actions.dart';
import '../../domain/entities/catalog.dart';
import 'package:go_router/go_router.dart';
import '../widgets/catalog_count.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:grocery_pos/app/di/injection.dart';
import 'package:grocery_pos/features/master_data/products/presentation/bloc/products_bloc.dart';
import 'package:grocery_pos/features/master_data/products/presentation/bloc/products_state.dart';
import 'package:grocery_pos/features/master_data/products/presentation/bloc/products_event.dart';
import 'package:grocery_pos/features/master_data/products/domain/entities/product/product.dart';
import 'package:grocery_pos/features/master_data/products/domain/entities/catalog_filter.dart';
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
  void changeFilter(CatalogFilter value) =>
      bloc.add(ProductsEvent.filterChanged(value));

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
    bloc.add(const WatchProducts());
  }

  void clear() {
    search.clear();
    changeFilter(CatalogFilter(grid: bloc.state.filter.grid));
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
      final filter = bloc.state.filter;
      changeFilter(
        isBrand ? filter.copyWith(brand: id) : filter.copyWith(category: id),
      );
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
        icon: Icon(
          Icons.delete_outline_rounded,
          color: Theme.of(dialogContext).colorScheme.error,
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
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(dialogContext).colorScheme.error,
            ),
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
      builder: (sheet) => SingleChildScrollView(
        child: Column(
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
              for (final pair in stockActions)
                (
                  pair.label,
                  Icons.warehouse_outlined,
                  () => stockDialog(context, bloc, p.id, p.name, pair.action),
                ),
              (
                p.isActive ? 'تعطيل المنتج' : 'تفعيل المنتج',
                Icons.power_settings_new,
                () async {
                  try {
                    await bloc.applyEdits([
                      (
                        product: p.id,
                        active: !p.isActive,
                        stock: null,
                        units: null,
                      ),
                    ]);
                  } catch (e) {
                    if (mounted) {
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text(e.toString())));
                    }
                  }
                },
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
        onChanged: (v) => change(v!),
      );
  @override
  Widget build(BuildContext context) => Scaffold(
    backgroundColor: Theme.of(context).scaffoldBackgroundColor,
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
      builder: (_, state) {
        if (state.indexError != null ||
            state.errorMessage != null && state.products.isEmpty) {
          return Center(
            child: TextButton(
              onPressed: reload,
              child: Text(
                'تعذر تحميل البيانات • إعادة المحاولة\n${state.indexError ?? state.errorMessage}',
              ),
            ),
          );
        }
        if (state.index == null || state.status == ProductsStatus.initial) {
          return const Center(child: CircularProgressIndicator());
        }
        final index = state.index!;
        final all = state.products;
        final filter = state.filter;
        final category = filter.category, brand = filter.brand;
        final activity = filter.activity,
            stock = filter.stock,
            sort = filter.sort;
        final grid = filter.grid, missing = filter.missing;
        final items = filter.apply(all, index, pos: widget.pos);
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
                          OutlinedButton(
                            onPressed: () => selectStock(
                              context,
                              bloc,
                              all,
                              StockAction.add,
                            ),
                            child: const Text('إدخال كمية'),
                          ),
                          OutlinedButton(
                            onPressed: () => selectStock(
                              context,
                              bloc,
                              all,
                              StockAction.opening,
                            ),
                            child: const Text('رصيد افتتاحي جماعي'),
                          ),
                          OutlinedButton(
                            onPressed: () => context.push('/inventory/counts'),
                            child: const Text('جرد المخزون'),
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
                                () => changeFilter(filter.copyWith(stock: 1)),
                              ),
                              (
                                'نافد',
                                all.where((p) => p.quantity <= 0).length,
                                Icons.remove_shopping_cart,
                                () => changeFilter(filter.copyWith(stock: 2)),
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
                        fillColor: Theme.of(context).colorScheme.surface,
                        prefixIcon: const Icon(Icons.search),
                        hintText:
                            'الاسم، الباركود، رقم المنتج، التصنيف أو الماركة',
                        suffixIcon: IconButton(
                          onPressed: clear,
                          tooltip: 'مسح الفلاتر',
                          icon: const Icon(Icons.clear),
                        ),
                      ),
                      onChanged: (v) => changeFilter(filter.copyWith(query: v)),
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
                            label: Text(index.categories[category] ?? 'تصنيف'),
                            onDeleted: () =>
                                changeFilter(filter.copyWith(category: null)),
                          ),
                        if (brand != null)
                          InputChip(
                            label: Text(index.brands[brand] ?? 'ماركة'),
                            onDeleted: () =>
                                changeFilter(filter.copyWith(brand: null)),
                          ),
                        if (!widget.pos)
                          choice(
                            ['كل الحالات', 'نشط', 'غير نشط'],
                            activity,
                            (v) => changeFilter(filter.copyWith(activity: v)),
                          ),
                        choice(
                          ['كل الأرصدة', 'منخفض المخزون', 'نافد'],
                          stock,
                          (v) => changeFilter(filter.copyWith(stock: v)),
                        ),
                        choice(
                          ['حسب الاسم', 'الأقل سعراً', 'الأقل كمية', 'الأحدث'],
                          sort,
                          (v) => changeFilter(filter.copyWith(sort: v)),
                        ),
                        FilterChip(
                          label: const Text('بلا صور'),
                          selected: missing,
                          onSelected: (v) =>
                              changeFilter(filter.copyWith(missing: v)),
                        ),
                        BlocSelector<
                          ProductsBloc,
                          ProductsState,
                          CatalogFilter
                        >(
                          selector: (state) => state.filter,
                          builder: (_, value) => CatalogCount(
                            count: items.length,
                            filtered: value != CatalogFilter(grid: value.grid),
                          ),
                        ),
                        IconButton(
                          tooltip: grid ? 'جدول' : 'بطاقات',
                          onPressed: () =>
                              changeFilter(filter.copyWith(grid: !grid)),
                          icon: Icon(
                            grid ? Icons.table_rows_outlined : Icons.grid_view,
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
  );
}
