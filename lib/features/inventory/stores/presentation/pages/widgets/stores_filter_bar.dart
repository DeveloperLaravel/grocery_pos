import 'package:flutter/material.dart';

class StoresFilterBar extends StatelessWidget {
  final bool activeOnly;
  final ValueChanged<bool> onChanged;

  const StoresFilterBar({
    super.key,
    required this.activeOnly,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: [
        ChoiceChip(
          label: const Text('جميع المخازن'),
          selected: !activeOnly,
          onSelected: (_) => onChanged(false),
        ),
        ChoiceChip(
          label: const Text('النشطة فقط'),
          selected: activeOnly,
          onSelected: (_) => onChanged(true),
        ),
      ],
    );
  }
}
