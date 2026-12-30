import 'package:grocery_pos/features/master_data/products/presentation/widgets/unit_text.dart';
import 'package:flutter/material.dart';
import '../../domain/entities/catalog.dart';

Duration motion(BuildContext context) => MediaQuery.disableAnimationsOf(context)
    ? Duration.zero
    : const Duration(milliseconds: 200);

class LiveSummary extends StatelessWidget {
  final String text;
  final bool warning;
  const LiveSummary(this.text, {super.key, this.warning = false});
  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    return AnimatedContainer(
      duration: motion(context),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: warning ? c.errorContainer : c.secondaryContainer,
        borderRadius: BorderRadius.circular(14),
      ),
      child: AnimatedSize(
        duration: motion(context),
        child: AnimatedSwitcher(
          duration: motion(context),
          transitionBuilder: (child, a) =>
              FadeTransition(opacity: a, child: child),
          child: Text(
            text,
            key: ValueKey(text),
            style: TextStyle(
              color: warning ? c.onErrorContainer : c.onSecondaryContainer,
            ),
          ),
        ),
      ),
    );
  }
}

class PackEditor extends StatelessWidget {
  final List<PackDraft> packs;
  final String type;
  final bool decimal, locked;
  final double balance;
  final ValueChanged<List<PackDraft>> changed;
  const PackEditor({
    super.key,
    required this.packs,
    required this.type,
    required this.decimal,
    required this.changed,
    this.locked = false,
    this.balance = 0,
  });
  Future<void> edit(BuildContext context, [PackDraft? pack]) async {
    final base = packs.where((u) => u.base).firstOrNull;
    if (base == null || base.name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            trUnit(
              context,
              'أدخل اسم الوحدة الأساسية أولًا',
              'Enter the base unit name first',
            ),
          ),
        ),
      );
      return;
    }
    final editor = _PackForm(
      base: base,
      unit: pack,
      type: type,
      decimal: decimal,
      balance: balance,
      locked: locked,
      others: packs.where((u) => u != pack).toList(),
    );
    final result = MediaQuery.sizeOf(context).width < 650
        ? await showModalBottomSheet<PackDraft>(
            context: context,
            isScrollControlled: true,
            useSafeArea: true,
            builder: (c) =>
                Padding(padding: MediaQuery.viewInsetsOf(c), child: editor),
          )
        : await showDialog<PackDraft>(
            context: context,
            builder: (_) => Dialog(child: SizedBox(width: 520, child: editor)),
          );
    if (result == null) return;
    final next = [
      for (final u in packs)
        if (u == pack) result else if (result.preferred) u.select(false) else u,
      if (pack == null) result,
    ];
    changed(List.unmodifiable(next));
  }

  @override
  Widget build(BuildContext context) {
    final base = packs.where((u) => u.base).firstOrNull;
    return AnimatedSize(
      duration: motion(context),
      alignment: Alignment.topCenter,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          for (final u in packs)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      trUnit(
                        context,
                        '${u.name}  ${u.base ? '• أساسية' : ''} ${u.preferred ? '• البيع الافتراضي' : ''} ${u.active ? '' : '• معطلة'}',
                        '${u.name}  ${u.base ? '• Base' : ''} ${u.preferred ? '• Default sale' : ''} ${u.active ? '' : '• Inactive'}',
                      ),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    if (!u.base) Text(u.equivalent(base?.name ?? '')),
                    Text(
                      trUnit(
                        context,
                        'التكلفة ${amountText(u.cost)} • البيع ${amountText(u.sale)} د.ل',
                        'Cost ${amountText(u.cost)} • Sale ${amountText(u.sale)} LYD',
                      ),
                    ),
                    Text(
                      trUnit(
                        context,
                        'المتاح ${quantityText(u.available(balance, decimal))} ${u.name}  ${u.code}',
                        'Available ${quantityText(u.available(balance, decimal))} ${u.name}  ${u.code}',
                      ),
                    ),
                    Wrap(
                      children: [
                        if (!u.base || u.id != 0)
                          TextButton.icon(
                            onPressed: () => edit(context, u),
                            icon: const Icon(Icons.edit_outlined),
                            label: Text(trUnit(context, 'تعديل', 'Edit')),
                          ),
                        if (u.active && !u.preferred)
                          TextButton(
                            onPressed: () => changed([
                              for (final p in packs) p.select(p == u),
                            ]),
                            child: Text(
                              trUnit(
                                context,
                                'افتراضية للبيع',
                                'Default for sales',
                              ),
                            ),
                          ),
                        if (!u.base && u.id == 0)
                          TextButton(
                            onPressed: () => changed([
                              for (final p in packs)
                                if (p != u) u.preferred ? p.select(p.base) : p,
                            ]),
                            child: Text(trUnit(context, 'إزالة', 'Remove')),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          OutlinedButton.icon(
            onPressed: () => edit(context),
            icon: const Icon(Icons.add),
            label: Text(trUnit(context, 'إضافة وحدة مخصصة', 'Add custom unit')),
          ),
        ],
      ),
    );
  }
}

class _PackForm extends StatefulWidget {
  final PackDraft base;
  final PackDraft? unit;
  final List<PackDraft> others;
  final String type;
  final bool decimal, locked;
  final double balance;
  const _PackForm({
    required this.base,
    required this.unit,
    required this.type,
    required this.decimal,
    required this.locked,
    required this.others,
    required this.balance,
  });
  @override
  State<_PackForm> createState() => _PackFormState();
}

class _PackFormState extends State<_PackForm> {
  final key = GlobalKey<FormState>();
  late final old = widget.unit;
  late final name = TextEditingController(text: old?.name);
  late final factor = TextEditingController(
    text: quantityText(old?.factor ?? 1),
  );
  late final cost = TextEditingController(
    text: amountText(old?.cost ?? widget.base.cost),
  );
  late final sale = TextEditingController(
    text: amountText(old?.sale ?? widget.base.sale),
  );
  late final code = TextEditingController(text: old?.code);
  late final order = TextEditingController(
    text: (old?.order ?? widget.others.length).toString(),
  );
  late bool active = old?.active ?? true, preferred = old?.preferred ?? false;
  late bool autoCost = old == null, autoSale = old == null;
  @override
  void dispose() {
    for (final c in [name, factor, cost, sale, code, order]) {
      c.dispose();
    }
    super.dispose();
  }

  double n(TextEditingController c) {
    final v = double.tryParse(c.text);
    return v != null && v.isFinite ? v : 0;
  }

  Widget field(
    String label,
    TextEditingController c, {
    bool locked = false,
    bool text = false,
  }) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 7),
    child: TextFormField(
      controller: c,
      readOnly: locked,
      keyboardType: text
          ? TextInputType.text
          : const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(
        labelText: label,
        suffixIcon: locked ? const Icon(Icons.lock_outline) : null,
        helperMaxLines: 4,
        helperText: !locked
            ? null
            : c == code
            ? trUnit(
                context,
                'الباركود محفوظ. راجع إدارة الباركود.',
                'Saved code. Use barcode management.',
              )
            : c == factor && old?.base == true
            ? trUnit(
                context,
                'معامل الوحدة الأساسية دائمًا 1',
                'The base unit always has a factor of 1',
              )
            : trUnit(
                context,
                'محمي لوجود حركات سابقة',
                'Locked by existing movements',
              ),
        border: const OutlineInputBorder(),
      ),
      validator: (s) {
        if (c == code) {
          return code.text.trim().isNotEmpty &&
                  widget.others.any((u) => u.code == code.text.trim())
              ? trUnit(context, 'الباركود مكرر', 'Duplicate barcode')
              : null;
        }
        if (c == name) {
          return name.text.trim().isEmpty ||
                  widget.others.any(
                    (u) =>
                        u.name.toLowerCase() == name.text.trim().toLowerCase(),
                  )
              ? trUnit(
                  context,
                  'اسم الوحدة فارغ أو مكرر',
                  'Missing or duplicate unit name',
                )
              : null;
        }
        if (c == order) {
          return (int.tryParse(c.text) ?? -1) < 0
              ? trUnit(
                  context,
                  'أدخل ترتيبًا صحيحًا',
                  'Enter a valid sort order',
                )
              : null;
        }
        if (double.tryParse(c.text)?.isFinite != true || n(c) < 0) {
          return trUnit(context, 'أدخل رقمًا صحيحًا', 'Enter a valid number');
        }
        if (c == factor &&
            (n(c) <= 0 || !widget.decimal && n(c) != n(c).truncate())) {
          return trUnit(
            context,
            'معامل التحويل غير صالح',
            'Invalid conversion factor',
          );
        }
        if (c != factor && (n(c) * 1000 - (n(c) * 1000).round()).abs() > 1e-6) {
          return trUnit(
            context,
            'ثلاث خانات عشرية كحد أقصى',
            'Up to three decimal places',
          );
        }
        return null;
      },
      onChanged: (_) {
        if (c == cost) autoCost = false;
        if (c == sale) autoSale = false;
        if (c == factor) {
          if (autoCost) cost.text = amountText(n(factor) * widget.base.cost);
          if (autoSale) sale.text = amountText(n(factor) * widget.base.sale);
        }
        setState(() {});
      },
    ),
  );
  @override
  Widget build(BuildContext context) {
    final base = old?.base ?? false;
    final f = n(factor);
    final pack = PackDraft(
      name: name.text.trim(),
      id: old?.id ?? 0,
      code: code.text.trim(),
      factor: f,
      cost: n(cost),
      sale: n(sale),
      base: base,
      active: active,
      preferred: preferred,
      order: int.tryParse(order.text) ?? 0,
    );
    return Form(
      key: key,
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                old == null
                    ? trUnit(context, 'إضافة وحدة', 'Add unit')
                    : trUnit(context, 'تعديل الوحدة', 'Edit unit'),
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Flexible(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      field(
                        trUnit(context, 'اسم الوحدة', 'Unit name'),
                        name,
                        text: true,
                        locked: widget.locked && base,
                      ),
                      if (!base)
                        Wrap(
                          spacing: 6,
                          children: [
                            for (final label in unitNames(context, widget.type))
                              ActionChip(
                                label: Text(label),
                                onPressed: () =>
                                    setState(() => name.text = label),
                              ),
                          ],
                        ),
                      field(
                        trUnit(
                          context,
                          'معامل التحويل • عدد الوحدات الأساسية',
                          'Conversion factor • Base units per pack',
                        ),
                        factor,
                        locked: base || widget.locked && old != null,
                      ),
                      if (f > 0)
                        LiveSummary(
                          trUnit(
                            context,
                            '${pack.equivalent(widget.base.name)}\nالمقترح • تكلفة ${amountText(f * widget.base.cost)} • بيع ${amountText(f * widget.base.sale)}\nالمتاح ${quantityText(pack.available(widget.balance, widget.decimal))} ${pack.name}',
                            '${pack.equivalent(widget.base.name)}\nSuggested • Cost ${amountText(f * widget.base.cost)} • Sale ${amountText(f * widget.base.sale)}\nAvailable ${quantityText(pack.available(widget.balance, widget.decimal))} ${pack.name}',
                          ),
                        ),
                      if (old == null)
                        TextButton.icon(
                          icon: const Icon(Icons.refresh),
                          label: Text(
                            trUnit(
                              context,
                              'إعادة حساب السعرين المقترحين',
                              'Recalculate suggested prices',
                            ),
                          ),
                          onPressed: f <= 0
                              ? null
                              : () => setState(() {
                                  autoCost = autoSale = true;
                                  cost.text = amountText(f * widget.base.cost);
                                  sale.text = amountText(f * widget.base.sale);
                                }),
                        ),
                      field(trUnit(context, 'سعر التكلفة', 'Cost price'), cost),
                      field(
                        trUnit(context, 'سعر البيع', 'Selling price'),
                        sale,
                      ),
                      LiveSummary(
                        unitProfit(context, n(cost), n(sale)),
                        warning: n(sale) < n(cost),
                      ),
                      field(
                        trUnit(context, 'باركود الوحدة', 'Unit barcode'),
                        code,
                        text: true,
                        locked: old?.code.isNotEmpty == true,
                      ),
                      field(
                        trUnit(context, 'ترتيب العرض', 'Sort order'),
                        order,
                      ),
                      SwitchListTile(
                        title: Text(
                          trUnit(
                            context,
                            'افتراضية للبيع',
                            'Default for sales',
                          ),
                        ),
                        value: preferred,
                        onChanged: !active || old?.preferred == true
                            ? null
                            : (v) => setState(() => preferred = v),
                      ),
                      SwitchListTile(
                        title: Text(trUnit(context, 'نشطة', 'Active')),
                        value: active,
                        onChanged: base || preferred
                            ? null
                            : (v) => setState(() => active = v),
                      ),
                    ],
                  ),
                ),
              ),
              OverflowBar(
                children: [
                  TextButton(
                    onPressed: () => Navigator.pop(context),
                    child: Text(trUnit(context, 'إلغاء', 'Cancel')),
                  ),
                  FilledButton(
                    onPressed: () {
                      if (key.currentState!.validate()) {
                        Navigator.pop(context, pack);
                      }
                    },
                    child: Text(trUnit(context, 'اعتماد الوحدة', 'Apply unit')),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
