import 'package:drift/drift.dart';
import 'package:injectable/injectable.dart';

import '../../../../../core/database/app_database.dart';
import '../../../../../core/database/daos/system/number_sequences_dao.dart';
import '../mappers/number_sequence_mapper.dart';
import '../models/number_sequence_model.dart';
import 'number_sequences_local_datasource.dart';

@LazySingleton(as: NumberSequencesLocalDataSource)
class NumberSequencesLocalDataSourceImpl
    implements NumberSequencesLocalDataSource {
  final NumberSequencesDao dao;

  NumberSequencesLocalDataSourceImpl(this.dao);

  @override
  Future<int> insertSequence(NumberSequenceModel model) {
    return dao.insertSequence(
      NumberSequencesCompanion.insert(
        sequenceKey: model.sequenceKey,
        name: model.name,
        prefix: Value(model.prefix),
        suffix: Value(model.suffix),
        currentValue: Value(model.currentValue),
        paddingLength: Value(model.paddingLength),
        startValue: Value(model.startValue),
        incrementBy: Value(model.incrementBy),
        isActive: Value(model.isActive),
      ),
    );
  }

  @override
  Future<List<NumberSequenceModel>> getAllSequences() async {
    final items = await dao.getAllSequences();
    return items.map((e) => e.toModel()).toList();
  }

  @override
  Stream<List<NumberSequenceModel>> watchAllSequences() {
    return dao.watchAllSequences().map(
          (items) => items.map((e) => e.toModel()).toList(),
        );
  }

  @override
  Future<NumberSequenceModel?> getByKey(String key) async {
    final item = await dao.getByKey(key);
    return item?.toModel();
  }

  @override
  Future<bool> updateSequence(NumberSequenceModel model) {
    return dao.updateSequence(
      NumberSequenceDb(
        id: model.id,
        sequenceKey: model.sequenceKey,
        name: model.name,
        prefix: model.prefix,
        suffix: model.suffix,
        currentValue: model.currentValue,
        paddingLength: model.paddingLength,
        startValue: model.startValue,
        incrementBy: model.incrementBy,
        isActive: model.isActive,
        lastGeneratedAt: model.lastGeneratedAt,
        createdAt: model.createdAt,
        updatedAt: model.updatedAt,
      ),
    );
  }

  @override
  Future<String> generateNextNumber(String key) {
    return dao.generateNextNumber(key);
  }

  @override
  Future<bool> setActive(int id, bool active) {
    return dao.setActive(id, active);
  }

  @override
  Future<bool> resetSequence(int id) {
    return dao.resetSequence(id);
  }

  @override
  Future<int> deleteSequence(int id) {
    return dao.deleteSequence(id);
  }
}
