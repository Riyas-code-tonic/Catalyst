// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_user.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppUser _$AppUserFromJson(Map<String, dynamic> json) => _AppUser(
  uid: json['uid'] as String,
  email: json['email'] as String,
  displayName: json['displayName'] as String?,
  photoUrl: json['photoUrl'] as String?,
  isOnboarded: json['isOnboarded'] as bool? ?? false,
  isAdmin: json['isAdmin'] as bool? ?? false,
  bio: json['bio'] as String?,
  college: json['college'] as String?,
  github: json['github'] as String?,
  rolePrimary: json['rolePrimary'] as String?,
  tags:
      (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  gender: json['gender'] as String?,
  status: json['status'] as String?,
  experience: json['experience'] as String?,
  availability: json['availability'] as String?,
  commitment: json['commitment'] as String?,
  activeQuests:
      (json['activeQuests'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  createdAt: const TimestampConverter().fromJson(json['createdAt']),
);

Map<String, dynamic> _$AppUserToJson(_AppUser instance) => <String, dynamic>{
  'uid': instance.uid,
  'email': instance.email,
  'displayName': instance.displayName,
  'photoUrl': instance.photoUrl,
  'isOnboarded': instance.isOnboarded,
  'isAdmin': instance.isAdmin,
  'bio': instance.bio,
  'college': instance.college,
  'github': instance.github,
  'rolePrimary': instance.rolePrimary,
  'tags': instance.tags,
  'gender': instance.gender,
  'status': instance.status,
  'experience': instance.experience,
  'availability': instance.availability,
  'commitment': instance.commitment,
  'activeQuests': instance.activeQuests,
  'createdAt': const TimestampConverter().toJson(instance.createdAt),
};
