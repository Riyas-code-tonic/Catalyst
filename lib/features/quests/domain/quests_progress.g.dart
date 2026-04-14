// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quests_progress.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_QuestProgress _$QuestProgressFromJson(Map<String, dynamic> json) =>
    _QuestProgress(
      id: json['id'] as String,
      userId: json['userId'] as String,
      questId: json['questId'] as String,
      status: json['status'] as String? ?? 'not_started',
      xpEarned: (json['xpEarned'] as num?)?.toInt() ?? 0,
      completedAt: json['completedAt'] == null
          ? null
          : DateTime.parse(json['completedAt'] as String),
    );

Map<String, dynamic> _$QuestProgressToJson(_QuestProgress instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'questId': instance.questId,
      'status': instance.status,
      'xpEarned': instance.xpEarned,
      'completedAt': instance.completedAt?.toIso8601String(),
    };
