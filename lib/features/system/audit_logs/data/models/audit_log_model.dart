
import 'package:freezed_annotation/freezed_annotation.dart';

part 'audit_log_model.freezed.dart';

@freezed
abstract class AuditLogModel with _$AuditLogModel {
  const factory AuditLogModel({
    required int id,
    required String action,
    required String entityType,
    String? entityId,
    String? entityDisplayName,
    String? userId,
    String? userName,
    String? deviceUuid,
    String? description,
    Map<String, dynamic>? oldValues,
    Map<String, dynamic>? newValues,
    Map<String, dynamic>? metadata,
    String? ipAddress,
    required DateTime createdAt,
  }) = _AuditLogModel;
}