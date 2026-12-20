import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../app/di/injection.dart';
import '../bloc/license_bloc.dart';
import '../bloc/license_event.dart';
import '../bloc/license_state.dart';

class LicenseStatusPage extends StatelessWidget {
  const LicenseStatusPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<LicenseBloc>()..add(const LoadLicense()),
      child: Scaffold(
        appBar: AppBar(title: const Text('حالة الترخيص')),
        body: BlocBuilder<LicenseBloc, LicenseState>(
          builder: (context, state) {
            if (state.status == LicenseStatus.loading ||
                state.status == LicenseStatus.initial) {
              return const Center(child: CircularProgressIndicator());
            }
            final license = state.license;
            return Center(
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
                      if (license != null) ...[
                        const SizedBox(height: 12),
                        Text('ينتهي في: ${license.expiresAt.toLocal()}'),
                      ],
                      if (state.message != null) Text(state.message!),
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
