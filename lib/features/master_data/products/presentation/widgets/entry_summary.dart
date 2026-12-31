import 'package:flutter/material.dart';
import '../../domain/entities/catalog.dart';
import '../../domain/entities/purchase_input.dart';
import 'unit_text.dart';

class EntrySummary extends StatelessWidget {
  const EntrySummary(this.plan, {super.key});
  final EntryPlan plan;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    String t(String a, String b) => trUnit(context, a, b);
    final base = plan.product.baseUnit;
    final currency = t('د.ل', 'LYD');
    Widget metric(String label, String value, {bool warning = false}) => Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: theme.textTheme.labelMedium),
        Text(value, style: theme.textTheme.titleSmall?.copyWith(
          color: warning ? colors.error : colors.onSecondaryContainer)),
      ],
    );
    return Material(
      color: colors.secondaryContainer,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal:16, vertical:12),
        child: Column(crossAxisAlignment:CrossAxisAlignment.stretch, children:[
          Wrap(alignment: WrapAlignment.spaceBetween, spacing: 16, runSpacing: 8,
            children:[
              metric(t('تكلفة $base','Unit cost'), '${amountText(plan.product.costPrice)} $currency'),
              metric(t('ربح $base','Unit profit'), '${amountText(plan.profit)} $currency',
                warning: plan.profit < 0),
              if (plan.changes.opening != null) ...[
                metric(t('الرصيد','Stock'), '${quantityText(plan.stock)} $base'),
                metric(t('القيمة','Value'), '${amountText(plan.value)} $currency'),
              ],
            ]),
          for (final u in plan.changes.units!.skip(1))
            Text('${u.equivalent(base)}  •  ${t("البيع","Sale")} ${amountText(u.sale)} $currency'),
          if (plan.profit < 0)
            Text(t('البيع أقل من التكلفة','Selling below cost'),
              style:TextStyle(color:colors.error)),
          if (plan.rounded)
            Text(t('تكلفة الوحدة مقربة. الرصيد بسعر العبوة الأصلي.',
              'Rounded unit cost. Stock uses the original package cost.')),
        ]),
      ),
    );
  }
}
