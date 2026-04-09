// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'team.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Team _$TeamFromJson(Map<String, dynamic> json) => _Team(
  id: json['id'] as String,
  name: json['name'] as String,
  description: json['description'] as String?,
  joinCode: json['joinCode'] as String,
  leaderId: json['leaderId'] as String,
  hackathonId: json['hackathonId'] as String?,
  status: json['status'] as String? ?? 'active',
  roleSlots:
      (json['roleSlots'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  maxSize: (json['maxSize'] as num?)?.toInt() ?? 5,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$TeamToJson(_Team instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'description': instance.description,
  'joinCode': instance.joinCode,
  'leaderId': instance.leaderId,
  'hackathonId': instance.hackathonId,
  'status': instance.status,
  'roleSlots': instance.roleSlots,
  'maxSize': instance.maxSize,
  'createdAt': instance.createdAt?.toIso8601String(),
};
