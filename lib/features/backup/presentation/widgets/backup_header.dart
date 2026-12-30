import 'package:flutter/material.dart';

class BackupHeader extends StatelessWidget {
  final bool connected, busy;
  final VoidCallback onPrimary, onDisconnect, onRefresh;
  const BackupHeader({
    super.key,
    required this.connected,
    required this.busy,
    required this.onPrimary,
    required this.onDisconnect,
    required this.onRefresh,
  });
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final c = theme.colorScheme;
    return Card(
      margin: EdgeInsets.zero,
      color: c.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  connected ? Icons.cloud_done_outlined : Icons.cloud_outlined,
                  color: c.onPrimaryContainer,
                  size: 32,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    connected
                        ? 'حساب Google Drive متصل'
                        : 'النسخ إلى Google Drive',
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: c.onPrimaryContainer,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              connected
                  ? 'تشمل النسخة قاعدة بيانات المتجر وصور المنتجات المحفوظة في التطبيق.'
                  : 'اربط حسابك لحفظ نسخة من بيانات المتجر وصور المنتجات أو استعادة نسخة سابقة.',
              style: theme.textTheme.bodyLarge?.copyWith(
                color: c.onPrimaryContainer,
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: [
                FilledButton.icon(
                  onPressed: busy ? null : onPrimary,
                  icon: Icon(
                    connected ? Icons.cloud_upload_outlined : Icons.login,
                  ),
                  label: Text(
                    connected ? 'نسخ احتياطي الآن' : 'ربط Google Drive',
                  ),
                ),
                if (connected) ...[
                  OutlinedButton.icon(
                    onPressed: busy ? null : onRefresh,
                    icon: const Icon(Icons.refresh),
                    label: const Text('تحديث'),
                  ),
                  TextButton(
                    onPressed: busy ? null : onDisconnect,
                    child: const Text('فصل الحساب'),
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }
}
