import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/di/injection.dart';
import '../bloc/license_bloc.dart';
import '../bloc/license_event.dart';
import '../bloc/license_state.dart';

class LicenseDevicesPage extends StatelessWidget {
  const LicenseDevicesPage({super.key});

  Future<void> _confirm(BuildContext context, int deviceId) async {
    final approved = await showDialog<bool>(
      context: context,
      builder: (dialog) => AlertDialog(
        title: const Text('تعطيل الترخيص على هذا الجهاز؟'),
        content: const Text(
          'سيُغلق الوصول إلى التطبيق محلياً. ستحتاج إلى ترخيص جديد موقّع '
          'للعودة. لا يحرر هذا الإجراء مقعداً لدى خادم التراخيص.',
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(dialog, false),
              child: const Text('إلغاء')),
          FilledButton(
              onPressed: () => Navigator.pop(dialog, true),
              child: const Text('تعطيل محلي')),
        ],
      ),
    );
    if (approved == true && context.mounted) {
      context.read<LicenseBloc>().add(LicenseEvent.disable(deviceId));
    }
  }

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) => getIt<LicenseBloc>()..add(const LicenseEvent.devices()),
        child: Scaffold(
          appBar: AppBar(title: const Text('تسجيل هذا الجهاز')),
          body: BlocConsumer<LicenseBloc, LicenseState>(
            listener: (context, state) {
              if (state.deviceDisabled) context.go('/license/activate');
            },
            builder: (context, state) {
              final busy = state.status == LicenseStatus.initial ||
                  state.status == LicenseStatus.loading;
              return ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  if (busy) const LinearProgressIndicator(),
                  if (state.message != null) Text(state.message!),
                  if (state.status == LicenseStatus.inactive &&
                      !state.deviceDisabled)
                    const Text('لا يوجد تسجيل محلي لهذا الجهاز'),
                  for (final device in state.devices)
                    Card(
                        child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(device.deviceName ?? 'التثبيت الحالي',
                              style: Theme.of(context).textTheme.titleMedium),
                          SelectableText(device.fingerprint,
                              textDirection: TextDirection.ltr),
                          Text(
                              'تاريخ التفعيل  ${device.activatedAt.toLocal()}'),
                          Text(
                              device.isActive ? 'التسجيل نشط' : 'التسجيل معطل'),
                          if (device.isActive)
                            OutlinedButton(
                              onPressed: busy
                                  ? null
                                  : () => _confirm(context, device.id),
                              child: const Text('تعطيل على هذا الجهاز'),
                            ),
                        ],
                      ),
                    )),
                  TextButton.icon(
                    onPressed: busy
                        ? null
                        : () => context
                            .read<LicenseBloc>()
                            .add(const LicenseEvent.devices()),
                    icon: const Icon(Icons.refresh),
                    label: const Text('تحديث'),
                  ),
                ],
              );
            },
          ),
        ),
      );
}
