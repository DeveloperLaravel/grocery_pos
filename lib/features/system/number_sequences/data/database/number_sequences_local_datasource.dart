

import '../models/number_sequence_model.dart';

abstract interface class NumberSequencesLocalDataSource {
  Future<int> insertSequence(NumberSequenceModel model);

  Future<List<NumberSequenceModel>> getAllSequences();

  Stream<List<NumberSequenceModel>> watchAllSequences();

  Future<NumberSequenceModel?> getByKey(String key);

  Future<bool> updateSequence(NumberSequenceModel model);

  Future<String> generateNextNumber(String key);

  Future<bool> setActive(int id, bool active);

  Future<bool> resetSequence(int id);

  Future<int> deleteSequence(int id);
}