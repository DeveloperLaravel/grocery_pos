import 'dart:io';
import 'package:flutter/material.dart';
import '../../../domain/entities/checkout.dart';
import '../../../domain/entities/counter_visual.dart';

class ProductPhoto extends StatelessWidget {
  final String? path;
  const ProductPhoto(this.path, {super.key});

  @override
  Widget build(BuildContext context) {
    final image = path ?? '';
    final fallback = Center(
      child: Icon(
        Icons.inventory_2_outlined,
        color: Theme.of(context).colorScheme.primary,
      ),
    );
    if (image.isEmpty) return fallback;
    final uri = Uri.tryParse(image);
    Widget error(BuildContext ctx, Object e, StackTrace? s) => fallback;
    if (uri?.scheme == 'http' || uri?.scheme == 'https') {
      return Image.network(
        image,
        fit: BoxFit.contain,
        cacheWidth: 320,
        errorBuilder: error,
      );
    }
    if (image.startsWith('assets/')) {
      return Image.asset(
        image,
        fit: BoxFit.contain,
        cacheWidth: 320,
        errorBuilder: error,
      );
    }
    return Image.file(
      File(image),
      fit: BoxFit.contain,
      cacheWidth: 320,
      errorBuilder: error,
    );
  }
}

class CounterGrid extends StatefulWidget {
  final Checkout draft;
  final CounterVisuals visuals;
  final bool showPhotos, compact;
  final void Function(int id, BuildContext? origin) add;
  const CounterGrid({
    super.key,
    required this.draft,
    required this.visuals,
    required this.add,
    this.showPhotos = true,
    this.compact = false,
  });

  @override
  State<CounterGrid> createState() => _CounterGridState();
}

class _CounterGridState extends State<CounterGrid> {
  final chosen = <int, int>{};
  final search = TextEditingController();
  final focus = FocusNode();
  final scroll = ScrollController();
  String? category;

  @override
  void dispose() {
    search.dispose();
    focus.dispose();
    scroll.dispose();
    super.dispose();
  }

  void filter(String? next) {
    setState(() => category = next);
    if (scroll.hasClients) scroll.jumpTo(0);
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.draft;
    final c = Theme.of(context).colorScheme;
    final q = search.text.trim().toLowerCase();
    final code = d.codes[search.text.trim()];
    final groups =
        widget.visuals.values
            .map((m) => m.category)
            .whereType<String>()
            .toSet()
            .toList()
          ..sort();
    final choices = <int, List<int>>{};
    for (final id in d.products.keys) {
      (choices[d.productOf(id)] ??= []).add(id);
    }
    final items = d.products.values.where((p) {
      if (code != null) return p.id == code;
      final product = d.productOf(p.id);
      final selection = chosen[product];
      if (p.id !=
          (selection != null && d.products.containsKey(selection)
              ? selection
              : product)) {
        return false;
      }
      return (category == null ||
              widget.visuals[product]?.category == category) &&
          p.name.toLowerCase().contains(q);
    }).toList();
    final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
    return CustomScrollView(
      controller: scroll,
      slivers: [
        SliverToBoxAdapter(
          child: TextField(
            controller: search,
            focusNode: focus,
            textInputAction: TextInputAction.search,
            decoration: InputDecoration(
              hintText: 'اسم المنتج أو الباركود',
              prefixIcon: const Icon(Icons.search_rounded),
              suffixIcon: IconButton(
                tooltip: q.isEmpty
                    ? 'إدخال باركود الوحدة الأساسية'
                    : 'مسح البحث',
                onPressed: () {
                  search.clear();
                  focus.requestFocus();
                  filter(category);
                },
                icon: Icon(
                  q.isEmpty ? Icons.qr_code_scanner_rounded : Icons.close,
                ),
              ),
            ),
            onChanged: (_) => filter(category),
            onSubmitted: (text) {
              final id = d.codes[text.trim()];
              if (id == null || !d.products.containsKey(id)) {
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    const SnackBar(
                      content: Text(
                        'اختر منتجًا أو راجع باركود الوحدة الأساسية',
                      ),
                    ),
                  );
              } else if (!d.autoSearchBarcode) {
                filter(null);
              } else {
                widget.add(id, null);
                search.clear();
                filter(null);
              }
              focus.requestFocus();
            },
          ),
        ),
        if (groups.isNotEmpty)
          SliverToBoxAdapter(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Row(
                children: [
                  for (final name in <String?>[null, ...groups])
                    Padding(
                      padding: const EdgeInsetsDirectional.only(end: 8),
                      child: ChoiceChip(
                        label: Text(name ?? 'الكل'),
                        selected: category == name,
                        onSelected: (_) => filter(name),
                      ),
                    ),
                ],
              ),
            ),
          )
        else
          const SliverToBoxAdapter(child: SizedBox(height: 12)),
        if (items.isEmpty)
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(24),
              child: Center(child: Text('لا توجد منتجات متاحة مطابقة')),
            ),
          )
        else
          SliverGrid(
            gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent:
                  (widget.compact ? 172.0 : 215.0) *
                  scale.clamp(1.0, 1.8).toDouble(),
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              mainAxisExtent:
                  (widget.showPhotos ? (widget.compact ? 84.0 : 116.0) : 52.0) +
                  88 * scale +
                  (choices.values.any((e) => e.length > 1) ? 36 : 0),
            ),
            delegate: SliverChildBuilderDelegate((ctx, index) {
              final p = items[index];
              final qty = d.basket[p.id] ?? 0;
              final left = d.available(p.id);
              final available = d.canAdd(p.id);
              final quantity = left == left.truncateToDouble()
                  ? left.toInt().toString()
                  : left.toStringAsFixed(3);
              return Material(
                key: ValueKey(p.id),
                color: c.surface,
                clipBehavior: Clip.antiAlias,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                  side: BorderSide(
                    color: qty > 0 ? c.primary : c.outlineVariant,
                    width: qty > 0 ? 2 : 1,
                  ),
                ),
                child: Builder(
                  builder: (origin) => InkWell(
                    onTap: available ? () => widget.add(p.id, origin) : null,
                    child: Padding(
                      padding: const EdgeInsets.all(10),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Expanded(
                            child: Stack(
                              fit: StackFit.expand,
                              children: [
                                DecoratedBox(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    color: c.primaryContainer.withAlpha(70),
                                  ),
                                  child: widget.showPhotos
                                      ? ProductPhoto(
                                          widget
                                              .visuals[d.productOf(p.id)]
                                              ?.image,
                                        )
                                      : Center(
                                          child: Text(
                                            p.baseUnit,
                                            maxLines: 1,
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                ),
                                if (qty > 0)
                                  Align(
                                    alignment: Alignment.topLeft,
                                    child: Badge(
                                      label: Text(qty.toString()),
                                      backgroundColor: c.primary,
                                      textColor: c.onPrimary,
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 6),
                          Tooltip(
                            message: p.name,
                            child: Text(
                              p.name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          if (choices[d.productOf(p.id)]!.length > 1 &&
                              code == null)
                            SizedBox(
                              height: 32,
                              child: DropdownButtonHideUnderline(
                                child: DropdownButton<int>(
                                  isExpanded: true,
                                  isDense: true,
                                  value: p.id,
                                  items: [
                                    for (final id
                                        in choices[d.productOf(p.id)]!)
                                      DropdownMenuItem(
                                        value: id,
                                        child: Text(
                                          d.products[id]!.baseUnit,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                  ],
                                  onChanged: (id) {
                                    if (id != null) {
                                      setState(
                                        () => chosen[d.productOf(id)] = id,
                                      );
                                    }
                                  },
                                ),
                              ),
                            ),
                          Text(
                            'متاح $quantity ${p.baseUnit}',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12,
                              color: c.onSurfaceVariant,
                            ),
                          ),
                          Row(
                            children: [
                              Expanded(
                                child: FittedBox(
                                  fit: BoxFit.scaleDown,
                                  alignment: Alignment.centerRight,
                                  child: Text(
                                    '${p.salePrice.toStringAsFixed(3)} د.ل',
                                    style: TextStyle(
                                      color: c.primary,
                                      fontSize: 17,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                ),
                              ),
                              Icon(
                                available ? Icons.add_circle : Icons.block,
                                color: available ? c.primary : c.outline,
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }, childCount: items.length),
          ),
      ],
    );
  }
}
