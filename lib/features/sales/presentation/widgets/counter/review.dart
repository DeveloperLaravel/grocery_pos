import 'package:flutter/material.dart';
import 'package:grocery_pos/core/utils/checkout_totals.dart';
import '../../../domain/entities/checkout.dart';
import 'payment.dart';

Future<bool?> showCheckoutReview(BuildContext context, Checkout draft) {
    final t = draft.calc;
    return showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        scrollable: true,
        title: const Text('مراجعة البيع'),
        content: SizedBox(width: 380, child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text('${draft.buyer?.name ?? "بيع مباشر"} • ${draft.session.name}'),
          const Divider(),
          AmountRow('الإجمالي', moneyText(t.total), emphasis: true),
          AmountRow('النقد المحصّل', moneyText(t.cash)),
          if (t.applied > 0) AmountRow('من الرصيد', moneyText(t.applied)),
          if (t.due > 0) ...[
            AmountRow('المتبقي على الفاتورة', moneyText(t.due)),
            AmountRow('الحساب بعد البيع', balanceText(t.after)),
          ],
          if (t.change > 0) AmountRow('الباقي للزبون', moneyText(t.change), emphasis: true),
        ])),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('تعديل')),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('اعتماد البيع')),
        ],
      ),
    );
}
