import 'package:flutter/material.dart';

import '../../domain/repositories/shift_directory.dart';

class ShiftSetupNotice extends StatelessWidget {
  final ShiftSetup setup;
  final bool other;
  const ShiftSetupNotice({super.key, required this.setup, required this.other});
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final (message, action) = switch (setup.issue) {
      SetupIssue.noStore => (
        'لا يوجد مخزن نشط. أضف مخزنًا أو فعّل مخزنًا قائمًا.',
        'إدارة المخازن',
      ),
      SetupIssue.noTerminal => (
        'يوجد مخزن نشط. أضف نقطة بيع لهذا الجهاز واربطها بالمخزن.',
        'إضافة نقطة بيع من الأجهزة',
      ),
      SetupIssue.unregistered => (
        'لم نجد نقطة بيع مرتبطة بمعرّف هذا التثبيت. راجع الأجهزة المسجلة قبل إضافة نقطة جديدة.',
        'مراجعة الأجهزة',
      ),
      SetupIssue.disabledTerminal => (
        'نقطة البيع المسجلة لهذا الجهاز غير نشطة.',
        'تفعيل الجهاز من الأجهزة',
      ),
      SetupIssue.disabledStore => (
        'المخزن المرتبط بنقطة البيع غير متاح. تحقق من تفعيله.',
        'إدارة المخازن',
      ),
      SetupIssue.missingDrawer => (
        'الجهاز والمخزن نشطان. أضف صندوقًا لتتمكن من فتح وردية.',
        'إعداد الصندوق',
      ),
      SetupIssue.wrongStore => (
        'صناديق الجهاز تتبع مخزنًا آخر. أضف صندوقًا للمخزن المعروض.',
        'إدارة الصناديق',
      ),
      SetupIssue.disabledDrawer => (
        'لا يوجد صندوق نشط لهذا الجهاز في المخزن المرتبط به.',
        'إدارة الصناديق',
      ),
      SetupIssue.ready => (
        other
            ? 'هذه النقطة لا تخص الجهاز الحالي. افتح الورديات من نقطة البيع المسجّلة على هذا الجهاز.'
            : 'تحقق من بيانات نقطة البيع.',
        'مراجعة الأجهزة',
      ),
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (setup.terminal != null) Text('جهاز نقطة البيع • ${setup.terminal}'),
        if (setup.store != null) Text('المخزن • ${setup.store}'),
        const SizedBox(height: 10),
        Text(message, style: TextStyle(color: colors.onSurface)),
        const SizedBox(height: 12),
        FilledButton.tonal(
          onPressed: () => Navigator.pop(context, setup),
          child: Text(action),
        ),
      ],
    );
  }
}
