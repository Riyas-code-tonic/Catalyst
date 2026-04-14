import 'package:freezed_annotation/freezed_annotation.dart';

part 'task.freezed.dart';
part 'task.g.dart';

@freezed
abstract class Task with _$Task {
  const factory Task({
    required String id,
    required String teamId,
    required String title,
    String? description,
    @Default([]) List<String> assignedTo,  // list of userIds
    @Default('medium') String priority,    // 'low', 'medium', 'high'
    @Default('not_started') String status, // 'not_started', 'in_progress', 'completed'
    DateTime? deadline,
    DateTime? createdAt,
    required String createdBy,
  }) = _Task;

  factory Task.fromJson(Map<String, dynamic> json) =>
      _$TaskFromJson(json);
}