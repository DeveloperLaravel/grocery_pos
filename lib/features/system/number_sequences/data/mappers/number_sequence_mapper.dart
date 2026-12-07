
import '../../../../../core/database/app_database.dart';
import '../../domain/entities/number_sequence.dart';
import '../models/number_sequence_model.dart';

extension NumberSequenceDbMapper on NumberSequenceDb {
  NumberSequenceModel toModel() {
    return NumberSequenceModel(
      id: id,
      sequenceKey: sequenceKey,
      name: name,
      prefix: prefix,
      suffix: suffix,
      currentValue: currentValue,
      paddingLength: paddingLength,
      startValue: startValue,
      incrementBy: incrementBy,
      isActive: isActive,
      lastGeneratedAt: lastGeneratedAt,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}

extension NumberSequenceModelMapper on NumberSequenceModel {
  NumberSequence toEntity() {
    return NumberSequence(
      id: id,
      sequenceKey: sequenceKey,
      name: name,
      prefix: prefix,
      suffix: suffix,
      currentValue: currentValue,
      paddingLength: paddingLength,
      startValue: startValue,
      incrementBy: incrementBy,
      isActive: isActive,
      lastGeneratedAt: lastGeneratedAt,
      createdAt: createdAt,
      updatedAt: updatedAt,
    );
  }
}