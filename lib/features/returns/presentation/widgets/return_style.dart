import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';

String money(num value) => '${value.toStringAsFixed(3)} د.ل';
String countText(double number) =>
    number.toStringAsFixed(6).replaceFirst(RegExp(r'\.?0+$'), '');
Duration motion(BuildContext context) => MediaQuery.disableAnimationsOf(context)
    ? Duration.zero
    : const Duration(milliseconds: 180);
Color brand(BuildContext context) =>
    Theme.of(context).brightness == Brightness.dark
    ? AppColors.primaryLight
    : AppColors.primary;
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
const primaryAction = ButtonStyle(
  backgroundColor: WidgetStatePropertyAll(AppColors.primary),
  foregroundColor: WidgetStatePropertyAll(Colors.white),
);

class ReturnPanel extends StatelessWidget {
  const ReturnPanel({super.key, required this.child, this.selected = false});
  final Widget child;
  final bool selected;
  @override
  Widget build(BuildContext context) {
    final c = Theme.of(context).colorScheme;
    return AnimatedContainer(
      duration: motion(context),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: selected
            ? Color.alphaBlend(brand(context).withAlpha(21), c.surface)
            : c.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: selected ? brand(context) : c.outlineVariant),
      ),
      child: child,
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
