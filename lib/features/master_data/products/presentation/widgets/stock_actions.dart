import 'package:flutter/material.dart';
import 'unit_text.dart';
import '../../domain/entities/catalog.dart';
import '../../domain/entities/product/product.dart';
import '../bloc/products_bloc.dart';
import 'stock_entry.dart';

const stockActions = [
  (label: 'إضافة كمية', action: StockAction.add),
  (label: 'تسوية الكمية', action: StockAction.count),
  (label: 'تحويل مخزني', action: StockAction.transfer),
  (label: 'سجل الحركات', action: null),
];

Future<void> stockDialog(
  BuildContext context,
  ProductsBloc bloc,
  int id,
  String name,
  StockAction? action,
) => showDialog<void>(
  context: context,
  builder: (_) => _StockDialog(bloc, action, [(id, name)]),
);

Future<void> selectStock(
  BuildContext context,
  ProductsBloc bloc,
  List<Product> products,
  StockAction action,
) async {
  if (!products.any((p) => p.isActive)) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(
      trUnit(context,'أضف أو فعّل منتجًا أولًا.','Add or activate a product first.'))));
    return;
  }
  final ids = <int>{};
  final bulk = action == StockAction.opening;
  final chosen = await showDialog<bool>(
    context: context,
    builder: (dialog) => StatefulBuilder(
      builder: (context, refresh) => AlertDialog(
        title: Text(bulk ? 'اختر منتجات بلا نشاط سابق' : 'اختر المنتج'),
        content: SizedBox(
          width: 480,
          height: 390,
          child: ListView.builder(
            itemCount: products.length,
            itemBuilder: (_, i) {
              final p = products[i];
              return CheckboxListTile(
                title: Text(p.name),
                value: ids.contains(p.id),
                onChanged: p.isActive
                    ? (on) {
                        if (!bulk) {
                          ids.add(p.id);
                          Navigator.pop(dialog, true);
                          return;
                        }
                        refresh(() {
                          if (on == true) {
                            ids.add(p.id);
                          } else {
                            ids.remove(p.id);
                          }
                        });
                      }
                    : null,
              );
            },
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialog),
            child: const Text('إلغاء'),
          ),
          if (bulk)
            FilledButton(
              onPressed: ids.isEmpty ? null : () => Navigator.pop(dialog, true),
              child: const Text('متابعة'),
            ),
        ],
      ),
    ),
  );
  if (chosen == true && context.mounted) {
    await showDialog<void>(
      context: context,
      builder: (_) => _StockDialog(bloc, action, [
        for (final p in products)
          if (ids.contains(p.id)) (p.id, p.name),
      ]),
    );
  }
}

class _StockDialog extends StatefulWidget {
  final ProductsBloc bloc;
  final StockAction? action;
  final List<(int, String)> items;
  const _StockDialog(this.bloc, this.action, this.items);
  @override
  State<_StockDialog> createState() => _StockDialogState();
}

class _StockDialogState extends State<_StockDialog> {
  final key = GlobalKey<FormState>();
  late final fields = [
    for (final _ in widget.items) GlobalKey<StockFieldsState>(),
  ];
  late final data = Future.wait([
    for (final p in widget.items) widget.bloc.optionsFor(p.$1),
  ]);
  String? error;
  bool busy = false;
  Future<void> save() async {
    if (busy || !key.currentState!.validate()) return;
    setState(() => busy = true);
    try {
      final edits = <CatalogEdit>[];
      for (final (i, p) in widget.items.indexed) {
        final entry = fields[i].currentState?.entry;
        if (entry == null) throw StateError('راجع بيانات ${p.$2}');
        edits.add((product: p.$1, stock: entry, units: null, active: null));
      }
      await widget.bloc.applyEdits(edits);
      if (mounted) {
        Navigator.pop(context);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('تم تسجيل الحركة')));
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          error = e.toString();
          busy = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    insetPadding: const EdgeInsets.all(10),
    title: Text(
      widget.action == StockAction.opening
          ? 'رصيد افتتاحي جماعي'
          : stockActions.firstWhere((v) => v.action == widget.action).label,
    ),
    content: SizedBox(
      width: 540,
      child: Form(
        key: key,
        child: FutureBuilder<List<ProductOptions>>(
          future: data,
          builder: (context, s) {
            if (s.hasError) return Text('تعذر التحميل • ${s.error}');
            if (!s.hasData) {
              return const Center(child: CircularProgressIndicator());
            }
            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (final (i, p) in widget.items.indexed) ...[
                    Text(p.$2, style: Theme.of(context).textTheme.titleMedium),
                    if (widget.action == null) ...[
                      const Text('آخر 50 حركة'),
                      if (s.requireData[i].history.isEmpty)
                        const Text('لا توجد حركات'),
                      for (final line in s.requireData[i].history)
                        ListTile(title: Text(line)),
                    ] else
                      StockFields(
                        key: fields[i],
                        options: s.requireData[i],
                        packs: s.requireData[i].units,
                        decimal: s.requireData[i].decimal,
                        action: widget.action!,
                      ),
                    const Divider(),
                  ],
                ],
              ),
            );
          },
        ),
      ),
    ),
    actions: [
      if (error != null)
        Text(
          error!,
          style: TextStyle(color: Theme.of(context).colorScheme.error),
        ),
      TextButton(
        onPressed: busy ? null : () => Navigator.pop(context),
        child: Text(widget.action == null ? 'إغلاق' : 'إلغاء'),
      ),
      if (widget.action != null)
        FilledButton(
          onPressed: busy ? null : save,
          child: const Text('اعتماد'),
        ),
    ],
  );
}
