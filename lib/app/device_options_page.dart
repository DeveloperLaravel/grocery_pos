import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../core/settings/app_settings_scope.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../features/system/synchronization/presentation/bloc/queue_summary_bloc.dart';
import '../features/system/synchronization/presentation/bloc/queue_summary_state.dart';
import 'di/injection.dart';

class DeviceOptionsPage extends StatefulWidget {
  const DeviceOptionsPage({super.key});
  @override
  State<DeviceOptionsPage> createState() => _DeviceOptionsPageState();
}

class _DeviceOptionsPageState extends State<DeviceOptionsPage> {
  late final package = PackageInfo.fromPlatform();
  Future<void> _persist(Future<void> Function() save) async {
    try {
      await save();
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('تعذّر حفظ الإعداد، حاول مرة أخرى')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final settings = AppSettingsScope.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('الجهاز والمزامنة')),
      body: ListView(
        children: [
          FutureBuilder<PackageInfo>(
            future: package,
            builder: (_, snapshot) {
              final info = snapshot.data;
              return ListTile(
                leading: const Icon(Icons.info_outline),
                title: const Text('إصدار التطبيق'),
                subtitle: Text(
                  info == null
                      ? (snapshot.hasError
                            ? 'تعذر قراءة الإصدار'
                            : 'جارٍ التحميل')
                      : '${info.version}  •  البناء ${info.buildNumber}',
                ),
              );
            },
          ),
          Card(
            margin: const EdgeInsets.all(12),
            child: Column(
              children: [
                ListTile(
                  leading: Icon(
                    Icons.point_of_sale_rounded,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                  title: const Text('عرض نقطة البيع'),
                  subtitle: const Text('تفضيلات محلية على هذا الجهاز'),
                ),
                SwitchListTile(
                  title: const Text('بطاقات منتجات مضغوطة'),
                  subtitle: const Text('عرض أصناف أكثر في الشاشة'),
                  value: settings.compactMode,
                  onChanged: settings.isSaving
                      ? null
                      : (v) => _persist(() => settings.setCompactMode(v)),
                ),
                SwitchListTile(
                  title: const Text('صور المنتجات'),
                  subtitle: const Text('في شبكة المنتجات والسلة'),
                  value: settings.counterPhotos,
                  onChanged: settings.isSaving
                      ? null
                      : (v) => _persist(() => settings.setCounterPhotos(v)),
                ),
                const ListTile(
                  leading: Icon(Icons.info_outline),
                  title: Text('قواعد البيع والدفع'),
                  subtitle: Text(
                    'افتح نقاط البيع، ثم تفاصيل الجهاز، ثم إعدادات نقطة البيع لتعديل التأكيد والخصم والآجل والباركود.',
                  ),
                ),
              ],
            ),
          ),
          const Divider(),
          BlocProvider(
            create: (_) => getIt<QueueSummaryBloc>()..add(const RefreshQueue()),
            child: BlocBuilder<QueueSummaryBloc, QueueSummaryState>(
              builder: (context, state) {
                final data = state.value;
                return ListTile(
                  title: const Text('طابور المزامنة المحلي'),
                  subtitle: Text(
                    state.failed
                        ? 'تعذرت قراءة الحالة'
                        : data == null
                        ? 'جارٍ التحميل'
                        : 'بانتظار المزامنة ${data.pending} • تعذرت مزامنتها ${data.failed}',
                  ),
                  trailing: IconButton(
                    tooltip: 'تحديث',
                    icon: const Icon(Icons.refresh),
                    onPressed: state.loading
                        ? null
                        : () => context.read<QueueSummaryBloc>().add(
                            const RefreshQueue(),
                          ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
