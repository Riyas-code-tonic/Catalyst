// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Task _$TaskFromJson(Map<String, dynamic> json) => _Task(
  id: json['id'] as String,
  teamId: json['teamId'] as String,
  title: json['title'] as String,
  description: json['description'] as String?,
  assignedTo:
      (json['assignedTo'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  priority: json['priority'] as String? ?? 'medium',
  status: json['status'] as String? ?? 'not_started',
  deadline: json['deadline'] == null
      ? null
      : DateTime.parse(json['deadline'] as String),
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  createdBy: json['createdBy'] as String,
);

Map<String, dynamic> _$TaskToJson(_Task instance) => <String, dynamic>{
  'id': instance.id,
  'teamId': instance.teamId,
  'title': instance.title,
  'description': instance.description,
  'assignedTo': instance.assignedTo,
  'priority': instance.priority,
  'status': instance.status,
  'deadline': instance.deadline?.toIso8601String(),
  'createdAt': instance.createdAt?.toIso8601String(),
  'createdBy': instance.createdBy,
};
