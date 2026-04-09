// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hackathon_registration.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_HackathonRegistration _$HackathonRegistrationFromJson(
  Map<String, dynamic> json,
) => _HackathonRegistration(
  id: json['id'] as String,
  hackathonId: json['hackathonId'] as String,
  teamId: json['teamId'] as String,
  userId: json['userId'] as String,
  registeredAt: json['registeredAt'] == null
      ? null
      : DateTime.parse(json['registeredAt'] as String),
);

Map<String, dynamic> _$HackathonRegistrationToJson(
  _HackathonRegistration instance,
) => <String, dynamic>{
  'id': instance.id,
  'hackathonId': instance.hackathonId,
  'teamId': instance.teamId,
  'userId': instance.userId,
  'registeredAt': instance.registeredAt?.toIso8601String(),
};
