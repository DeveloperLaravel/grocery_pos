import 'package:flutter/material.dart';
import 'package:grocery_pos/core/utils/checkout_totals.dart';
import '../../../domain/entities/checkout.dart';
import '../../../domain/entities/counter_visual.dart';
import 'catalog.dart';

String counterQuantity(num qty) {
  if (qty == qty.truncate()) return qty.toInt().toString();
  return qty
      .toStringAsFixed(6)
      .replaceFirst(RegExp(r'0+$'), '')
      .replaceFirst(RegExp(r'\.$'), '');
}

class BasketLines extends StatelessWidget {
  final Checkout draft;
  final CounterVisuals visuals;
  final bool showPhotos;
  final int? latest;
  final void Function(int id, num delta) change;
  const BasketLines({
    super.key,
    required this.draft,
    required this.visuals,
    required this.change,
    this.latest,
    this.showPhotos = true,
  });

  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    final lines = draft.basket.entries;
    final ordered = [
      ...lines.where((e) => e.key == latest),
      ...lines.where((e) => e.key != latest),
    ];
    return Column(
      children: [
        if (draft.basket.isEmpty)
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text('امسح الباركود أو اضغط على المنتج'),
          ),
        for (final e in ordered)
          Container(
            margin: const EdgeInsets.only(top: 6),
            decoration: BoxDecoration(
              color: e.key == latest
                  ? c.primaryContainer
                  : c.surfaceContainerLow,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(
                color: e.key == latest ? c.primary : c.outlineVariant,
              ),
            ),
            key: ValueKey(e.key),
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
            child: LayoutBuilder(
              builder: (context, size) {
                final info = Row(
                  children: [
                    if (e.key == latest)
                      Padding(
                        padding: const EdgeInsetsDirectional.only(end: 6),
                        child: Icon(
                          Icons.qr_code_scanner,
                          color: c.onPrimaryContainer,
                          size: 20,
                          semanticLabel: 'آخر مسح',
                        ),
                      ),
                    if (showPhotos)
                      SizedBox.square(
                        dimension: 42,
                        child: ProductPhoto(
                          visuals[draft.productOf(e.key)]?.image,
                        ),
                      ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        draft.packs[e.key] == null
                            ? draft.products[e.key]!.name
                            : '${draft.products[e.key]!.name} • ${draft.products[e.key]!.baseUnit}',
                        style: TextStyle(
                          color: e.key == latest
                              ? c.onPrimaryContainer
                              : c.onSurface,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                );
                final actions = Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      tooltip: 'زيادة',
                      onPressed: draft.canIncrement(e.key)
                          ? () => change(e.key, 1)
                          : null,
                      icon: const Icon(Icons.add),
                    ),
                    AnimatedSwitcher(
                      duration: MediaQuery.disableAnimationsOf(context)
                          ? Duration.zero
                          : const Duration(milliseconds: 160),
                      child: Text(
                        counterQuantity(e.value),
                        key: ValueKey(e.value),
                      ),
                    ),
                    IconButton(
                      tooltip: 'إنقاص',
                      onPressed: () => change(e.key, -1),
                      icon: const Icon(Icons.remove),
                    ),
                    IconButton(
                      tooltip: 'إزالة الصنف',
                      onPressed: () => change(e.key, -e.value),
                      icon: Icon(Icons.delete_outline, color: c.error),
                    ),
                  ],
                );
                final amount = Text(
                  '${moneyText(draft.lineTotal(e.key))} د.ل',
                  style: TextStyle(
                    color: e.key == latest ? c.onPrimaryContainer : c.primary,
                    fontWeight: FontWeight.bold,
                  ),
                );
                if (size.maxWidth < 500 ||
                    MediaQuery.textScalerOf(context).scale(14) > 19) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      info,
                      Wrap(
                        alignment: WrapAlignment.spaceBetween,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [actions, amount],
                      ),
                    ],
                  );
                }
                return Row(
                  children: [
                    Expanded(child: info),
                    actions,
                    const SizedBox(width: 10),
                    Flexible(child: amount),
                  ],
                );
              },
            ),
          ),
      ],
    );
  }
}
