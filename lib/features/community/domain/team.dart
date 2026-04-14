import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/utils/timestamp_converter.dart';

part 'team.freezed.dart';
part 'team.g.dart';

@freezed
abstract class Team with _$Team {
  const factory Team({
    required String id,
    required String name,
    String? description,
    String? teamIdea,
    required String joinCode,
    required String leaderId,
    required String createdBy,
    String? hackathonId,
    @Default('active') String status, // 'active', 'completed', 'disbanded'

    // Requirements (Key: Role name, Value: Count needed)
    @Default({}) Map<String, int> roleRequirements,

    // Target strength for each role (Key: Role, Value: Target total strength 0-10)
    @Default({}) Map<String, int> idealTeamComposition,

    // Priority for each role (Key: Role, Value: priority 1-5)
    @Default({}) Map<String, int> rolePriorities,

    // Current counts (e.g. {"frontend": 1, "backend": 0})
    @Default({}) Map<String, int> currentComposition,

    // Preferences
    @Default('moderate') String commitment, // low, moderate, hardcore
    @Default('day') String timePreference, // morning, day, night
    @Default('intermediate') String experiencePreference, // beginner, intermediate, advanced

    @TimestampConverter() DateTime? createdAt,
  }) = _Team;

  factory Team.fromJson(Map<String, dynamic> json) => _$TeamFromJson(json);
}