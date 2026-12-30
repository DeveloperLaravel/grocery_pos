import 'package:flutter/material.dart';

Future<bool> confirmAppearanceExit(
  BuildContext context, {
  required bool arabic,
}) async {
  bool answered = false;
  void finish(BuildContext dialog, bool discard) {
    if (answered || ModalRoute.of(dialog)?.isCurrent != true) return;
    answered = true;
    Navigator.of(dialog).pop(discard);
  }

  final answer = await showDialog<bool>(
    context: context,
    useRootNavigator: false,
    builder: (dialog) => Directionality(
      textDirection: arabic ? TextDirection.rtl : TextDirection.ltr,
      child: AlertDialog(
        title: Text(arabic ? 'تجاهل التغييرات؟' : 'Discard changes?'),
        content: Text(
          arabic
              ? 'لم تُحفظ تعديلات المظهر.'
              : 'Your changes have not been saved.',
        ),
        actions: [
          TextButton(
            key: const ValueKey('keepEditing'),
            onPressed: () => finish(dialog, false),
            child: Text(arabic ? 'متابعة التعديل' : 'Keep editing'),
          ),
          FilledButton(
            key: const ValueKey('discardChanges'),
            onPressed: () => finish(dialog, true),
            child: Text(arabic ? 'تجاهل' : 'Discard'),
          ),
        ],
      ),
    ),
  );
  return answer == true;
}
