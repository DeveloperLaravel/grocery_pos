part of 'product_units_pages.dart';

class _Convert extends StatefulWidget {
  final ProductUnitsBloc bloc;
  final int id;
  final ProductOptions options;
  final String product;
  const _Convert(this.bloc, this.id, this.options, this.product);
  @override
  State<_Convert> createState() => _ConvertState();
}

class _ConvertState extends State<_Convert> {
  String name = '', factor = '', price = '';
  bool confirm = false;
  @override
  Widget build(BuildContext context) {
    String t(String ar, String en) => trUnit(context, ar, en);
    final o = widget.options;
    final base = o.units.singleWhere((u) => u.base);
    final n = int.tryParse(factor.trim()) ?? 0;
    final proposed = n > 1 ? amountText(base.sale / n) : '';
    Repack? preview;
    try {
      preview = widget.bloc.preview(
        widget.id,
        o,
        name,
        n,
        double.tryParse(price.trim().isEmpty ? proposed : price.trim()) ?? 0,
      );
    } on FormatException {
      preview = null;
    } on StateError {
      preview = null;
    }
    final plan = preview;
    Widget input(String label, ValueChanged<String> update, {String? hint}) =>
        Padding(
          padding: const EdgeInsets.only(top: 12),
          child: TextField(
            decoration: InputDecoration(
              labelText: label,
              hintText: hint,
              border: const OutlineInputBorder(),
            ),
            onChanged: (v) => setState(() {
              confirm = false;
              update(v);
            }),
          ),
        );
    return AlertDialog(
      title: Text(t('تحويل الوحدة الأساسية', 'Convert base unit')),
      content: SizedBox(
        width: 560,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text('${widget.product}  •  #${widget.id}'),
              Text(
                t(
                  'سيُنشأ منتج جديد بنفس الاسم، وتُعطّل البطاقة القديمة. تبقى الفواتير والحركات السابقة مرتبطة بالبطاقة القديمة.',
                  'A new product with the same name will replace the old one. The old product will be disabled and keep its invoices and movements.',
                ),
              ),
              input(
                t('اسم الوحدة الأصغر الجديدة', 'New smaller unit name'),
                (v) => name = v,
              ),
              input(
                t(
                  'كم وحدة جديدة في 1 ${base.name}؟',
                  'New units per 1 ${base.name}',
                ),
                (v) => factor = v,
              ),
              input(
                t('سعر البيع الجديد • اختياري', 'New selling price • optional'),
                (v) => price = v,
                hint: proposed,
              ),
              const SizedBox(height: 12),
              if (plan == null)
                Text(
                  t(
                    'اكتب اسمًا جديدًا وعددًا صحيحًا أكبر من 1 وسعرًا موجبًا حتى 3 منازل عشرية.',
                    'Enter a unique name, a whole number above 1 and a positive price with up to 3 decimal places.',
                  ),
                )
              else ...[
                LiveSummary(
                  '1 ${base.name} = ${plan.ratio} ${plan.name}\n${t("التكلفة التقريبية", "Rounded cost")} ${amountText(plan.cost)} • ${t("البيع", "Sale")} ${amountText(plan.sale)}',
                ),
                Text(
                  t('معاينة الرصيد قبل وبعد', 'Stock before and after'),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                if (o.balances.isEmpty) Text('0 → 0'),
                for (final row in o.balances.entries)
                  Text(
                    '${o.stores[row.key] ?? row.key} • ${quantityText(row.value)} ${base.name} ${t("إلى", "to")} ${quantityText(plan.after[row.key]!)} ${plan.name}',
                  ),
                Text(
                  t(
                    'تنتقل الباركودات النشطة لوحداتها السابقة. أضف باركودًا جديدًا للوحدة الصغيرة. راجع قوائم الأسعار والموردين والصور بعد التحويل.',
                    'Active barcodes move with their original units. Add a new barcode for the smaller unit. Review price lists, suppliers and images after conversion.',
                  ),
                ),
                CheckboxListTile(
                  contentPadding: EdgeInsets.zero,
                  value: confirm,
                  onChanged: (v) => setState(() => confirm = v ?? false),
                  title: Text(
                    t(
                      'راجعت الأرصدة وأغلقت المستندات المفتوحة وأوافق على النقل',
                      'I checked stock, closed open documents and approve this transfer',
                    ),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(t('إلغاء', 'Cancel')),
        ),
        FilledButton(
          onPressed: confirm && plan != null
              ? () => Navigator.pop(context, plan)
              : null,
          child: Text(t('تأكيد التحويل', 'Confirm conversion')),
        ),
      ],
    );
  }
}
