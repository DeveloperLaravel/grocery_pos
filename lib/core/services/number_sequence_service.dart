import 'package:injectable/injectable.dart';
import '../database/daos/system/number_sequences_dao.dart';

@lazySingleton
class NumberSequenceService {
  final NumberSequencesDao sequences;
  NumberSequenceService(this.sequences);
  Future<String> next(String key) {
    if (key.trim().isEmpty) throw ArgumentError.value(key);
    return sequences.generateNextNumber(key.trim());
  }
}
