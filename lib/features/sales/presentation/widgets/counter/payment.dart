import 'package:flutter/material.dart';
import 'package:grocery_pos/core/utils/checkout_totals.dart';
import '../../../domain/entities/checkout.dart';

class AmountRow extends StatelessWidget {
  final String title, amount;
  final bool emphasis;
  const AmountRow(this.title, this.amount, {super.key, this.emphasis = false});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    if (emphasis) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Wrap(
          alignment: WrapAlignment.spaceBetween,
          crossAxisAlignment: WrapCrossAlignment.center,
          spacing: 12,
          runSpacing: 4,
          children: [
            Text(
              title,
              style: theme.textTheme.titleMedium?.copyWith(
                color: DefaultTextStyle.of(context).style.color,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              '$amount د.ل',
              style: theme.textTheme.headlineMedium?.copyWith(
                color: DefaultTextStyle.of(context).style.color,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        ),
      );
    }
    final style = TextStyle(fontWeight: FontWeight.w500, fontSize: 14);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(child: Text(title, style: style)),
          const SizedBox(width: 8),
          Flexible(
            child: Text('$amount د.ل', textAlign: TextAlign.end, style: style),
          ),
        ],
      ),
    );
  }
}

class PaymentSummary extends StatelessWidget {
  final Checkout draft;
  const PaymentSummary(this.draft, {super.key});

  @override
  Widget build(BuildContext context) {
    final t = draft.calc;
    final c = Theme.of(context).colorScheme;
    final error = draft.issue;
    final valid = draft.showPayment;
    final debt = draft.showsDebt;
    final time = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 260);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (valid)
          AnimatedContainer(
            duration: time,
            decoration: BoxDecoration(
              color: t.due > 0 ? c.tertiaryContainer : c.primaryContainer,
              borderRadius: BorderRadius.circular(16),
            ),
            padding: const EdgeInsets.all(12),
            child: DefaultTextStyle(
              style: TextStyle(
                color: t.due > 0 ? c.onTertiaryContainer : c.onPrimaryContainer,
              ),
              child: AmountRow(
                t.due > 0 ? 'المتبقي على الفاتورة' : 'الباقي للزبون',
                moneyText(t.due > 0 ? t.due : t.change),
                emphasis: true,
              ),
            ),
          ),
        if (valid && t.applied > 0) ...[
          AmountRow('من رصيد العميل', moneyText(t.applied)),
          if (!debt) AmountRow('الحساب بعد البيع', balanceText(t.after)),
        ],
        AnimatedSize(
          duration: time,
          alignment: Alignment.topCenter,
          child: debt
              ? Container(
                  margin: const EdgeInsets.only(top: 12),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    color: t.warning
                        ? c.tertiaryContainer
                        : c.surfaceContainerLow,
                  ),
                  child: DefaultTextStyle(
                    style: TextStyle(
                      color: t.warning ? c.onTertiaryContainer : c.onSurface,
                    ),
                    child: Column(
                      children: [
                        AmountRow('الحساب السابق', balanceText(t.previous)),
                        AmountRow(
                          'الحساب بعد البيع',
                          balanceText(t.after),
                          emphasis: true,
                        ),
                        if (t.allowed) ...[
                          AmountRow('سقف الدين', moneyText(t.limit)),
                          AmountRow('المتاح للدين', moneyText(t.available)),
                          if (t.limit > 0)
                            TweenAnimationBuilder<double>(
                              duration: time,
                              curve: Curves.easeOutCubic,
                              tween: Tween(
                                begin: 0.0,
                                end: (t.after / t.limit).clamp(0, 1).toDouble(),
                              ),
                              builder: (_, value, child) =>
                                  LinearProgressIndicator(
                                    value: value,
                                    minHeight: 8,
                                    borderRadius: BorderRadius.circular(8),
                                    color: t.warning ? c.tertiary : c.primary,
                                  ),
                            ),
                          if (t.warning)
                            const Padding(
                              padding: EdgeInsets.only(top: 8),
                              child: Text('بلغ الدين ٨٠٪ من الحد أو أكثر'),
                            ),
                        ] else
                          const Text('البيع الآجل غير متاح'),
                      ],
                    ),
                  ),
                )
              : const SizedBox.shrink(),
        ),
        if (draft.basket.isNotEmpty && error != null)
          Padding(
            padding: const EdgeInsets.only(top: 10),
            child: Text(
              error,
              style: TextStyle(color: c.error, fontWeight: FontWeight.w600),
            ),
          ),
      ],
    );
  }
}

class CounterPayment extends StatelessWidget {
  final Checkout draft;
  final TextEditingController tender, discount, tax;
  final ValueChanged<String> onTender, onDiscount, onTax, pay;
  final ValueChanged<int?> select;
  final VoidCallback addBuyer;
  const CounterPayment({
    super.key,
    required this.draft,
    required this.tender,
    required this.discount,
    required this.tax,
    required this.onTender,
    required this.onDiscount,
    required this.onTax,
    required this.pay,
    required this.select,
    required this.addBuyer,
  });

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    final t = draft.calc;
    Widget input(
      String name,
      TextEditingController controller,
      ValueChanged<String> update,
    ) => TextField(
      controller: controller,
      onChanged: update,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      textDirection: TextDirection.ltr,
      decoration: InputDecoration(labelText: name, suffixText: 'د.ل'),
    );
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: DropdownButtonFormField<int>(
                key: ValueKey(draft.client),
                initialValue: draft.buyer?.id ?? -1,
                isExpanded: true,
                decoration: const InputDecoration(labelText: 'حساب العميل'),
                items: [
                  const DropdownMenuItem(value: -1, child: Text('بيع مباشر')),
                  for (final buyer in draft.people.values)
                    DropdownMenuItem(
                      value: buyer.id,
                      child: Text(
                        '${buyer.name}  ${buyer.phone ?? ""}',
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                ],
                onChanged: (id) => select(id == -1 ? null : id),
              ),
            ),
            IconButton(
              tooltip: 'إضافة عميل',
              onPressed: addBuyer,
              icon: const Icon(Icons.person_add_alt),
            ),
          ],
        ),
        if (draft.buyer != null && !draft.validTender)
          AmountRow('الحساب السابق', balanceText(t.previous)),
        ExpansionTile(
          tilePadding: EdgeInsets.zero,
          initiallyExpanded: draft.adjustmentsExpanded,
          title: const Text('الخصم والضريبة'),
          children: [
            if (draft.showDiscount) input('الخصم', discount, onDiscount),
            const SizedBox(height: 10),
            input('الضريبة', tax, onTax),
            const SizedBox(height: 10),
          ],
        ),
        AmountRow('إجمالي الفاتورة', moneyText(draft.total), emphasis: true),
        const SizedBox(height: 12),
        input('المستلم نقدًا', tender, onTender),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            FilledButton.tonal(
              onPressed: () => pay(moneyText(t.payable)),
              child: const Text('دفع كامل'),
            ),
            if (draft.buyer != null)
              OutlinedButton(
                onPressed: () => pay('0'),
                child: const Text('بدون نقد'),
              ),
            for (final amount in draft.cashSuggestions)
              ActionChip(
                label: Text('${amount ~/ 1000} د.ل'),
                backgroundColor: draft.isTender(amount)
                    ? c.primaryContainer
                    : null,
                onPressed: () => pay(moneyText(amount)),
              ),
          ],
        ),
        const SizedBox(height: 12),
        PaymentSummary(draft),
      ],
    );
  }
}
