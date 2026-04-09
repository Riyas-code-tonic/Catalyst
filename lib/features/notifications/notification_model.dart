// lib/features/notifications/domain/notification_model.dart

import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_model.freezed.dart';
part 'notification_model.g.dart';

@freezed
class NotificationModel with _$NotificationModel {
  const factory NotificationModel({
    required String id,
    required String userId,
    required String type,   // 'task_assigned', 'deadline', 'team_invite', etc.
    required String title,
    required String body,
    @Default(false) bool isRead,
    String? refId,          // the ID of the related doc (taskId, teamId, etc.)
    DateTime? createdAt,
  }) = _NotificationModel;

  factory NotificationModel.fromJson(Map<String, dynamic> json) =>
      _$NotificationModelFromJson(json);
}