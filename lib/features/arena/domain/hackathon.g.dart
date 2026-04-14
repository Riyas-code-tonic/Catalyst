// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'hackathon.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Hackathon _$HackathonFromJson(Map<String, dynamic> json) => _Hackathon(
  id: json['id'] as String,
  title: json['title'] as String,
  description: json['description'] as String?,
  status: json['status'] as String? ?? 'upcoming',
  createdBy: json['createdBy'] as String? ?? 'admin',
  organizerName: json['organizerName'] as String?,
  mode: json['mode'] as String? ?? 'Online',
  registrationStartDate: const TimestampConverter().fromJson(
    json['registrationStartDate'],
  ),
  registrationEndDate: const TimestampConverter().fromJson(
    json['registrationEndDate'],
  ),
  startDate: const TimestampConverter().fromJson(json['startDate']),
  endDate: const TimestampConverter().fromJson(json['endDate']),
  minTeamSize: (json['minTeamSize'] as num?)?.toInt() ?? 1,
  maxTeamSize: (json['maxTeamSize'] as num?)?.toInt() ?? 5,
  allowedRoles:
      (json['allowedRoles'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  location: json['location'] as String?,
  prizePool: json['prizePool'] as String?,
  difficulty: json['difficulty'] as String?,
  tags:
      (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  registrationLink: json['registrationLink'] as String?,
  websiteLink: json['websiteLink'] as String?,
  discordLink: json['discordLink'] as String?,
  bannerUrl: json['bannerUrl'] as String?,
  logoUrl: json['logoUrl'] as String?,
  registeredTeamIds:
      (json['registeredTeamIds'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  results: json['results'] as String?,
  createdAt: const TimestampConverter().fromJson(json['createdAt']),
);

Map<String, dynamic> _$HackathonToJson(_Hackathon instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'status': instance.status,
      'createdBy': instance.createdBy,
      'organizerName': instance.organizerName,
      'mode': instance.mode,
      'registrationStartDate': const TimestampConverter().toJson(
        instance.registrationStartDate,
      ),
      'registrationEndDate': const TimestampConverter().toJson(
        instance.registrationEndDate,
      ),
      'startDate': const TimestampConverter().toJson(instance.startDate),
      'endDate': const TimestampConverter().toJson(instance.endDate),
      'minTeamSize': instance.minTeamSize,
      'maxTeamSize': instance.maxTeamSize,
      'allowedRoles': instance.allowedRoles,
      'location': instance.location,
      'prizePool': instance.prizePool,
      'difficulty': instance.difficulty,
      'tags': instance.tags,
      'registrationLink': instance.registrationLink,
      'websiteLink': instance.websiteLink,
      'discordLink': instance.discordLink,
      'bannerUrl': instance.bannerUrl,
      'logoUrl': instance.logoUrl,
      'registeredTeamIds': instance.registeredTeamIds,
      'results': instance.results,
      'createdAt': const TimestampConverter().toJson(instance.createdAt),
    };
