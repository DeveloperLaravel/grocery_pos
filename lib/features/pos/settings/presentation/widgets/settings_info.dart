part of '../pages/pos_settings_pages.dart';
// =============================================================
// Information Tile
// =============================================================

class _InfoTile extends StatelessWidget {
  final String message;

  const _InfoTile({required this.message});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colors.primaryContainer.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline_rounded, size: 19, color: colors.primary),
          const SizedBox(width: 9),
          Expanded(
            child: Text(
              message,
              style: TextStyle(
                fontFamily: 'Cairo',
                fontSize: 11,
                color: colors.onSurface,
                height: 1.7,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
