import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../domain/repositories/developer.dart';
import '../bloc/developer_cubit.dart';

class DeveloperPanelPage extends StatelessWidget {
  const DeveloperPanelPage({super.key});
  static const sections = {
    Permission.database: (Icons.storage, 'تشخيص قاعدة البيانات'),
    Permission.logs: (Icons.bug_report_outlined, 'أخطاء المزامنة'),
    Permission.licenses: (Icons.verified_user_outlined, 'إدارة التراخيص'),
    Permission.device: (Icons.computer, 'معلومات الجهاز'),
    Permission.settings: (Icons.tune, 'إعدادات المطور'),
  };
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<DeveloperCubit>();
    return BlocConsumer<DeveloperCubit, DeveloperState>(
      listener: (context, state) {
        if (state.denied) context.go('/developer/activate');
      },
      builder: (context, state) {
        final selected = state.selected;
        Future<void> open(Permission permission, String path) async {
          if (await cubit.guard.allows(permission)) {
            if (context.mounted) context.push(path);
          } else if (context.mounted) {
            cubit.refresh();
          }
        }

        return Scaffold(
          appBar: AppBar(
            title: const Text('لوحة المطور'),
            actions: [
              IconButton(
                tooltip: 'إعادة التحقق',
                onPressed: () => cubit.refresh(selected),
                icon: const Icon(Icons.refresh),
              ),
            ],
          ),
          body: state.loading || state.denied
              ? const Center(child: CircularProgressIndicator())
              : Align(
                  alignment: Alignment.topCenter,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1050),
                    child: ListView(
                      padding: const EdgeInsets.all(24),
                      children: [
                        Card(
                          color: const Color(0xff087f5b),
                          child: ListTile(
                            contentPadding: const EdgeInsets.all(20),
                            leading: const Icon(
                              Icons.shield,
                              color: Colors.white,
                            ),
                            title: const Text(
                              'حالة المطور • الترخيص ساري',
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            subtitle: Text(
                              state.permissions.contains(
                                    Permission.saleOverride,
                                  )
                                  ? 'اختبار المبيعات مصرح به'
                                  : 'ترخيص المطور لا يشمل اختبار المبيعات',
                              style: const TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        _Overview(state.info!),
                        Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          children: [
                            for (final entry in sections.entries)
                              if (state.permissions.contains(entry.key))
                                SizedBox(
                                  width: 235,
                                  child: Card(
                                    clipBehavior: Clip.antiAlias,
                                    child: ListTile(
                                      dense: state.compact,
                                      selected: entry.key == selected,
                                      leading: Icon(entry.value.$1),
                                      title: Text(entry.value.$2),
                                      onTap: () => cubit.refresh(entry.key),
                                    ),
                                  ),
                                ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        if (selected != null)
                          Card(
                            child: Padding(
                              padding: const EdgeInsets.all(20),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    sections[selected]!.$2,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.titleLarge,
                                  ),
                                  const Divider(),
                                  if (selected == Permission.settings)
                                    SwitchListTile(
                                      title: const Text(
                                        'عرض مضغوط لهذه الجلسة',
                                      ),
                                      value: state.compact,
                                      onChanged: (value) =>
                                          cubit.refresh(selected, value),
                                    )
                                  else
                                    SelectableText(
                                      state.result?.isNotEmpty == true
                                          ? state.result!
                                          : 'لا توجد سجلات',
                                    ),
                                  if (selected == Permission.licenses)
                                    Wrap(
                                      children: [
                                        TextButton(
                                          onPressed: () =>
                                              open(selected, '/license/status'),
                                          child: const Text('تفاصيل الترخيص'),
                                        ),
                                        TextButton(
                                          onPressed: () => open(
                                            selected,
                                            '/license/activate',
                                          ),
                                          child: const Text(
                                            'تفعيل أو استيراد ترخيص',
                                          ),
                                        ),
                                      ],
                                    ),
                                ],
                              ),
                            ),
                          )
                        else
                          const Text(
                            'اختر إحدى الأدوات المتاحة حسب الصلاحيات الموقّعة.',
                          ),
                      ],
                    ),
                  ),
                ),
        );
      },
    );
  }
}

class _Overview extends StatelessWidget {
  const _Overview(this.info);
  final PanelInfo info;
  @override
  Widget build(BuildContext context) {
    final license = info.license;
    return Card(
      child: Column(
        children: [
          ListTile(
            title: const Text('نوع الترخيص • مطور'),
            subtitle: Text('تاريخ الانتهاء  ${license.expires}'),
          ),
          ListTile(
            title: const Text('بصمة الجهاز'),
            subtitle: SelectableText(
              license.fingerprint,
              textDirection: TextDirection.ltr,
            ),
            trailing: IconButton(
              tooltip: 'نسخ البصمة',
              icon: const Icon(Icons.copy),
              onPressed: () async {
                await Clipboard.setData(
                  ClipboardData(text: license.fingerprint),
                );
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('تم نسخ البصمة')),
                  );
                }
              },
            ),
          ),
          const ListTile(
            title: Text('المفتاح العام للمطور • تم التحقق من التوقيع بنجاح'),
          ),
          ListTile(
            title: Text('إصدار التطبيق  ${info.version}'),
            subtitle: Text('قاعدة البيانات  ${info.database}'),
          ),
          ExpansionTile(
            title: const Text('تفاصيل ترخيص المطور'),
            children: [
              ListTile(
                title: Text('تاريخ الإصدار  ${license.issued}'),
                subtitle: Text(
                  license.permissions.map((p) => p.name).join(' • '),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: FilledButton.icon(
              onPressed: info.sales ? () => context.go('/home') : null,
              icon: const Icon(Icons.point_of_sale),
              label: const Text('الدخول إلى نظام المبيعات للاختبار'),
            ),
          ),
        ],
      ),
    );
  }
}
