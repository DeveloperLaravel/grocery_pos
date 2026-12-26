import 'package:fpdart/fpdart.dart';
import '../../../../../core/error/failure.dart';

typedef QueueSummary = ({int pending, int failed});

abstract interface class SystemRepository {
  TaskEither<Failure, QueueSummary> readQueueSummary();
}
