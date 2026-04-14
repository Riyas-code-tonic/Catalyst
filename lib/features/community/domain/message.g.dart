// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Message _$MessageFromJson(Map<String, dynamic> json) => _Message(
  id: json['id'] as String,
  teamId: json['teamId'] as String,
  senderId: json['senderId'] as String,
  senderName: json['senderName'] as String?,
  senderPhotoUrl: json['senderPhotoUrl'] as String?,
  text: json['text'] as String,
  type: json['type'] as String? ?? 'text',
  sentAt: const TimestampConverter().fromJson(json['sentAt']),
);

Map<String, dynamic> _$MessageToJson(_Message instance) => <String, dynamic>{
  'id': instance.id,
  'teamId': instance.teamId,
  'senderId': instance.senderId,
  'senderName': instance.senderName,
  'senderPhotoUrl': instance.senderPhotoUrl,
  'text': instance.text,
  'type': instance.type,
  'sentAt': const TimestampConverter().toJson(instance.sentAt),
};
