import 'package:flutter/material.dart';

class StoreMainBadge extends StatelessWidget {
  const StoreMainBadge({super.key});

  @override
  Widget build(BuildContext context) {
    final color = Colors.amber.shade800;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.star_rounded,
            color: color,
            size: 15,
          ),
          const SizedBox(width: 5),
          Text(
            'رئيسي',
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
