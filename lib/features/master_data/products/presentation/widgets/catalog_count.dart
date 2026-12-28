import 'package:flutter/material.dart';
import 'package:grocery_pos/app/theme/app_colors.dart';
import 'package:grocery_pos/core/settings/app_settings_scope.dart';

class CatalogCount extends StatelessWidget {
  final int count;
  final bool filtered;
  const CatalogCount({super.key, required this.count, required this.filtered});

  @override
  Widget build(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppSettingsScope>();
    final reduced = MediaQuery.disableAnimationsOf(context) ||
        scope?.notifier?.counterMotion == false;
    final duration = reduced ? Duration.zero : const Duration(milliseconds: 180);
    final colors = Theme.of(context).colorScheme;
    return AnimatedContainer(
      duration: duration,
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: filtered ? colors.primaryContainer : colors.surfaceContainerHigh,
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(filtered ? Icons.filter_alt : Icons.inventory_2_outlined,
            size: 18, color: Theme.of(context).brightness == Brightness.dark
                ? AppColors.primaryLight : AppColors.primaryDark),
        const SizedBox(width: 6),
        AnimatedSwitcher(duration: duration, child: Text('$count نتيجة',
            key: ValueKey(count), style: Theme.of(context).textTheme.labelLarge)),
      ]),
    );
  }
}
