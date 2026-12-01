
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../repositories/stock_counts_repository.dart';

@lazySingleton
class StockCountWorkflowUseCases {
  final StockCountsRepository _repository;

  StockCountWorkflowUseCases(this._repository);

  Future<Either<Exception, bool>> start({
    required int countId,
    required String countedBy,
  }) {
    return _repository.startCount(
      countId: countId,
      countedBy: countedBy,
    );
  }

  Future<Either<Exception, bool>> complete(int countId) {
    return _repository.completeCount(countId: countId);
  }

  Future<Either<Exception, bool>> approve({
    required int countId,
    required String approvedBy,
  }) {
    return _repository.approveCount(
      countId: countId,
      approvedBy: approvedBy,
    );
  }

  Future<Either<Exception, bool>> cancel(int countId) {
    return _repository.cancelCount(countId: countId);
  }

  Future<Either<Exception, bool>> apply({
    required int countId,
    required String appliedBy,
  }) {
    return _repository.applyCount(
      countId: countId,
      appliedBy: appliedBy,
    );
  }
}
