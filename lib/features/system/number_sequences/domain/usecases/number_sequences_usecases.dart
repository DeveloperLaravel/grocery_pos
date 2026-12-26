import 'package:injectable/injectable.dart';
import '../repositories/number_sequences_repository.dart';

@injectable
class GenerateSequenceNumber {
  final NumberSequencesRepository repository;
  GenerateSequenceNumber(this.repository);

  Future<String> call(String key) async {
    if (key.trim().isEmpty) throw ArgumentError('مفتاح التسلسل مطلوب');
    final result = await repository.generateNextNumber(key.trim()).run();
    return result.getOrElse((e) => throw e);
  }
}
