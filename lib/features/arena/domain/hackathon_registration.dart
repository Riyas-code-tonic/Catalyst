import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/utils/timestamp_converter.dart';

part 'hackathon_registration.freezed.dart';
part 'hackathon_registration.g.dart';

@freezed
abstract class HackathonRegistration with _$HackathonRegistration {
  const factory HackathonRegistration({
    required String id,
    required String hackathonId,
    required String teamId,
    required String userId,
    @TimestampConverter() DateTime? registeredAt,
  }) = _HackathonRegistration;

  factory HackathonRegistration.fromJson(Map<String, dynamic> json) =>
      _$HackathonRegistrationFromJson(json);
}