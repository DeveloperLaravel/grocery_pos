
import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../entities/return_entity.dart';
import '../repositories/returns_repository.dart';

@lazySingleton
class GetAllReturns {
  final ReturnsRepository repository;
  GetAllReturns(this.repository);

  TaskEither<String, List<ReturnEntity>> call() {
    return repository.getAllReturns();
  }
}

@lazySingleton
class WatchAllReturns {
  final ReturnsRepository repository;
  WatchAllReturns(this.repository);

  Stream<Either<String, List<ReturnEntity>>> call() {
    return repository.watchAllReturns();
  }
}

@lazySingleton
class GetReturnById {
  final ReturnsRepository repository;
  GetReturnById(this.repository);

  TaskEither<String, ReturnEntity?> call(int id) {
    return repository.getReturnById(id);
  }
}

@lazySingleton
class WatchReturnById {
  final ReturnsRepository repository;
  WatchReturnById(this.repository);

  Stream<Either<String, ReturnEntity?>> call(int id) {
    return repository.watchReturnById(id);
  }
}

@lazySingleton
class GetReturnsBySaleId {
  final ReturnsRepository repository;
  GetReturnsBySaleId(this.repository);

  TaskEither<String, List<ReturnEntity>> call(int saleId) {
    return repository.getReturnsBySaleId(saleId);
  }
}

@lazySingleton
class WatchReturnsBySaleId {
  final ReturnsRepository repository;
  WatchReturnsBySaleId(this.repository);

  Stream<Either<String, List<ReturnEntity>>> call(int saleId) {
    return repository.watchReturnsBySaleId(saleId);
  }
}

@lazySingleton
class GetReturnsByStatus {
  final ReturnsRepository repository;
  GetReturnsByStatus(this.repository);

  TaskEither<String, List<ReturnEntity>> call(String status) {
    return repository.getReturnsByStatus(status);
  }
}

@lazySingleton
class GetReturnByNumber {
  final ReturnsRepository repository;
  GetReturnByNumber(this.repository);

  TaskEither<String, ReturnEntity?> call(String number) {
    return repository.getByReturnNumber(number);
  }
}

@lazySingleton
class GetReturnsCount {
  final ReturnsRepository repository;
  GetReturnsCount(this.repository);

  TaskEither<String, int> call() {
    return repository.getReturnsCount();
  }
}

@lazySingleton
class GetTotalReturnedAmount {
  final ReturnsRepository repository;
  GetTotalReturnedAmount(this.repository);

  TaskEither<String, double> call() {
    return repository.getTotalReturnedAmount();
  }
}
