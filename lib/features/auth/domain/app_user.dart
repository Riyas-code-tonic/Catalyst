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
    String? gender,
    String? experience,       // e.g. 'beginner', 'intermediate', 'expert'
    String? availability,     // e.g. 'weekends', 'full-time', 'evenings'
    String? commitment,       // e.g. 'low', 'medium', 'high'
    List<String>? activeQuests, // e.g. 'win a hackathon'
    @TimestampConverter() DateTime? createdAt,
  }) = _AppUser;

  factory AppUser.fromJson(Map<String, dynamic> json) =>
      _$AppUserFromJson(json);
}