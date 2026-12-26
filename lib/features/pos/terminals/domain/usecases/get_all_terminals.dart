import 'package:fpdart/fpdart.dart';
import '../entities/pos_terminal.dart';
import '../repositories/pos_terminal_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class GetAllTerminals {
  final PosTerminalsRepository repository;

  GetAllTerminals(this.repository);

  Future<Either<Exception, List<PosTerminal>>> call({
    int? storeId,
    bool activeOnly = false,
  }) {
    return repository.getAllTerminals(
      storeId: storeId,
      activeOnly: activeOnly,
    );
  }
}
