import '../../../../core/licensing/claims/license_claims.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../app/di/injection.dart';
import '../bloc/license_bloc.dart';
import '../bloc/license_event.dart';
import '../bloc/license_state.dart';

class SubscriptionPage extends StatelessWidget {
  const SubscriptionPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) => getIt<LicenseBloc>()..add(const LicenseEvent.load()),
        child: Scaffold(
          appBar: AppBar(title: const Text('تفاصيل الاشتراك')),
          body: BlocBuilder<LicenseBloc, LicenseState>(
            builder: (context, state) {
              if (state.status == LicenseStatus.initial ||
                  state.status == LicenseStatus.loading) {
                return const Center(child: CircularProgressIndicator());
              }
              final license = state.license;
              final format = DateFormat.yMMMd().add_Hm();
              return ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  if (license != null &&
                      state.status == LicenseStatus.active) ...[
                    ListTile(
                        title: const Text('تاريخ الإصدار'),
                        subtitle:
                            Text(format.format(license.issuedAt.toLocal()))),
                    ListTile(
                        title: const Text('نهاية الصلاحية'),
                        subtitle: Text(
                            LicenseClaims.fromPayload(license.payload)
                                .summary)),
                    ListTile(
                        title: const Text('الحد الأقصى للأجهزة'),
                        trailing: Text('${license.maxDevices}')),
                    ListTile(
                        title: const Text('طريقة التفعيل'),
                        subtitle: Text(
                            license.isOffline ? 'ملف موقّع' : 'عبر الخادم')),
                  ] else
                    Text(state.message ?? 'تعذر إثبات صلاحية الترخيص'),
                  FilledButton(
                    onPressed: () => context.push('/license/activate'),
                    child: const Text('فتح شاشة التجديد'),
                  ),
                ],
              );
            },
          ),
        ),
      );
}
