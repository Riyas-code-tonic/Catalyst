// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Message _$MessageFromJson(Map<String, dynamic> json) => _Message(
  id: json['id'] as String,
  teamId: json['teamId'] as String,
  senderId: json['senderId'] as String,
  text: json['text'] as String,
  type: json['type'] as String? ?? 'text',
  sentAt: json['sentAt'] == null
      ? null
      : DateTime.parse(json['sentAt'] as String),
);

Map<String, dynamic> _$MessageToJson(_Message instance) => <String, dynamic>{
  'id': instance.id,
  'teamId': instance.teamId,
  'senderId': instance.senderId,
  'text': instance.text,
  'type': instance.type,
  'sentAt': instance.sentAt?.toIso8601String(),
};
