import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import '../core/settings/app_settings_scope.dart';
import '../features/system/synchronization/domain/usecases/sync_queue_usecases.dart';
import '../features/system/synchronization/domain/repositories/system_repository.dart';
import 'di/injection.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});
  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  late final package = PackageInfo.fromPlatform();
  late Future<QueueSummary> summary = getIt<ReadQueueSummary>()();

  @override
  Widget build(BuildContext context) {
    final settings = AppSettingsScope.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('الإعدادات')),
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
          ListTile(
            title: const Text('المظهر'),
            trailing: DropdownButton<ThemeMode>(
              value: settings.themeMode,
              items: const [
                DropdownMenuItem(
                  value: ThemeMode.system,
                  child: Text('النظام'),
                ),
                DropdownMenuItem(value: ThemeMode.light, child: Text('فاتح')),
                DropdownMenuItem(value: ThemeMode.dark, child: Text('داكن')),
              ],
              onChanged: settings.isSaving
                  ? null
                  : (mode) {
                      if (mode != null) settings.setThemeMode(mode);
                    },
            ),
          ),
          SwitchListTile(
            title: const Text('العرض المضغوط'),
            value: settings.compactMode,
            onChanged: settings.isSaving ? null : settings.setCompactMode,
          ),
          SwitchListTile(
            title: const Text('التأكيد قبل البيع'),
            value: settings.confirmBeforeSale,
            onChanged: settings.isSaving ? null : settings.setConfirmBeforeSale,
          ),
          const Divider(),
          FutureBuilder<QueueSummary>(
            future: summary,
            builder: (_, snapshot) {
              final data = snapshot.data;
              return ListTile(
                title: const Text('طابور المزامنة المحلي'),
                subtitle: Text(
                  data == null
                      ? (snapshot.hasError
                            ? 'تعذر قراءة الحالة'
                            : 'جارٍ التحميل')
                      : 'بانتظار المزامنة ${data.pending} • تعذرت مزامنتها ${data.failed}',
                ),
                trailing: IconButton(
                  icon: const Icon(Icons.refresh),
                  onPressed: () => setState(() {
                    summary = getIt<ReadQueueSummary>()();
                  }),
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
