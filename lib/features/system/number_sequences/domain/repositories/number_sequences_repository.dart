
import 'package:fpdart/fpdart.dart';

import '../entities/number_sequence.dart';

abstract interface class NumberSequencesRepository {
  TaskEither<Exception, int> insertSequence(
    NumberSequence sequence,
  );

  TaskEither<Exception, List<NumberSequence>> getAllSequences();

  Stream<List<NumberSequence>> watchAllSequences();

  TaskEither<Exception, NumberSequence?> getByKey(String key);

  TaskEither<Exception, bool> updateSequence(
    NumberSequence sequence,
  );

  TaskEither<Exception, String> generateNextNumber(String key);

  TaskEither<Exception, bool> setActive(int id, bool active);

  TaskEither<Exception, bool> resetSequence(int id);

  TaskEither<Exception, int> deleteSequence(int id);
}