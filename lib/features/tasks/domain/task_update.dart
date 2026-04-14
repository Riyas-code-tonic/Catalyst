import 'package:freezed_annotation/freezed_annotation.dart';

part 'task_update.freezed.dart';
part 'task_update.g.dart';

@freezed
abstract class TaskUpdate with _$TaskUpdate {
  const factory TaskUpdate({
    required String id,
    required String taskId,
    required String userId,
    required String oldStatus,
    required String newStatus,
    DateTime? updatedAt,
  }) = _TaskUpdate;

  factory TaskUpdate.fromJson(Map<String, dynamic> json) =>
      _$TaskUpdateFromJson(json);
}