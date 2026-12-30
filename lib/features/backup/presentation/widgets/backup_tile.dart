import 'package:flutter/material.dart';
import 'package:intl/intl.dart' show DateFormat;
import '../../domain/entities/backup_file.dart';

enum BackupAction { restore, delete }

class BackupTile extends StatelessWidget {
  final BackupFile file;
  final bool enabled;
  final ValueChanged<BackupAction> onConfirmed;
  const BackupTile({
    super.key,
    required this.file,
    required this.enabled,
    required this.onConfirmed,
  });
  String get _details {
    final date = file.modifiedTime?.toLocal();
    final bytes = file.sizeBytes;
    return [
      if (date != null) DateFormat('yyyy-MM-dd HH:mm').format(date),
      if (bytes != null)
        bytes >= 1048576
            ? '${(bytes / 1048576).toStringAsFixed(2)} م.ب'
            : '${(bytes / 1024).ceil()} ك.ب',
    ].join('  •  ');
  }

  Future<void> _confirm(BuildContext context, BackupAction action) async {
    final restore = action == BackupAction.restore;
    final ok = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: Text(restore ? 'استعادة النسخة؟' : 'حذف النسخة نهائيًا؟'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(file.name, textDirection: TextDirection.ltr),
              Text(_details),
              const SizedBox(height: 14),
              Text(
                restore
                    ? 'ستُستبدل قاعدة بيانات المتجر، بما فيها الحسابات والصلاحيات، ببيانات هذه النسخة. ستُحفظ نسخة أمان محلية قبل الاستبدال. يلزم إعادة تشغيل التطبيق.'
                    : 'ستُحذف النسخة من Google Drive نهائيًا. ستبقى بيانات الجهاز كما هي.',
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialog).pop(false),
            child: const Text('إلغاء'),
          ),
          FilledButton(
            style: restore
                ? null
                : FilledButton.styleFrom(
                    backgroundColor: Theme.of(dialog).colorScheme.error,
                    foregroundColor: Theme.of(dialog).colorScheme.onError,
                  ),
            onPressed: () => Navigator.of(dialog).pop(true),
            child: Text(restore ? 'استعادة' : 'حذف'),
          ),
        ],
      ),
    );
    if (ok == true && context.mounted) onConfirmed(action);
  }

  @override
  Widget build(BuildContext context) => Card(
    margin: const EdgeInsets.only(bottom: 10),
    child: ListTile(
      leading: Icon(
        Icons.folder_zip_outlined,
        color: Theme.of(context).colorScheme.primary,
      ),
      title: Text(
        file.name,
        textDirection: TextDirection.ltr,
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(_details),
      trailing: PopupMenuButton<BackupAction>(
        enabled: enabled,
        tooltip: 'خيارات النسخة',
        onSelected: (action) => _confirm(context, action),
        itemBuilder: (_) => const [
          PopupMenuItem(value: BackupAction.restore, child: Text('استعادة')),
          PopupMenuItem(value: BackupAction.delete, child: Text('حذف')),
        ],
      ),
    ),
  );
}
