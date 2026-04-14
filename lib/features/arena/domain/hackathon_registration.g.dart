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
  registeredAt: const TimestampConverter().fromJson(json['registeredAt']),
);

Map<String, dynamic> _$HackathonRegistrationToJson(
  _HackathonRegistration instance,
) => <String, dynamic>{
  'id': instance.id,
  'hackathonId': instance.hackathonId,
  'teamId': instance.teamId,
  'userId': instance.userId,
  'registeredAt': const TimestampConverter().toJson(instance.registeredAt),
};
