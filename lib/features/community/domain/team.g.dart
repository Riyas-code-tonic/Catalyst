// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'team.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Team _$TeamFromJson(Map<String, dynamic> json) => _Team(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String?,
  teamIdea: json['teamIdea'] as String?,
  joinCode: json['joinCode'] as String,
  leaderId: json['leaderId'] as String,
  createdBy: json['createdBy'] as String,
  hackathonId: json['hackathonId'] as String?,
  status: json['status'] as String? ?? 'active',
  roleRequirements:
      (json['roleRequirements'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ) ??
      const {},
  idealTeamComposition:
      (json['idealTeamComposition'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ) ??
      const {},
  rolePriorities:
      (json['rolePriorities'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ) ??
      const {},
  currentComposition:
      (json['currentComposition'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, (e as num).toInt()),
      ) ??
      const {},
  commitment: json['commitment'] as String? ?? 'moderate',
  timePreference: json['timePreference'] as String? ?? 'day',
  experiencePreference:
      json['experiencePreference'] as String? ?? 'intermediate',
  createdAt: const TimestampConverter().fromJson(json['createdAt']),
);

Map<String, dynamic> _$TeamToJson(_Team instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'teamIdea': instance.teamIdea,
  'joinCode': instance.joinCode,
  'leaderId': instance.leaderId,
  'createdBy': instance.createdBy,
  'hackathonId': instance.hackathonId,
  'status': instance.status,
  'roleRequirements': instance.roleRequirements,
  'idealTeamComposition': instance.idealTeamComposition,
  'rolePriorities': instance.rolePriorities,
  'currentComposition': instance.currentComposition,
  'commitment': instance.commitment,
  'timePreference': instance.timePreference,
  'experiencePreference': instance.experiencePreference,
  'createdAt': const TimestampConverter().toJson(instance.createdAt),
};
