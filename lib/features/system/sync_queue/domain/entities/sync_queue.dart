
import 'package:freezed_annotation/freezed_annotation.dart';

part 'sync_queue.freezed.dart';

@freezed
abstract  class SyncQueue with _$SyncQueue {
  const factory SyncQueue({
    required int id,
    required String entityType,
    required String entityId,
    required String operation,
    required Map<String, dynamic> payload,
    required String status,
    String? deviceUuid,
    required int priority,
    required int attempts,
    required int maxAttempts,
    String? lastError,
    DateTime? nextRetryAt,
    DateTime? syncedAt,
    required DateTime createdAt,
    required DateTime updatedAt,
  }) = _SyncQueue;
}
