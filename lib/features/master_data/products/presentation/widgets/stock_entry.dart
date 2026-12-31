import 'package:grocery_pos/features/master_data/products/presentation/widgets/unit_text.dart';
import 'package:flutter/material.dart';
import '../../domain/entities/catalog.dart';
import 'pack_editor.dart';

class StockFields extends StatefulWidget {
  final ProductOptions options;
  final List<PackDraft> packs;
  final StockAction action;
  final bool optional, decimal;
  final ValueChanged<int>? onStore;
  const StockFields({
    super.key,
    required this.options,
    required this.packs,
    required this.decimal,
    this.action = StockAction.opening,
    this.optional = false,
    this.onStore,
  });
  @override
  State<StockFields> createState() => StockFieldsState();
}

class StockFieldsState extends State<StockFields> {
  final quantity = TextEditingController(),
      actor = TextEditingController(),
      note = TextEditingController(),
      cost = TextEditingController();
  final token = DateTime.now().microsecondsSinceEpoch.toString();
  DateTime date = DateTime.now();
  late int? store = widget.options.mainStore;
  int? target;
  String? selected;
  PackDraft get unit =>
      widget.packs.where((u) => u.active && u.name == selected).firstOrNull ??
      widget.packs.firstWhere((u) => u.base);
  bool get empty => quantity.text.trim().isEmpty;

  void suggestUnit(String name) {
    if (!mounted || !empty || cost.text.trim().isNotEmpty) return;
    setState(() => selected = name);
  }
  @override
  void dispose() {
    for (final c in [quantity, actor, note, cost]) {
      c.dispose();
    }
    super.dispose();
  }

  StockEntry? get entry => empty || store == null
      ? null
      : StockEntry(
          store: store!,
          actor: int.tryParse(actor.text) ?? 0,
          unit: unit.name,
          quantity: double.tryParse(quantity.text) ?? 0,
          cost: double.tryParse(cost.text) ?? unit.cost,
          factor: unit.factor,
          date: date,
          token: token,
          action: widget.action,
          target: target,
          note: note.text.trim(),
        );
  @override
  Widget build(BuildContext context) {
    final o = widget.options;
    final opening = widget.action == StockAction.opening;
    final transfer = widget.action == StockAction.transfer;
    final count = widget.action == StockAction.count;
    final base = widget.packs.where((u) => u.base).firstOrNull;
    final e = base == null ? null : entry;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final b in o.balances.entries)
          Text(
            trUnit(
              context,
              '${o.stores[b.key] ?? b.key} • المتاح ${quantityText(b.value)} ${base?.name ?? ''}',
              '${o.stores[b.key] ?? b.key} • Available ${quantityText(b.value)} ${base?.name ?? ''}',
            ),
          ),
        if (store == null)
          Text(
            trUnit(
              context,
              'أضف مخزنًا نشطًا لتسجيل الكمية',
              'Add an active warehouse to record stock',
            ),
          )
        else ...[
          DropdownButtonFormField<int>(
            initialValue: store,
            isExpanded: true,
            decoration: InputDecoration(
              labelText: trUnit(context, 'المخزن', 'Warehouse'),
            ),
            items: [
              for (final s in o.stores.entries)
                DropdownMenuItem(value: s.key, child: Text(s.value)),
            ],
            onChanged: (v) {
              if (v != null) {
                setState(() => store = v);
                widget.onStore?.call(v);
              }
            },
          ),
          if (transfer)
            DropdownButtonFormField<int>(
              isExpanded: true,
              decoration: InputDecoration(
                labelText: trUnit(
                  context,
                  'المخزن المستلم',
                  'Destination warehouse',
                ),
              ),
              items: [
                for (final s in o.stores.entries)
                  DropdownMenuItem(value: s.key, child: Text(s.value)),
              ],
              validator: (v) => v == null || v == store
                  ? trUnit(
                      context,
                      'اختر مخزنًا مختلفًا',
                      'Choose a different warehouse',
                    )
                  : null,
              onChanged: (v) => target = v,
            ),
          if (opening && !o.untouched)
            Padding(
              padding: EdgeInsets.all(12),
              child: Text(
                trUnit(
                  context,
                  'الرصيد للقراءة فقط بعد بدء النشاط',
                  'Opening stock is locked after the first movement',
                ),
              ),
            )
          else if (base != null) ...[
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              key: ValueKey(unit.name),
              initialValue: unit.name,
              decoration: InputDecoration(
                labelText: trUnit(
                  context,
                  'وحدة إدخال الكمية',
                  'Quantity unit',
                ),
              ),
              isExpanded: true,
              items: [
                for (final label
                    in widget.packs
                        .where((u) => u.active)
                        .map((u) => u.name)
                        .toSet())
                  DropdownMenuItem(value: label, child: Text(label)),
              ],
              onChanged: (v) => setState(() {
                selected = v;
                cost.clear();
              }),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: quantity,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              decoration: InputDecoration(
                labelText: opening
                    ? trUnit(context, 'الكمية الافتتاحية', 'Opening quantity')
                    : count
                    ? trUnit(
                        context,
                        'الكمية الفعلية بعد الجرد',
                        'Counted quantity',
                      )
                    : trUnit(context, 'الكمية', 'Quantity'),
                hintText: widget.optional
                    ? trUnit(
                        context,
                        'اتركها فارغة للحفظ دون رصيد',
                        'Leave blank to save without stock',
                      )
                    : null,
              ),
              validator: (v) {
                if (widget.optional && empty) return null;
                final n = double.tryParse(v ?? '');
                if (n == null || !n.isFinite || n < 0 || !count && n == 0) {
                  return trUnit(context, 'راجع الكمية', 'Check quantity');
                }
                if (!widget.decimal && n != n.truncate()) {
                  return trUnit(
                    context,
                    'المنتج لا يقبل الكسور',
                    'Whole units only',
                  );
                }
                return null;
              },
              onChanged: (_) => setState(() {}),
            ),
            if (!transfer) ...[
              const SizedBox(height: 12),
              TextFormField(
                controller: cost,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: trUnit(
                    context,
                    'تكلفة الوحدة • ${amountText(unit.cost)} د.ل',
                    'Unit cost • ${amountText(unit.cost)} LYD',
                  ),
                  hintText: amountText(unit.cost),
                ),
                onChanged: (_) => setState(() {}),
                validator: (s) =>
                    s!.isNotEmpty &&
                        (double.tryParse(s)?.isFinite != true ||
                            double.parse(s) < 0)
                    ? trUnit(context, 'راجع التكلفة', 'Check cost')
                    : null,
              ),
            ],
            const SizedBox(height: 12),
            LiveSummary(
              trUnit(
                context,
                'معامل التحويل ${quantityText(unit.factor)}  •  ${quantityText(e?.baseQuantity ?? 0)} ${base.name}\nتكلفة ${base.name} ${amountText((e?.cost ?? unit.cost) / unit.factor)} د.ل${transfer ? '' : '\nإجمالي القيمة ${amountText(e?.total ?? 0)} د.ل'}',
                'Factor ${quantityText(unit.factor)}  •  ${quantityText(e?.baseQuantity ?? 0)} ${base.name}\nCost ${base.name} ${amountText((e?.cost ?? unit.cost) / unit.factor)} LYD${transfer ? '' : '\nTotal ${amountText(e?.total ?? 0)} LYD'}',
              ),
            ),
            if (!empty || !widget.optional) ...[
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.today),
                title: Text(
                  trUnit(
                    context,
                    'تاريخ الإدخال ${date.toString().substring(0, 10)}',
                    'Date ${date.toString().substring(0, 10)}',
                  ),
                ),
                onTap: () async {
                  final day = await showDatePicker(
                    context: context,
                    initialDate: date,
                    firstDate: DateTime(2000),
                    lastDate: DateTime.now(),
                  );
                  if (mounted && day != null) setState(() => date = day);
                },
              ),
              TextFormField(
                controller: actor,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: trUnit(
                    context,
                    'رقم المستخدم المنفّذ',
                    'Operator ID',
                  ),
                ),
                validator: (s) => (int.tryParse(s ?? '') ?? 0) <= 0
                    ? trUnit(context, 'أدخل رقم المستخدم', 'Enter user ID')
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: note,
                decoration: InputDecoration(
                  labelText: trUnit(
                    context,
                    'ملاحظات اختيارية',
                    'Optional notes',
                  ),
                ),
              ),
            ],
          ],
        ],
      ],
    );
  }
}
