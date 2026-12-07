
import 'dart:convert';

import '../../../../../core/database/app_database.dart';
import '../../domain/entities/audit_log.dart';
import '../models/audit_log_model.dart';

Map<String, dynamic>? _decodeJson(String? value) {
  if (value == null || value.isEmpty) return null;

  final decoded = jsonDecode(value);

  if (decoded is! Map) {
    throw const FormatException(
      'Expected JSON object in audit log',
    );
  }

  return Map<String, dynamic>.from(decoded);
}

extension AuditLogDbMapper on AuditLogDb {
  AuditLogModel toModel() {
    return AuditLogModel(
      id: id,
      action: action,
      entityType: entityType,
      entityId: entityId,
      entityDisplayName: entityDisplayName,
      userId: userId,
      userName: userName,
      deviceUuid: deviceUuid,
      description: description,
      oldValues: _decodeJson(oldValues),
      newValues: _decodeJson(newValues),
      metadata: _decodeJson(metadata),
      ipAddress: ipAddress,
      createdAt: createdAt,
    );
  }
}

extension AuditLogModelMapper on AuditLogModel {
  AuditLog toEntity() {
    return AuditLog(
      id: id,
      action: action,
      entityType: entityType,
      entityId: entityId,
      entityDisplayName: entityDisplayName,
      userId: userId,
      userName: userName,
      deviceUuid: deviceUuid,
      description: description,
      oldValues: oldValues,
      newValues: newValues,
      metadata: metadata,
      ipAddress: ipAddress,
      createdAt: createdAt,
    );
  }
}