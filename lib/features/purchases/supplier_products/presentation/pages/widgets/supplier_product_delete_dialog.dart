import 'package:flutter/material.dart';

Future<bool?> confirmSupplierProductDelete(BuildContext context) {
  final colors = Theme.of(context).colorScheme;

  return showDialog<bool>(
    context: context,
    builder: (dialogContext) {
      return AlertDialog(
        icon: Icon(
          Icons.delete_outline_rounded,
          color: colors.error,
          size: 32,
        ),
        title: const Text('حذف المنتج'),
        content: const Text(
          'هل أنت متأكد من حذف ارتباط المنتج بهذا المورد؟',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(dialogContext).pop(false);
            },
            child: const Text('إلغاء'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: colors.error,
            ),
            onPressed: () {
              Navigator.of(dialogContext).pop(true);
            },
            child: const Text('حذف'),
          ),
        ],
      );
    },
  );
}
