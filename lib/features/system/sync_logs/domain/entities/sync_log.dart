
import 'package:freezed_annotation/freezed_annotation.dart';

part 'sync_log.freezed.dart';

@freezed
abstract class SyncLog with _$SyncLog {
  const factory SyncLog({
    required int id,
    int? queueId,
    String? entityType,
    String? entityId,
    String? operation,
    required String status,
    int? durationMs,
    int? httpStatusCode,
    String? message,
    String? errorDetails,
    String? responseData,
    String? deviceUuid,
    required DateTime createdAt,
  }) = _SyncLog;
}