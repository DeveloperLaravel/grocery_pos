import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../../app/router/app_navigation.dart';
import 'theme_toggle_button.dart';

class DashboardHeader extends StatelessWidget {
  final int lowStock;
  final VoidCallback? onRefresh;
  const DashboardHeader({super.key, this.lowStock = 0, this.onRefresh});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final brand = Row(children: [
      CircleAvatar(
        radius: 20,
        backgroundColor: colors.primaryContainer,
        child: Image.asset('assets/images/2.png', width: 28, height: 28,
          errorBuilder: (_, error, stack) =>
              Icon(Icons.storefront_rounded, color: colors.onPrimaryContainer)),
      ),
      const SizedBox(width: 10),
      Expanded(child: Text('شركة كوّاد البراق', maxLines: 2,
        overflow: TextOverflow.ellipsis,
        style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800))),
    ]);
    final actions = Wrap(crossAxisAlignment: WrapCrossAlignment.center, children: [
      if (onRefresh != null)
        IconButton(tooltip: 'تحديث', onPressed: onRefresh, icon: const Icon(Icons.refresh_rounded)),
      const ThemeToggleButton(),
      IconButton(tooltip: 'حالة الترخيص',
        onPressed: () => context.push('/license/status'),
        icon: const Icon(Icons.verified_user_outlined)),
      IconButton(tooltip: 'تنبيهات المخزون',
        onPressed: () => AppNavigation.lowStock(context),
        icon: Badge.count(count: lowStock, isLabelVisible: lowStock > 0,
          child: const Icon(Icons.notifications_none_rounded))),
    ]);
    return LayoutBuilder(builder: (context, size) {
      if (size.maxWidth < 440) {
        return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          brand,
          Align(alignment: Alignment.centerLeft, child: actions),
        ]);
      }
      return Row(children: [Expanded(child: brand), actions]);
    });
  }
}
