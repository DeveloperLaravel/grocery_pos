
import 'package:flutter/material.dart';

import '../../domain/entities/cash_register.dart';

class CashRegisterCard extends StatelessWidget {
  final CashRegister register;
  final VoidCallback onEdit;
  final VoidCallback onDelete;
  final VoidCallback onSetDefault;
  final VoidCallback onToggleActive;

  const CashRegisterCard({
    super.key,
    required this.register,
    required this.onEdit,
    required this.onDelete,
    required this.onSetDefault,
    required this.onToggleActive,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 0,
      clipBehavior: Clip.antiAlias,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: const Color(0xFF087F5B)
                      .withValues(alpha: 0.12),
                  child: const Icon(
                    Icons.point_of_sale,
                    color: Color(0xFF087F5B),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        register.name,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        register.registerCode,
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                if (register.isDefault)
                  const Tooltip(
                    message: 'الصندوق الافتراضي',
                    child: Icon(
                      Icons.star,
                      color: Color(0xFFD6A84F),
                    ),
                  ),
              ],
            ),
            const Divider(height: 24),
            _InfoRow(
              icon: Icons.payments_outlined,
              label: 'درج النقود',
              value: register.drawerCode ?? 'غير محدد',
            ),
            const SizedBox(height: 9),
            _InfoRow(
              icon: Icons.info_outline,
              label: 'الحالة',
              value: register.isActive ? 'نشط' : 'غير نشط',
              valueColor: register.isActive
                  ? Colors.green
                  : Colors.red,
            ),
            if (register.description?.isNotEmpty == true) ...[
              const SizedBox(height: 9),
              Text(
                register.description!,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: theme.textTheme.bodySmall,
              ),
            ],
            const Spacer(),
            Row(
              children: [
                _StatusChip(
                  active: register.isActive,
                ),
                const Spacer(),
                PopupMenuButton<String>(
                  tooltip: 'المزيد',
                  onSelected: (value) {
                    switch (value) {
                      case 'edit':
                        onEdit();
                      case 'default':
                        onSetDefault();
                      case 'active':
                        onToggleActive();
                      case 'delete':
                        onDelete();
                    }
                  },
                  itemBuilder: (context) => [
                    const PopupMenuItem(
                      value: 'edit',
                      child: _MenuItem(
                        icon: Icons.edit_outlined,
                        label: 'تعديل',
                      ),
                    ),
                    if (!register.isDefault)
                      const PopupMenuItem(
                        value: 'default',
                        child: _MenuItem(
                          icon: Icons.star_outline,
                          label: 'تعيين افتراضي',
                        ),
                      ),
                    PopupMenuItem(
                      value: 'active',
                      child: _MenuItem(
                        icon: register.isActive
                            ? Icons.block
                            : Icons.check_circle_outline,
                        label: register.isActive
                            ? 'تعطيل الصندوق'
                            : 'تفعيل الصندوق',
                      ),
                    ),
                    const PopupMenuDivider(),
                    const PopupMenuItem(
                      value: 'delete',
                      child: _MenuItem(
                        icon: Icons.delete_outline,
                        label: 'حذف',
                        color: Colors.red,
                      ),
                    ),
                  ],
                  child: const Padding(
                    padding: EdgeInsets.all(8),
                    child: Icon(Icons.more_vert),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusChip extends StatelessWidget {
  final bool active;

  const _StatusChip({required this.active});

  @override
  Widget build(BuildContext context) {
    final color = active ? Colors.green : Colors.red;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        active ? 'نشط' : 'غير نشط',
        style: TextStyle(
          color: color,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _MenuItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color? color;

  const _MenuItem({
    required this.icon,
    required this.label,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 19, color: color),
        const SizedBox(width: 10),
        Text(
          label,
          style: TextStyle(color: color),
        ),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color? valueColor;

  const  _InfoRow({
    required this.icon,
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 17, color: Colors.grey),
        const SizedBox(width: 7),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
        const Spacer(),
        Flexible(
          child: Text(
            value,
            overflow: TextOverflow.ellipsis,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: valueColor,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ),
      ],
    );
  }
}
