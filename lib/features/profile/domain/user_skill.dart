import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_skill.freezed.dart';
part 'user_skill.g.dart';

@freezed
abstract class UserSkill with _$UserSkill {
  const factory UserSkill({
    required String id,
    required String userId,
    required String skill,
    required int rating,        // 1–5
    required String category,   // e.g. 'frontend', 'backend', 'design', 'ml'
  }) = _UserSkill;

  factory UserSkill.fromJson(Map<String, dynamic> json) =>
      _$UserSkillFromJson(json);
}