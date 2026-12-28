import 'package:fpdart/fpdart.dart';
import 'package:injectable/injectable.dart';

import '../../domain/entities/number_sequence.dart';
import '../../domain/repositories/number_sequences_repository.dart';
import '../datasources/number_sequences_local_datasource.dart';
import '../models/number_sequence_model.dart';
import '../mappers/number_sequence_mapper.dart';

@LazySingleton(as: NumberSequencesRepository)
class NumberSequencesRepositoryImpl implements NumberSequencesRepository {
  final NumberSequencesLocalDataSource local;

  NumberSequencesRepositoryImpl(this.local);

  NumberSequenceModel _toModel(NumberSequence e) {
    return NumberSequenceModel(
      id: e.id,
      sequenceKey: e.sequenceKey,
      name: e.name,
      prefix: e.prefix,
      suffix: e.suffix,
      currentValue: e.currentValue,
      paddingLength: e.paddingLength,
      startValue: e.startValue,
      incrementBy: e.incrementBy,
      isActive: e.isActive,
      lastGeneratedAt: e.lastGeneratedAt,
      createdAt: e.createdAt,
      updatedAt: e.updatedAt,
    );
  }

  @override
  TaskEither<Exception, int> insertSequence(NumberSequence sequence) {
    return TaskEither.tryCatch(
      () => local.insertSequence(_toModel(sequence)),
      (e, s) => Exception(e.toString()),
    );
  }

  @override
  TaskEither<Exception, List<NumberSequence>> getAllSequences() {
    return TaskEither.tryCatch(
      local.getAllSequences,
      (e, s) => Exception(e.toString()),
    ).map((items) => items.map((e) => e.toEntity()).toList());
  }

  @override
  Stream<List<NumberSequence>> watchAllSequences() {
    return local.watchAllSequences().map(
          (items) => items.map((e) => e.toEntity()).toList(),
        );
  }

  @override
  TaskEither<Exception, NumberSequence?> getByKey(String key) {
    return TaskEither.tryCatch(
      () => local.getByKey(key),
      (e, s) => Exception(e.toString()),
    ).map((item) => item?.toEntity());
  }

  @override
  TaskEither<Exception, bool> updateSequence(NumberSequence sequence) {
    return TaskEither.tryCatch(
      () => local.updateSequence(_toModel(sequence)),
      (e, s) => Exception(e.toString()),
    );
  }

  @override
  TaskEither<Exception, String> generateNextNumber(String key) {
    return TaskEither.tryCatch(
      () => local.generateNextNumber(key),
      (e, s) => Exception(e.toString()),
    );
  }

  @override
  TaskEither<Exception, bool> setActive(int id, bool active) {
    return TaskEither.tryCatch(
      () => local.setActive(id, active),
      (e, s) => Exception(e.toString()),
    );
  }

  @override
  TaskEither<Exception, bool> resetSequence(int id) {
    return TaskEither.tryCatch(
      () => local.resetSequence(id),
      (e, s) => Exception(e.toString()),
    );
  }

  @override
  TaskEither<Exception, int> deleteSequence(int id) {
    return TaskEither.tryCatch(
      () => local.deleteSequence(id),
      (e, s) => Exception(e.toString()),
    );
  }
}
