import 'package:flutter/material.dart';

String money(num value) => '${value.toStringAsFixed(3)} د.ل';
String countText(double number) =>
    number.toStringAsFixed(6).replaceFirst(RegExp(r'\.?0+$'), '');
Duration motion(BuildContext context) => MediaQuery.disableAnimationsOf(context)
    ? Duration.zero
    : const Duration(milliseconds: 180);
Color brand(BuildContext context) => Theme.of(context).colorScheme.primary;
const dispositions = {
  'inspection': 'للفحص',
  'restock': 'صالح للبيع',
  'damaged': 'تالف',
};
const statuses = {
  'all': 'الكل',
  'draft': 'مسودة',
  'confirmed': 'مؤكد',
  'cancelled': 'ملغي',
};

class ReturnPanel extends StatelessWidget {
  const ReturnPanel({super.key, required this.child, this.selected = false});
  final Widget child;
  final bool selected;
  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    return Material(
      animationDuration: motion(context),
      color: selected
          ? Color.alphaBlend(c.primary.withAlpha(21), c.surface)
          : c.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: BorderSide(color: selected ? c.primary : c.outlineVariant),
      ),
      clipBehavior: Clip.antiAlias,
      child: Padding(padding: const EdgeInsets.all(14), child: child),
    );
  }
}

class AmountRow extends StatelessWidget {
  const AmountRow(this.label, this.amount, {super.key, this.strong = false});
  final String label;
  final num amount;
  final bool strong;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 3),
    child: Row(
      children: [
        Expanded(child: Text(label)),
        Flexible(
          child: AnimatedSwitcher(
            duration: motion(context),
            child: Text(
              money(amount),
              key: ValueKey(amount),
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: strong ? brand(context) : null,
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
