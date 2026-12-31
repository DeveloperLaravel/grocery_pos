import 'package:grocery_pos/features/master_data/products/presentation/widgets/unit_text.dart';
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
            trUnit(
              context,
              '${unitMoney(context, p.salePrice)} • المتاح ${p.quantity} ${p.baseUnit}',
              '${unitMoney(context, p.salePrice)} • Available ${p.quantity} ${p.baseUnit}',
            ),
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
        title: Text(trUnit(context, 'حذف المنتج', 'Delete product')),
        content: Text(
          trUnit(
            context,
            'هل أنت متأكد من حذف المنتج «${product.name}»؟',
            'Delete “${product.name}”?',
          ),
          textAlign: TextAlign.center,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: Text(trUnit(context, 'إلغاء', 'Cancel')),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(dialogContext).colorScheme.error,
            ),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: Text(trUnit(context, 'حذف', 'Delete')),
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
              (
                trUnit(context, 'تفاصيل المنتج', 'Product details'),
                Icons.visibility_outlined,
                () => open(p),
              ),
              (
                trUnit(context, 'تعديل المنتج', 'Edit product'),
                Icons.edit_outlined,
                () => productEditor(context, p.id),
              ),
              (
                trUnit(context, 'صور المنتج', 'Product images'),
                Icons.photo_library_outlined,
                () => imageEditor(context, p.id),
              ),
              (
                trUnit(
                  context,
                  'وحدات البيع والشراء',
                  'Sales and purchase units',
                ),
                Icons.straighten,
                () => unitEditor(context, p.id, p.name),
              ),
              (
                trUnit(context, 'الباركود', 'Barcode'),
                Icons.barcode_reader,
                () => barcodeEditor(context, p.id, p.name),
              ),
              for (final pair in stockActions)
                (
                  englishUnits(context)
                      ? const [
                          'Add stock',
                          'Adjust stock',
                          'Transfer stock',
                          'Movement history',
                        ][stockActions.indexOf(pair)]
                      : pair.label,
                  Icons.warehouse_outlined,
                  () => stockDialog(context, bloc, p.id, p.name, pair.action),
                ),
              (
                p.isActive
                    ? trUnit(context, 'تعطيل المنتج', 'Disable product')
                    : trUnit(context, 'تفعيل المنتج', 'Enable product'),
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
              (
                trUnit(context, 'حذف المنتج', 'Delete product'),
                Icons.delete_outline,
                () => _confirmDelete(p),
              ),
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
                trUnit(
                  context,
                  'تعذر تحميل البيانات • إعادة المحاولة',
                  'Unable to load data • Retry',
                ),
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
                          widget.pos
                              ? trUnit(
                                  context,
                                  'منتجات نقطة البيع',
                                  'Point of sale products',
                                )
                              : trUnit(
                                  context,
                                  'إدارة المنتجات',
                                  'Manage products',
                                ),
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        if (!widget.pos) ...[
                          if (all.isNotEmpty) FilledButton.icon(
                            onPressed: () => productEditor(context),
                            icon: const Icon(Icons.add),
                            label: Text(
                              trUnit(context, 'إضافة منتج', 'Add product'),
                            ),
                          ),
                          if (all.isNotEmpty)
                            PopupMenuButton<String>(
                              tooltip: trUnit(context, 'إدارة الكميات', 'Stock actions'),
                              onSelected: (value) {
                                if (value == 'count') {
                                  context.push('/inventory/counts');
                                } else {
                                  selectStock(context, bloc, all,
                                      value == 'add' ? StockAction.add : StockAction.opening);
                                }
                              },
                              itemBuilder: (_) => [
                                PopupMenuItem(value:'add',child:Text(trUnit(context,'إدخال كمية','Enter quantity'))),
                                PopupMenuItem(value:'opening',child:Text(trUnit(context,'رصيد افتتاحي جماعي','Bulk opening balances'))),
                                PopupMenuItem(value:'count',child:Text(trUnit(context,'جرد المخزون','Stock count'))),
                              ],
                              child: Chip(avatar:const Icon(Icons.inventory_2_outlined),
                                label:Text(trUnit(context,'إدارة الكميات','Stock actions'))),
                            ),
                          PopupMenuButton<String>(
                            tooltip: trUnit(context,'المزيد','More'),
                            onSelected:(value) {
                              if(value=='advanced') {
                                advancedEditor(context);
                              } else {
                                editClassification(context,value=='brand');
                              }
                            },
                            itemBuilder:(_) => [
                              PopupMenuItem(value:'advanced',child:Text(trUnit(context,'إضافة منتج متقدمة','Advanced product entry'))),
                              PopupMenuItem(value:'category',child:Text(trUnit(context,'إضافة تصنيف','Add category'))),
                              PopupMenuItem(value:'brand',child:Text(trUnit(context,'إضافة ماركة','Add brand'))),
                            ],
                            child:Chip(avatar:const Icon(Icons.more_horiz),
                              label:Text(trUnit(context,'المزيد','More'))),
                          ),
                        ],
                        IconButton(
                          tooltip: trUnit(context, 'تحديث البيانات', 'Refresh'),
                          onPressed: reload,
                          icon: const Icon(Icons.refresh),
                        ),
                      ],
                    ),
                    if (all.isNotEmpty || widget.pos) ...[
                    if (!widget.pos)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        child: Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children: [
                            for (final (label, n, icon, tap) in [
                              (
                                trUnit(context, 'المنتجات', 'Products'),
                                all.length,
                                Icons.inventory_2_outlined,
                                clear,
                              ),
                              (
                                trUnit(context, 'التصنيفات', 'Categories'),
                                index.categories.length,
                                Icons.category_outlined,
                                () => groups(false),
                              ),
                              (
                                trUnit(context, 'الماركات', 'Brands'),
                                index.brands.length,
                                Icons.sell_outlined,
                                () => groups(true),
                              ),
                              (
                                trUnit(context, 'منخفض', 'Low'),
                                all.where(low).length,
                                Icons.warning_amber,
                                () => changeFilter(filter.copyWith(stock: 1)),
                              ),
                              (
                                trUnit(context, 'نافد', 'Out of stock'),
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
                        hintText: trUnit(
                          context,
                          'الاسم، الباركود، رقم المنتج، التصنيف أو الماركة',
                          'Name, barcode, product ID, category or brand',
                        ),
                        suffixIcon: IconButton(
                          onPressed: clear,
                          tooltip: trUnit(
                            context,
                            'مسح الفلاتر',
                            'Clear filters',
                          ),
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
                            label: Text(
                              index.categories[category] ??
                                  trUnit(context, 'تصنيف', 'Category'),
                            ),
                            onDeleted: () =>
                                changeFilter(filter.copyWith(category: null)),
                          ),
                        if (brand != null)
                          InputChip(
                            label: Text(
                              index.brands[brand] ??
                                  trUnit(context, 'ماركة', 'Brand'),
                            ),
                            onDeleted: () =>
                                changeFilter(filter.copyWith(brand: null)),
                          ),
                        if (!widget.pos)
                          choice(
                            [
                              trUnit(context, 'كل الحالات', 'All statuses'),
                              trUnit(context, 'نشط', 'Active'),
                              trUnit(context, 'غير نشط', 'Inactive'),
                            ],
                            activity,
                            (v) => changeFilter(filter.copyWith(activity: v)),
                          ),
                        choice(
                          [
                            trUnit(context, 'كل الأرصدة', 'All stock levels'),
                            trUnit(context, 'منخفض المخزون', 'Low stock'),
                            trUnit(context, 'نافد', 'Out of stock'),
                          ],
                          stock,
                          (v) => changeFilter(filter.copyWith(stock: v)),
                        ),
                        choice(
                          [
                            trUnit(context, 'حسب الاسم', 'By name'),
                            trUnit(context, 'الأقل سعراً', 'Lowest price'),
                            trUnit(context, 'الأقل كمية', 'Lowest quantity'),
                            trUnit(context, 'الأحدث', 'Newest'),
                          ],
                          sort,
                          (v) => changeFilter(filter.copyWith(sort: v)),
                        ),
                        FilterChip(
                          label: Text(trUnit(context, 'بلا صور', 'No images')),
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
                          tooltip: grid
                              ? trUnit(context, 'جدول', 'Table')
                              : trUnit(context, 'بطاقات', 'Cards'),
                          onPressed: () =>
                              changeFilter(filter.copyWith(grid: !grid)),
                          icon: Icon(
                            grid ? Icons.table_rows_outlined : Icons.grid_view,
                          ),
                        ),
                      ],
                    ),
                    ],
                  ],
                ),
              ),
            ),
            if (all.isEmpty && !widget.pos)
              SliverFillRemaining(hasScrollBody:false,child:Center(
                child:Padding(padding:const EdgeInsets.all(24),child:Column(
                  mainAxisSize:MainAxisSize.min,children:[
                    Icon(Icons.inventory_2_outlined,size:52,color:Theme.of(context).colorScheme.primary),
                    const SizedBox(height:14),
                    Text(trUnit(context,'أضف أول منتج لمتجرك','Add your first product'),
                      style:Theme.of(context).textTheme.titleLarge),
                    const SizedBox(height:8),
                    Text(trUnit(context,'أدخل سعر العبوة وسعر بيع الحبة وسنحسب التكلفة والكميات.',
                      'Enter the package cost and piece price to calculate costs and stock.'),textAlign:TextAlign.center),
                    const SizedBox(height:16),
                    FilledButton.icon(onPressed:()=>productEditor(context),
                      icon:const Icon(Icons.add),label:Text(trUnit(context,'إضافة أول منتج','Add first product'))),
                  ]))))
            else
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
