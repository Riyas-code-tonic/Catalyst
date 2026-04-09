// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_skill.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UserSkill _$UserSkillFromJson(Map<String, dynamic> json) => _UserSkill(
  id: json['id'] as String,
  userId: json['userId'] as String,
  skill: json['skill'] as String,
  rating: (json['rating'] as num).toInt(),
  category: json['category'] as String,
);

Map<String, dynamic> _$UserSkillToJson(_UserSkill instance) =>
    <String, dynamic>{
      'id': instance.id,
      'userId': instance.userId,
      'skill': instance.skill,
      'rating': instance.rating,
      'category': instance.category,
    };
