import 'package:flutter/material.dart';
import '../../domain/repositories/device_preferences.dart';
import '../../domain/usecases/manage_device_options.dart';
import '../bloc/device_options_bloc.dart';

import 'package:grocery_pos/core/settings/app_settings_scope.dart';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/queue_summary_bloc.dart';
import '../bloc/queue_summary_state.dart';
import 'package:grocery_pos/app/di/injection.dart';

part '../widgets/queue_summary_tile.dart';

class DeviceOptionsView extends StatelessWidget {
  const DeviceOptionsView({super.key});
  @override
  Widget build(
    BuildContext context,
  ) => BlocConsumer<DeviceOptionsBloc, SaveOptionStatus>(
    listener: (context, status) {
      if (status == SaveOptionStatus.failed) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('تعذّر حفظ الإعداد، حاول مرة أخرى')),
        );
      }
    },
    builder: (context, status) {
      final bloc = context.read<DeviceOptionsBloc>();
      final settings = AppSettingsScope.of(context);
      return Scaffold(
        appBar: AppBar(title: const Text('الجهاز والمزامنة')),
        body: ListView(
          children: [
            FutureBuilder<DeviceInfo>(
              future: bloc.info,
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
                        : '${info.version}  •  البناء ${info.build}',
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
                    onChanged:
                        settings.isSaving || status == SaveOptionStatus.writing
                        ? null
                        : (v) => bloc.add((
                            option: DisplayOption.compact,
                            value: v,
                          )),
                  ),
                  SwitchListTile(
                    title: const Text('صور المنتجات'),
                    subtitle: const Text('في شبكة المنتجات والسلة'),
                    value: settings.counterPhotos,
                    onChanged:
                        settings.isSaving || status == SaveOptionStatus.writing
                        ? null
                        : (v) => bloc.add((
                            option: DisplayOption.photos,
                            value: v,
                          )),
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
            const QueueSummaryTile(),
          ],
        ),
      );
    },
  );
}
