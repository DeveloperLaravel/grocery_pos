part of '../pages/device_options_page.dart';

class QueueSummaryTile extends StatelessWidget {
  const QueueSummaryTile({super.key});
  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => getIt<QueueSummaryBloc>()..add(const RefreshQueue()),
    child: BlocBuilder<QueueSummaryBloc, QueueSummaryState>(
      builder: (context, state) {
        final data = state.value;
        return Card(
          margin: const EdgeInsets.all(12),
          child: ListTile(
            leading: Icon(
              Icons.sync,
              color: Theme.of(context).colorScheme.primary,
            ),
            title: const Text('طابور المزامنة المحلي'),
            subtitle: Text(
              state.loading
                  ? 'جارٍ تحديث الحالة'
                  : state.failed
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
          ),
        );
      },
    ),
  );
}
