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
    required String joinCode,
    required String leaderId,
    String? hackathonId,
    @Default('active') String status,   // 'active', 'completed', 'disbanded'
    @Default([]) List<String> roleSlots, // e.g. ['frontend dev', 'designer']
    @Default(5) int maxSize,
    @TimestampConverter() DateTime? createdAt,
  }) = _Team;

  factory Team.fromJson(Map<String, dynamic> json) =>
      _$TeamFromJson(json);
}