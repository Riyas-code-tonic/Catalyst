import 'package:freezed_annotation/freezed_annotation.dart';

part 'hackathon.freezed.dart';
part 'hackathon.g.dart';

@freezed
abstract class Hackathon with _$Hackathon {
  const factory Hackathon({
    required String id,
    required String title,
    String? description,
    @Default('upcoming') String status, // 'upcoming', 'active', 'past'
    required String createdBy,          // admin userId
    DateTime? startDate,
    DateTime? endDate,
    String? prizePool,
  }) = _Hackathon;

  factory Hackathon.fromJson(Map<String, dynamic> json) =>
      _$HackathonFromJson(json);
}