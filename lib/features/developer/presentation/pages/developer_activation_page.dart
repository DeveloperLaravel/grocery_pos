import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../app/di/injection.dart';
import '../bloc/developer_activation_bloc.dart';
import '../widgets/fingerprint_tile.dart';

class DeveloperActivationPage extends StatelessWidget {
  const DeveloperActivationPage({super.key});
  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) =>
        getIt<DeveloperActivationBloc>()..add(DeveloperActivationEvent.check),
    child: BlocConsumer<DeveloperActivationBloc, DeveloperActivationState>(
      listener: (context, state) {
        if (state.activated) context.go('/developer');
      },
      builder: (context, state) {
        final theme = Theme.of(context);
        final bloc = context.read<DeveloperActivationBloc>();
        return Scaffold(
          body: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 540),
                child: ListView(
                  shrinkWrap: true,
                  padding: const EdgeInsets.all(24),
                  children: [
                    Icon(
                      Icons.verified_user_outlined,
                      size: 64,
                      color: theme.colorScheme.primary,
                    ),
                    Text(
                      'تفعيل ترخيص المطور وتجديده',
                      style: theme.textTheme.headlineSmall,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 24),
                    const Text(
                      'أرسل هذه البصمة إلى مدير التراخيص ثم استورد الملف الموقّع لهذا الجهاز.',
                    ),
                    if (state.fingerprint != null)
                      FingerprintTile(state.fingerprint!),
                    if (state.error != null)
                      Text(
                        state.error!,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: theme.colorScheme.error,
                        ),
                      ),
                    const SizedBox(height: 16),
                    if (state.busy)
                      const LinearProgressIndicator()
                    else ...[
                      FilledButton.icon(
                        onPressed: () =>
                            bloc.add(DeveloperActivationEvent.importFile),
                        icon: const Icon(Icons.upload_file),
                        label: const Text('استيراد developer.json'),
                      ),
                      TextButton(
                        onPressed: () =>
                            bloc.add(DeveloperActivationEvent.check),
                        child: const Text('إعادة التحقق'),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ),
        );
      },
    ),
  );
}
