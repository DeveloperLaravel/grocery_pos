import 'package:flutter/material.dart';

import '../../../../../app/router/app_navigation.dart';
import '../../domain/entities/pos_terminal.dart';

class PosTerminalDetailsPage extends StatelessWidget {
  final PosTerminal terminal;
  final VoidCallback? onEdit;

  const PosTerminalDetailsPage({
    super.key,
    required this.terminal,
    this.onEdit,
  });

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('تفاصيل نقطة البيع'),
        actions: [
          IconButton(
            onPressed: () =>
                AppNavigation.cashierShifts(context, terminalId: terminal.id),
            tooltip: 'ورديات الكاشير',
            icon: const Icon(Icons.schedule_rounded),
          ),
          IconButton(
            onPressed: () => AppNavigation.cashRegisters(
              context,
              storeId: terminal.storeId,
              terminalId: terminal.id,
            ),
            tooltip: 'صناديق الكاشير',
            icon: const Icon(Icons.point_of_sale_rounded),
          ),
          IconButton(
            onPressed: () => AppNavigation.posSettings(
              context,
              terminalId: terminal.id,
              storeId: terminal.storeId,
            ),
            tooltip: 'إعدادات نقطة البيع',
            icon: const Icon(Icons.settings_outlined),
          ),
          if (onEdit != null)
            IconButton(
              onPressed: onEdit,
              tooltip: 'تعديل',
              icon: const Icon(Icons.edit_rounded),
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 850),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 36,
                          backgroundColor: colors.primaryContainer,
                          child: Icon(
                            Icons.point_of_sale_rounded,
                            size: 35,
                            color: colors.primary,
                          ),
                        ),
                        const SizedBox(height: 15),
                        Text(
                          terminal.name,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 21,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          terminal.terminalCode,
                          style: TextStyle(color: colors.onSurfaceVariant),
                        ),
                        const SizedBox(height: 15),
                        Wrap(
                          spacing: 8,
                          children: [
                            Chip(
                              label: Text(
                                terminal.isActive ? 'نشطة' : 'غير نشطة',
                              ),
                              avatar: Icon(
                                terminal.isActive
                                    ? Icons.check_circle
                                    : Icons.pause_circle,
                                color: terminal.isActive
                                    ? colors.primary
                                    : colors.error,
                                size: 18,
                              ),
                            ),
                            if (terminal.isDefault)
                              const Chip(
                                avatar: Icon(Icons.star_rounded, size: 18),
                                label: Text('افتراضية'),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                _detailsSection(context, 'المعلومات الأساسية', [
                  _detail(context, 'رقم نقطة البيع', terminal.id.toString()),
                  _detail(context, 'رقم المتجر', terminal.storeId.toString()),
                  _detail(context, 'الكود', terminal.terminalCode),
                  _detail(context, 'الاسم', terminal.name),
                  _detail(context, 'الوصف', terminal.description),
                ]),
                const SizedBox(height: 18),
                _detailsSection(context, 'معلومات الجهاز', [
                  _detail(context, 'معرف الجهاز', terminal.deviceId),
                  _detail(context, 'اسم الجهاز', terminal.deviceName),
                  _detail(context, 'نظام التشغيل', terminal.operatingSystem),
                  _detail(context, 'إصدار التطبيق', terminal.appVersion),
                ]),
                const SizedBox(height: 18),
                _detailsSection(context, 'معلومات التسجيل', [
                  _detail(
                    context,
                    'أنشئ بواسطة',
                    terminal.createdBy?.toString(),
                  ),
                  _detail(
                    context,
                    'عُدل بواسطة',
                    terminal.updatedBy?.toString(),
                  ),
                  _detail(
                    context,
                    'تاريخ الإنشاء',
                    _formatDate(terminal.createdAt),
                  ),
                  _detail(
                    context,
                    'آخر تعديل',
                    _formatDate(terminal.updatedAt),
                  ),
                  _detail(context, 'ملاحظات', terminal.notes),
                ]),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _detailsSection(
    BuildContext context,
    String title,
    List<Widget> children,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: TextStyle(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _detail(BuildContext context, String label, String? value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 140,
            child: Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: Theme.of(context).colorScheme.onSurfaceVariant,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value == null || value.isEmpty ? '—' : value,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }

  String _formatDate(DateTime? date) {
    if (date == null) return '—';

    final local = date.toLocal();

    return '${local.year}/${local.month.toString().padLeft(2, '0')}/'
        '${local.day.toString().padLeft(2, '0')} '
        '${local.hour.toString().padLeft(2, '0')}:'
        '${local.minute.toString().padLeft(2, '0')}';
  }
}
