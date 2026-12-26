import 'package:flutter/material.dart';

class SupplierProductStatusChip extends StatelessWidget {
  final bool isActive;
  final bool isPreferred;

  const SupplierProductStatusChip({
    super.key,
    required this.isActive,
    required this.isPreferred,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Wrap(
      spacing: 6,
      runSpacing: 6,
      children: [
        _StatusChip(
          label: isActive ? 'نشط' : 'مؤرشف',
          icon: isActive ? Icons.check_circle_outline : Icons.archive_outlined,
          color: isActive ? colors.primary : colors.onSurfaceVariant,
          backgroundColor: isActive
              ? colors.primaryContainer
              : colors.surfaceContainerHighest,
        ),
        if (isPreferred)
          _StatusChip(
            label: 'مفضل',
            icon: Icons.star_outline,
            color: colors.tertiary,
            backgroundColor: colors.tertiaryContainer,
          ),
      ],
    );
  }
}

class _StatusChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final Color backgroundColor;

  const _StatusChip({
    required this.label,
    required this.icon,
    required this.color,
    required this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Chip(
      avatar: Icon(icon, size: 16, color: color),
      label: Text(label),
      labelStyle: TextStyle(
        color: color,
        fontSize: 12,
        fontWeight: FontWeight.w600,
      ),
      backgroundColor: backgroundColor,
      side: BorderSide.none,
      visualDensity: VisualDensity.compact,
      materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
    );
  }
}
