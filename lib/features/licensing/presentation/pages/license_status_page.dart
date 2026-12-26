import '../../../../core/licensing/claims/license_claims.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/di/injection.dart';
import '../bloc/license_bloc.dart';
import '../bloc/license_event.dart';
import '../bloc/license_state.dart';

class LicenseStatusPage extends StatefulWidget {
  const LicenseStatusPage({super.key});

  @override
  State<LicenseStatusPage> createState() => _LicenseStatusPageState();
}

class _LicenseStatusPageState extends State<LicenseStatusPage> {
  final bloc = getIt<LicenseBloc>()..add(const LicenseEvent.load());

  @override
  void dispose() {
    bloc.close();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: bloc,
      child: Scaffold(
        appBar: AppBar(title: const Text('حالة الترخيص'), actions: [
          IconButton(
            tooltip: 'إعادة التحقق',
            onPressed: () => bloc.add(const LicenseEvent.validate()),
            icon: const Icon(Icons.refresh),
          ),
        ]),
        body: BlocBuilder<LicenseBloc, LicenseState>(
          builder: (context, state) {
            if (state.status == LicenseStatus.loading ||
                state.status == LicenseStatus.initial) {
              return const Center(child: CircularProgressIndicator());
            }
            final license = state.license;
            return SingleChildScrollView(
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        state.status == LicenseStatus.active
                            ? Icons.check_circle_outline
                            : Icons.error_outline,
                        size: 56,
                      ),
                      const SizedBox(height: 12),
                      Text(_statusText(state.status)),
                      if (license != null &&
                          state.status == LicenseStatus.active) ...[
                        const SizedBox(height: 12),
                        Text(
                            LicenseClaims.fromPayload(license.payload).summary),
                        if (license.expiresSoon(DateTime.now()))
                          const Text(
                              'ينتهي الترخيص خلال أسبوع. اطلب ملف التجديد قبل انتهاء المدة.'),
                      ],
                      if (state.status == LicenseStatus.active) ...[
                        TextButton.icon(
                          onPressed: () => context.push('/license/devices'),
                          icon: const Icon(Icons.devices),
                          label: const Text('إدارة هذا الجهاز'),
                        ),
                        TextButton(
                          onPressed: () =>
                              context.push('/license/subscription'),
                          child: const Text('تفاصيل الاشتراك'),
                        ),
                      ],
                      if (state.message != null) Text(state.message!),
                      TextButton(
                          onPressed: () => context.go('/license/activate'),
                          child: const Text('تفعيل أو تجديد')),
                      if (state.status == LicenseStatus.active)
                        TextButton(
                            onPressed: () => context.go('/home'),
                            child: const Text('الرئيسية')),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  String _statusText(LicenseStatus status) => switch (status) {
        LicenseStatus.active => 'الترخيص فعال',
        LicenseStatus.inactive => 'لا يوجد ترخيص مفعل',
        LicenseStatus.expired => 'الترخيص منتهي أو غير صالح',
        LicenseStatus.failure => 'تعذر قراءة حالة الترخيص',
        _ => 'جارٍ التحقق',
      };
}
