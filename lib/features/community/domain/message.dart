import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../core/utils/timestamp_converter.dart';

part 'message.freezed.dart';
part 'message.g.dart';

@freezed
abstract class Message with _$Message {
  const factory Message({
    required String id,
    required String teamId,
    required String senderId,
    String? senderName,
    String? senderPhotoUrl,
    required String text,
    @Default('text') String type,   // 'text', 'system', 'image'
    @TimestampConverter() DateTime? sentAt,
  }) = _Message;

  factory Message.fromJson(Map<String, dynamic> json) =>
      _$MessageFromJson(json);
}