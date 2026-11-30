import 'package:flutter/material.dart';

import '../../domain/entities/stock_transfer.dart';
import 'widgets/store_main_badge.dart';
import 'widgets/store_status_badge.dart';

class StoreDetailsDialog extends StatelessWidget {
  final Store store;
  final VoidCallback? onEdit;

  const StoreDetailsDialog({
    super.key,
    required this.store,
    this.onEdit,
  });

  String _formatDate(DateTime? date) {
    if (date == null) return 'غير محدد';

    final local = date.toLocal();

    final day = local.day.toString().padLeft(2, '0');
    final month = local.month.toString().padLeft(2, '0');
    final year = local.year.toString();

    final hour = local.hour.toString().padLeft(2, '0');
    final minute = local.minute.toString().padLeft(2, '0');

    return '$year/$month/$day - $hour:$minute';
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Dialog(
        insetPadding: const EdgeInsets.symmetric(
          horizontal: 20,
          vertical: 24,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        clipBehavior: Clip.antiAlias,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            maxWidth: 650,
            maxHeight: 750,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              _buildHeader(context),
              Flexible(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildStoreIdentity(context),
                      const SizedBox(height: 24),
                      _buildSectionTitle(
                        context,
                        'المعلومات الأساسية',
                        Icons.info_outline,
                      ),
                      const SizedBox(height: 12),
                      _buildInfoCard(
                        context,
                        [
                          _InfoItem(
                            icon: Icons.tag,
                            label: 'رمز المخزن',
                            value: store.storeCode ?? 'غير محدد',
                          ),
                          _InfoItem(
                            icon: Icons.warehouse_outlined,
                            label: 'اسم المخزن',
                            value: store.name,
                          ),
                          _InfoItem(
                            icon: Icons.description_outlined,
                            label: 'الوصف',
                            value: store.description ?? 'غير محدد',
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      _buildSectionTitle(
                        context,
                        'معلومات الاتصال',
                        Icons.contact_phone_outlined,
                      ),
                      const SizedBox(height: 12),
                      _buildInfoCard(
                        context,
                        [
                          _InfoItem(
                            icon: Icons.phone_outlined,
                            label: 'رقم الهاتف',
                            value: store.phone ?? 'غير محدد',
                          ),
                          _InfoItem(
                            icon: Icons.email_outlined,
                            label: 'البريد الإلكتروني',
                            value: store.email ?? 'غير محدد',
                          ),
                          _InfoItem(
                            icon: Icons.location_city_outlined,
                            label: 'المدينة',
                            value: store.city ?? 'غير محدد',
                          ),
                          _InfoItem(
                            icon: Icons.location_on_outlined,
                            label: 'العنوان',
                            value: store.address ?? 'غير محدد',
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      _buildSectionTitle(
                        context,
                        'حالة المخزن',
                        Icons.settings_outlined,
                      ),
                      const SizedBox(height: 12),
                      _buildInfoCard(
                        context,
                        [
                          _InfoItem(
                            icon: Icons.toggle_on_outlined,
                            label: 'الحالة',
                            value: store.isActive ? 'نشط' : 'غير نشط',
                            customValue: StoreStatusBadge(
                              isActive: store.isActive,
                            ),
                          ),
                          _InfoItem(
                            icon: Icons.star_outline,
                            label: 'نوع المخزن',
                            value: store.isMain ? 'رئيسي' : 'فرعي',
                            customValue: store.isMain
                                ? const StoreMainBadge()
                                : const Text('فرعي'),
                          ),
                        ],
                      ),
                      if (store.notes != null &&
                          store.notes!.trim().isNotEmpty) ...[
                        const SizedBox(height: 20),
                        _buildSectionTitle(
                          context,
                          'ملاحظات',
                          Icons.notes_outlined,
                        ),
                        const SizedBox(height: 12),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: colors.surfaceContainerLow,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: colors.outlineVariant,
                            ),
                          ),
                          child: Text(
                            store.notes!,
                            style: theme.textTheme.bodyMedium?.copyWith(
                              height: 1.6,
                            ),
                          ),
                        ),
                      ],
                      const SizedBox(height: 20),
                      _buildSectionTitle(
                        context,
                        'معلومات النظام',
                        Icons.history_outlined,
                      ),
                      const SizedBox(height: 12),
                      _buildInfoCard(
                        context,
                        [
                          _InfoItem(
                            icon: Icons.calendar_today_outlined,
                            label: 'تاريخ الإنشاء',
                            value: _formatDate(store.createdAt),
                          ),
                          _InfoItem(
                            icon: Icons.update_outlined,
                            label: 'آخر تحديث',
                            value: _formatDate(store.updatedAt),
                          ),
                          _InfoItem(
                            icon: Icons.numbers_outlined,
                            label: 'رقم المخزن',
                            value: store.id?.toString() ?? 'غير محدد',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              _buildFooter(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 16,
      ),
      color: colors.primary,
      child: Row(
        children: [
          const Icon(
            Icons.warehouse_outlined,
            color: Colors.white,
            size: 25,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'تفاصيل المخزن',
              style: theme.textTheme.titleLarge?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          IconButton(
            tooltip: 'إغلاق',
            onPressed: () => Navigator.of(context).pop(),
            icon: const Icon(
              Icons.close,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStoreIdentity(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: colors.primaryContainer.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: colors.outlineVariant,
        ),
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 34,
            backgroundColor: colors.primary,
            child: const Icon(
              Icons.warehouse_outlined,
              color: Colors.white,
              size: 34,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            store.name,
            textAlign: TextAlign.center,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: colors.onSurface,
            ),
          ),
          if (store.storeCode != null && store.storeCode!.isNotEmpty) ...[
            const SizedBox(height: 5),
            Text(
              store.storeCode!,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
          const SizedBox(height: 12),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 8,
            runSpacing: 8,
            children: [
              StoreStatusBadge(isActive: store.isActive),
              if (store.isMain) const StoreMainBadge(),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(
    BuildContext context,
    String title,
    IconData icon,
  ) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Row(
      children: [
        Icon(
          icon,
          color: colors.primary,
          size: 20,
        ),
        const SizedBox(width: 8),
        Text(
          title,
          style: theme.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildInfoCard(
    BuildContext context,
    List<_InfoItem> items,
  ) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: colors.outlineVariant,
        ),
      ),
      child: Column(
        children: [
          for (int i = 0; i < items.length; i++) ...[
            _buildInfoRow(context, items[i]),
            if (i != items.length - 1)
              Divider(
                height: 1,
                color: colors.outlineVariant,
              ),
          ],
        ],
      ),
    );
  }

  Widget _buildInfoRow(
    BuildContext context,
    _InfoItem item,
  ) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 13),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            item.icon,
            size: 19,
            color: colors.onSurfaceVariant,
          ),
          const SizedBox(width: 12),
          SizedBox(
            width: 115,
            child: Text(
              item.label,
              style: theme.textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: item.customValue ??
                  Text(
                    item.value,
                    textAlign: TextAlign.start,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        border: Border(
          top: BorderSide(
            color: Theme.of(context).colorScheme.outlineVariant,
          ),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('إغلاق'),
            ),
          ),
          if (onEdit != null) ...[
            const SizedBox(width: 12),
            Expanded(
              child: FilledButton.icon(
                onPressed: () {
                  Navigator.of(context).pop();
                  onEdit!();
                },
                icon: const Icon(Icons.edit_outlined),
                label: const Text('تعديل المخزن'),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _InfoItem {
  final IconData icon;
  final String label;
  final String value;
  final Widget? customValue;

  const _InfoItem({
    required this.icon,
    required this.label,
    required this.value,
    this.customValue,
  });
}
