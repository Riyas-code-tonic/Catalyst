import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/utils/timestamp_converter.dart';

part 'app_user.freezed.dart';
part 'app_user.g.dart';

@freezed
abstract class AppUser with _$AppUser {
  const factory AppUser({
    required String uid,
    required String email,
    String? displayName,
    String? photoUrl,
    @Default(false) bool isOnboarded,
    @Default(false) bool isAdmin,
    String? bio,
    String? college,
    String? github,
    String? rolePrimary,      // e.g. 'Designer', 'Developer'
    @Default([]) List<String> tags, // e.g. ['ML Enthusiast', 'Python']
    String? gender,
    String? status,           // e.g. 'Active', 'Not Active'
    String? experience,       // e.g. 'beginner', 'intermediate', 'expert'
    String? availability,     // e.g. 'morning', 'day', 'night'
    String? commitment,       // e.g. 'low', 'moderate', 'hardcore'
    @Default([]) List<String> activeQuests,
    @TimestampConverter() DateTime? createdAt,
  }) = _AppUser;

  factory AppUser.fromJson(Map<String, dynamic> json) =>
      _$AppUserFromJson(json);
}