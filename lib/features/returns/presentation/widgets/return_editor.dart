import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/return_plan.dart';
import '../bloc/return_editor_bloc.dart';
import 'return_style.dart';

class ReturnEditor extends StatefulWidget {
  const ReturnEditor({super.key});
  @override
  State<ReturnEditor> createState() => _EditorState();
}

class _EditorState extends State<ReturnEditor> {
  final invoice = TextEditingController();
  final reason = TextEditingController();
  @override
  void dispose() {
    invoice.dispose();
    reason.dispose();
    super.dispose();
  }

  void send(ReturnEditorEvent e) => context.read<ReturnEditorBloc>().add(e);
  @override
  Widget build(BuildContext context) {
    final small = MediaQuery.sizeOf(context).width < 650;
    return BlocConsumer<ReturnEditorBloc, ReturnEditorState>(
      listenWhen: (a, b) => a.saved != b.saved,
      listener: (ctx, s) {
        if (s.saved != null) Navigator.pop(ctx, s.saved);
      },
      builder: (ctx, s) {
        final plan = s.plan;
        final totals = plan?.summary(s.choices);
        final compact =
            MediaQuery.sizeOf(ctx).height -
                    MediaQuery.viewInsetsOf(ctx).bottom <
                510 ||
            MediaQuery.textScalerOf(ctx).scale(16) > 21;
        final footer = <Widget>[
          if (totals != null) ...[
            const Divider(),
            AmountRow('قيمة المرتجع', totals.total / 1000, strong: true),
            if (totals.offset > 0)
              AmountRow('تخفيض دين الفاتورة', totals.offset / 1000),
            AmountRow('المستحق للزبون عند التأكيد', totals.refund / 1000),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                style: totals.total > 0 ? primaryAction : null,
                onPressed: s.busy || totals.total <= 0
                    ? null
                    : () => send(ReturnEditorEvent.save(reason.text)),
                icon: const Icon(Icons.save_outlined),
                label: Text('حفظ المسودة (${s.choices.length})'),
              ),
            ),
          ],
        ];
        final body = SafeArea(
          child: Padding(
            padding: EdgeInsets.all(small ? 12 : 22),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        plan == null ? 'مرتجع جديد' : 'فاتورة ${plan.invoice}',
                        style: Theme.of(ctx).textTheme.titleLarge,
                      ),
                    ),
                    IconButton(
                      tooltip: 'إغلاق',
                      onPressed: s.saving ? null : () => Navigator.pop(ctx),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
                if (s.busy) const LinearProgressIndicator(),
                if (s.error != null)
                  Text(
                    s.error!,
                    style: TextStyle(color: Theme.of(ctx).colorScheme.error),
                  ),
                Expanded(
                  child: IgnorePointer(
                    ignoring: s.busy,
                    child: ListView(
                      key: ValueKey(plan?.invoice),
                      children: [
                        if (plan == null) ...[
                          const SizedBox(height: 14),
                          TextField(
                            controller: invoice,
                            autofocus: !small,
                            textInputAction: TextInputAction.search,
                            onSubmitted: (v) =>
                                send(ReturnEditorEvent.lookup(v)),
                            decoration: InputDecoration(
                              labelText: 'رقم فاتورة البيع',
                              hintText: 'اكتب الرقم أو امسحه بالقارئ',
                              prefixIcon: const Icon(Icons.qr_code_scanner),
                              suffixIcon: IconButton(
                                tooltip: 'بحث',
                                onPressed: () => send(
                                  ReturnEditorEvent.lookup(invoice.text),
                                ),
                                icon: const Icon(Icons.search),
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          FilledButton.icon(
                            style: primaryAction,
                            onPressed: () =>
                                send(ReturnEditorEvent.lookup(invoice.text)),
                            icon: const Icon(Icons.receipt_long),
                            label: const Text('عرض المنتجات'),
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'أحدث الفواتير',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          if (!s.busy && s.invoices.isEmpty)
                            const Text('لا توجد فواتير متاحة حالياً'),
                          for (final row in s.invoices)
                            ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: Icon(
                                Icons.receipt_outlined,
                                color: brand(ctx),
                              ),
                              title: Text(row.number),
                              subtitle: Text(money(row.total / 1000)),
                              trailing: const Icon(Icons.chevron_left),
                              onTap: () =>
                                  send(ReturnEditorEvent.lookup(row.number)),
                            ),
                        ] else ...[
                          Wrap(
                            spacing: 8,
                            children: [
                              TextButton(
                                onPressed: () {
                                  reason.clear();
                                  send(const ReturnEditorEvent.recent());
                                },
                                child: const Text('تغيير الفاتورة'),
                              ),
                              TextButton(
                                onPressed: () =>
                                    send(const ReturnEditorEvent.all(true)),
                                child: const Text('تحديد كل المتاح'),
                              ),
                              TextButton(
                                onPressed: () =>
                                    send(const ReturnEditorEvent.all(false)),
                                child: const Text('مسح الاختيار'),
                              ),
                            ],
                          ),
                          const Text(
                            'اختر المنتجات والكميات. الصالح للبيع فقط يعود للمخزون المتاح عند التأكيد.',
                          ),
                          for (final l in plan.lines)
                            Padding(
                              padding: const EdgeInsets.only(top: 10),
                              child: _Line(line: l, choice: s.choices[l.id]),
                            ),
                          const SizedBox(height: 14),
                          TextField(
                            controller: reason,
                            maxLength: 250,
                            decoration: const InputDecoration(
                              labelText: 'سبب الإرجاع (اختياري)',
                            ),
                          ),
                          const Text(
                            'رقم المرتجع يُنشأ تلقائياً. حفظ المسودة لا يغيّر المخزون أو الحسابات.',
                          ),
                        ],
                        if (compact) ...footer,
                      ],
                    ),
                  ),
                ),
                if (!compact) ...footer,
              ],
            ),
          ),
        );
        return PopScope(
          canPop: !s.saving,
          child: small
              ? Dialog.fullscreen(child: body)
              : Dialog(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(
                      maxWidth: 720,
                      maxHeight: 800,
                    ),
                    child: body,
                  ),
                ),
        );
      },
    );
  }
}

class _Line extends StatelessWidget {
  const _Line({required this.line, required this.choice});
  final ReturnLinePlan line;
  final ReturnChoice? choice;
  @override
  Widget build(BuildContext context) {
    final pick = choice;
    void change(ReturnChoice? value) => context.read<ReturnEditorBloc>().add(
      ReturnEditorEvent.change(line.id, value),
    );
    void update(double qty) =>
        change((quantity: qty, disposition: pick?.disposition ?? 'inspection'));
    Future<void> edit() async {
      var value = countText(pick?.quantity ?? line.available);
      final form = GlobalKey<FormState>();
      final result = await showDialog<double>(
        context: context,
        builder: (ctx) => AlertDialog(
          scrollable: true,
          title: Text(line.name),
          content: Form(
            key: form,
            child: TextFormField(
              initialValue: value,
              autofocus: true,
              keyboardType: TextInputType.numberWithOptions(
                decimal: !line.pieces,
              ),
              decoration: InputDecoration(
                labelText:
                    'الكمية حتى ${countText(line.available)} ${line.unit}',
              ),
              onChanged: (v) =>
                  value = v.trim().replaceAll('٫', '.').replaceAll(',', '.'),
              validator: (_) {
                final q = double.tryParse(value);
                if (q == null) return 'أدخل رقماً';
                try {
                  line.quote(q);
                } on StateError catch (e) {
                  return e.message;
                } on ArgumentError {
                  return 'راجع دقة الكمية';
                }
                return null;
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('إلغاء'),
            ),
            FilledButton(
              onPressed: () {
                if (form.currentState!.validate()) {
                  Navigator.pop(ctx, double.parse(value));
                }
              },
              child: const Text('تطبيق'),
            ),
          ],
        ),
      );
      if (context.mounted && result != null) update(result);
    }

    return ReturnPanel(
      selected: pick != null,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            activeColor: brand(context),
            value: pick != null,
            title: Text(line.name),
            subtitle: Text(
              'المباع ${countText(line.sold)} • المتاح للإرجاع ${countText(line.available)} ${line.unit}',
            ),
            onChanged: (v) {
              if (v == true) {
                update(line.available);
              } else {
                change(null);
              }
            },
          ),
          if (pick != null) ...[
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      tooltip: 'إنقاص',
                      onPressed: pick.quantity > 1
                          ? () => update(pick.quantity - 1)
                          : null,
                      icon: const Icon(Icons.remove_circle_outline),
                    ),
                    TextButton(
                      onPressed: edit,
                      child: Text(countText(pick.quantity)),
                    ),
                    IconButton(
                      tooltip: 'زيادة',
                      onPressed: pick.quantity + 1 <= line.available
                          ? () => update(pick.quantity + 1)
                          : null,
                      icon: const Icon(Icons.add_circle_outline),
                    ),
                  ],
                ),
                Text(
                  money(line.quote(pick.quantity).total / 1000),
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
            Wrap(
              spacing: 6,
              children: [
                for (final d in dispositions.entries)
                  ChoiceChip(
                    label: Text(d.value),
                    selected: pick.disposition == d.key,
                    onSelected: (_) =>
                        change((quantity: pick.quantity, disposition: d.key)),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
