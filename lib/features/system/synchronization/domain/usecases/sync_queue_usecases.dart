import 'package:injectable/injectable.dart';
import '../repositories/system_repository.dart';
export 'package:grocery_pos/features/system/sync_queue/domain/usecases/sync_queue_usecases.dart';

@injectable
class ReadQueueSummary {
  final SystemRepository repository;
  ReadQueueSummary(this.repository);

  Future<QueueSummary> call() async =>
      (await repository.readQueueSummary().run())
          .getOrElse((failure) => throw failure);
}
