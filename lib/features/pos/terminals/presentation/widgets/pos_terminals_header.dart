part of '../pages/pos_terminals_pages.dart';

extension _HeaderSection on _PosTerminalsPageState {
  Widget _buildHeader(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return PosBanner(
      title: 'أجهزة الكاشير',
      subtitle: 'اختر جهازًا لإدارة إعداداته أو افتح الورديات لبدء البيع.',
      icon: Icons.storefront_rounded,
      action: FilledButton.icon(
        style: FilledButton.styleFrom(
          foregroundColor: colors.onPrimaryContainer,
          backgroundColor: colors.primaryContainer,
        ),
        onPressed: () => AppNavigation.cashierShifts(context),
        icon: const Icon(Icons.point_of_sale_rounded),
        label: const Text('ورديات الكاشير'),
      ),
    );
  }
}
