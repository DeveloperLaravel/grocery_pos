import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../app/di/injection.dart';
import '../bloc/backup_bloc.dart';
import '../bloc/backup_event.dart';
import '../bloc/backup_state.dart';
import '../widgets/backup_header.dart';
import '../widgets/backup_tile.dart';

class BackupPage extends StatelessWidget {
  const BackupPage({super.key});
  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<BackupBloc>()..add(const BackupEvent.started()),
    child: BlocConsumer<BackupBloc, BackupState>(
      listenWhen: (old, next) =>
          next.message != null &&
          next.message != old.message &&
          !next.restartRequired,
      listener: (context, state) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(state.message!)));
      },
      builder: (context, state) {
        final send = context.read<BackupBloc>().add;
        final theme = Theme.of(context);
        return PopScope(
          canPop: !state.loading && !state.restartRequired,
          child: Scaffold(
            appBar: AppBar(title: const Text('النسخ الاحتياطي والاستعادة')),
            body: SafeArea(
              child: Align(
                alignment: Alignment.topCenter,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 920),
                  child: CustomScrollView(
                    slivers: [
                      SliverPadding(
                        padding: const EdgeInsets.all(16),
                        sliver: SliverToBoxAdapter(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              BackupHeader(
                                connected: state.connected,
                                busy: state.loading || state.restartRequired,
                                onPrimary: () => send(
                                  state.connected
                                      ? const BackupEvent.createRequested()
                                      : const BackupEvent.connectRequested(),
                                ),
                                onRefresh: () =>
                                    send(const BackupEvent.refreshRequested()),
                                onDisconnect: () => send(
                                  const BackupEvent.disconnectRequested(),
                                ),
                              ),
                              if (state.loading)
                                const LinearProgressIndicator(),
                              if (state.loading)
                                ValueListenableBuilder<VoidCallback?>(
                                  valueListenable: context
                                      .read<BackupBloc>()
                                      .cancelWaiting,
                                  builder: (context, cancel, _) =>
                                      cancel == null
                                      ? const SizedBox.shrink()
                                      : Column(
                                          children: [
                                            const SizedBox(height: 12),
                                            const Text(
                                              'أكمل الربط في المتصفح. إذا ظهر خطأ 403 في وضع الاختبار، أوقف الانتظار واطلب إضافة بريدك إلى مستخدمي الاختبار.',
                                            ),
                                            OutlinedButton(
                                              onPressed: cancel,
                                              child: const Text(
                                                'إلغاء الانتظار',
                                              ),
                                            ),
                                          ],
                                        ),
                                ),
                              if (state.error != null)
                                Padding(
                                  padding: const EdgeInsets.only(top: 16),
                                  child: Text(
                                    state.error!,
                                    style: theme.textTheme.bodyLarge?.copyWith(
                                      color: theme.colorScheme.error,
                                    ),
                                  ),
                                ),
                              if (state.connected) ...[
                                const SizedBox(height: 22),
                                Text(
                                  'النسخ المحفوظة (${state.backups.length})',
                                  style: theme.textTheme.titleMedium,
                                ),
                                if (!state.loading &&
                                    state.backups.isEmpty &&
                                    state.error == null)
                                  const Padding(
                                    padding: EdgeInsets.symmetric(vertical: 30),
                                    child: Text(
                                      'لا توجد نسخ بعد. اضغط «نسخ احتياطي الآن» لإنشاء أول نسخة.',
                                      textAlign: TextAlign.center,
                                    ),
                                  ),
                              ],
                            ],
                          ),
                        ),
                      ),
                      SliverPadding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                        sliver: SliverList.builder(
                          itemCount: state.backups.length,
                          itemBuilder: (context, i) {
                            final file = state.backups[i];
                            return BackupTile(
                              key: ValueKey(file.id),
                              file: file,
                              enabled: !state.loading && !state.restartRequired,
                              onConfirmed: (action) => send(switch (action) {
                                BackupAction.restore =>
                                  BackupEvent.restoreRequested(file.id),
                                BackupAction.delete =>
                                  BackupEvent.deleteRequested(file.id),
                              }),
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    ),
  );
}
