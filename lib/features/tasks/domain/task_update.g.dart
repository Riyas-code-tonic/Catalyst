// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_update.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TaskUpdate _$TaskUpdateFromJson(Map<String, dynamic> json) => _TaskUpdate(
  id: json['id'] as String,
  taskId: json['taskId'] as String,
  userId: json['userId'] as String,
  oldStatus: json['oldStatus'] as String,
  newStatus: json['newStatus'] as String,
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$TaskUpdateToJson(_TaskUpdate instance) =>
    <String, dynamic>{
      'id': instance.id,
      'taskId': instance.taskId,
      'userId': instance.userId,
      'oldStatus': instance.oldStatus,
      'newStatus': instance.newStatus,
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
