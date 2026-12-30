import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../domain/entities/developer_license.dart';
import '../bloc/developer_bloc.dart';
import '../widgets/developer_overview.dart';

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
    final bloc = context.read<DeveloperBloc>();
    return BlocConsumer<DeveloperBloc, DeveloperState>(
      listener: (context, state) {
        if (state.denied) {
          context.go('/developer/activate');
          return;
        }
        switch (state.destination) {
          case DeveloperDestination.sales:
            context.go('/staff-login');
            break;
          case DeveloperDestination.licenseStatus:
            context.push('/license/status');
            break;
          case DeveloperDestination.licenseActivation:
            context.push('/license/activate');
            break;
          case null:
            break;
        }
      },
      builder: (context, state) {
        final selected = state.selected;
        final colors = Theme.of(context).colorScheme;
        return Scaffold(
          appBar: AppBar(
            title: const Text('لوحة المطور'),
            actions: [
              IconButton(
                tooltip: 'إعادة التحقق',
                onPressed: () => bloc.refresh(selected),
                icon: const Icon(Icons.refresh),
              ),
            ],
          ),
          body: state.loading || state.denied || state.info == null
              ? const Center(child: CircularProgressIndicator())
              : Align(
                  alignment: Alignment.topCenter,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1050),
                    child: ListView(
                      padding: const EdgeInsets.all(24),
                      children: [
                        Card(
                          color: colors.primaryContainer,
                          child: ListTile(
                            contentPadding: const EdgeInsets.all(20),
                            textColor: colors.onPrimaryContainer,
                            iconColor: colors.onPrimaryContainer,
                            leading: const Icon(Icons.shield),
                            title: const Text('حالة المطور • الترخيص ساري'),
                            subtitle: Text(
                              state.info!.sales
                                  ? 'اختبار المبيعات مصرح به'
                                  : 'ترخيص المطور لا يشمل اختبار المبيعات',
                            ),
                          ),
                        ),
                        const SizedBox(height: 20),
                        DeveloperOverview(
                          state.info!,
                          onSales: () => bloc.open(DeveloperDestination.sales),
                        ),
                        Wrap(
                          spacing: 12,
                          runSpacing: 12,
                          children: [
                            for (final section in state.sections)
                              SizedBox(
                                width: 235,
                                child: Card(
                                  clipBehavior: Clip.antiAlias,
                                  child: ListTile(
                                    dense: state.compact,
                                    selected: section == selected,
                                    leading: Icon(sections[section]!.$1),
                                    title: Text(sections[section]!.$2),
                                    onTap: () => bloc.refresh(section),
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
                                          bloc.refresh(selected, value),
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
                                          onPressed: () => bloc.open(
                                            DeveloperDestination.licenseStatus,
                                          ),
                                          child: const Text('تفاصيل الترخيص'),
                                        ),
                                        TextButton(
                                          onPressed: () => bloc.open(
                                            DeveloperDestination
                                                .licenseActivation,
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
