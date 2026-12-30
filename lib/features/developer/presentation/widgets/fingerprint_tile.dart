import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class FingerprintTile extends StatelessWidget {
  final String value;
  const FingerprintTile(this.value, {super.key});
  @override
  Widget build(BuildContext context) => ListTile(
    title: const Text('بصمة الجهاز'),
    subtitle: SelectableText(value, textDirection: TextDirection.ltr),
    trailing: IconButton(
      tooltip: 'نسخ البصمة',
      icon: const Icon(Icons.copy),
      onPressed: () async {
        final messenger = ScaffoldMessenger.of(context);
        try {
          await Clipboard.setData(ClipboardData(text: value));
          if (context.mounted) {
            messenger.showSnackBar(
              const SnackBar(content: Text('تم نسخ البصمة')),
            );
          }
        } catch (_) {
          if (context.mounted) {
            messenger.showSnackBar(const SnackBar(content: Text('تعذر النسخ')));
          }
        }
      },
    ),
  );
}
