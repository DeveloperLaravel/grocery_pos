import 'package:fpdart/fpdart.dart';
import '../entities/pos_terminal.dart';
import '../repositories/pos_terminal_repository.dart';
import 'package:injectable/injectable.dart';

@lazySingleton
class WatchAllTerminals {
  final PosTerminalsRepository repository;

  WatchAllTerminals(this.repository);

  Stream<Either<Exception, List<PosTerminal>>> call({
    int? storeId,
    bool activeOnly = false,
  }) {
    return repository.watchAllTerminals(
      storeId: storeId,
      activeOnly: activeOnly,
    );
  }
}
