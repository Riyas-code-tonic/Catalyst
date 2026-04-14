import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/utils/timestamp_converter.dart';

part 'hackathon.freezed.dart';
part 'hackathon.g.dart';

@freezed
abstract class Hackathon with _$Hackathon {
  const factory Hackathon({
    required String id,
    required String title,
    String? description,
    @Default('upcoming') String status, // 'upcoming', 'active', 'past'
    @Default('admin') String createdBy,          // admin userId
    
    // Basic Info
    String? organizerName,
    @Default('Online') String mode,
    
    // Timeline
    @TimestampConverter() DateTime? registrationStartDate,
    @TimestampConverter() DateTime? registrationEndDate,
    @TimestampConverter() DateTime? startDate,
    @TimestampConverter() DateTime? endDate,
    
    // Team Rules
    @Default(1) int minTeamSize,
    @Default(5) int maxTeamSize,
    @Default([]) List<String> allowedRoles,
    
    // Details & Metadata
    String? location,
    String? prizePool,
    String? difficulty,
    @Default([]) List<String> tags,
    
    // Links & Resources
    String? registrationLink,
    String? websiteLink,
    String? discordLink,
    
    // Media
    String? bannerUrl,
    String? logoUrl,
    
    @Default([]) List<String> registeredTeamIds,
    String? results,
    @TimestampConverter() DateTime? createdAt,
  }) = _Hackathon;

  factory Hackathon.fromJson(Map<String, dynamic> json) => _$HackathonFromJson(json);
}