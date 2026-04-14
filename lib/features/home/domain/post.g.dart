// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'post.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Post _$PostFromJson(Map<String, dynamic> json) => _Post(
  id: json['id'] as String,
  authorId: json['authorId'] as String,
  authorName: json['authorName'] as String?,
  authorPhotoUrl: json['authorPhotoUrl'] as String?,
  title: json['title'] as String?,
  content: json['content'] as String,
  type: json['type'] as String?,
  bannerUrl: json['bannerUrl'] as String?,
  registrationLink: json['registrationLink'] as String?,
  deadline: json['deadline'] == null
      ? null
      : DateTime.parse(json['deadline'] as String),
  location: json['location'] as String?,
  tags:
      (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
);

Map<String, dynamic> _$PostToJson(_Post instance) => <String, dynamic>{
  'id': instance.id,
  'authorId': instance.authorId,
  'authorName': instance.authorName,
  'authorPhotoUrl': instance.authorPhotoUrl,
  'title': instance.title,
  'content': instance.content,
  'type': instance.type,
  'bannerUrl': instance.bannerUrl,
  'registrationLink': instance.registrationLink,
  'deadline': instance.deadline?.toIso8601String(),
  'location': instance.location,
  'tags': instance.tags,
  'createdAt': instance.createdAt?.toIso8601String(),
};
