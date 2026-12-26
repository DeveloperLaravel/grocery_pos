import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';
import '../../../../../core/error/failure.dart';
import '../../../sync_queue/domain/repositories/sync_queue_repository.dart';
import '../../domain/repositories/system_repository.dart';

@LazySingleton(as: SystemRepository)
class SystemRepositoryImpl implements SystemRepository {
  final SyncQueueRepository queue;
  SystemRepositoryImpl(this.queue);

  @override
  TaskEither<Failure, QueueSummary> readQueueSummary() =>
      TaskEither.tryCatch(() async {
        final waiting = await queue.getCountByStatus('pending').run();
        final errors = await queue.getCountByStatus('failed').run();
        return (
          pending: waiting.getOrElse((e) => throw e),
          failed: errors.getOrElse((e) => throw e),
        );
      }, (_, _) => const DatabaseFailure());
}
