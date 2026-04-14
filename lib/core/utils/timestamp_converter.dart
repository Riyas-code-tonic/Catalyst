import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';

class TimestampConverter implements JsonConverter<DateTime?, Object?> {
  const TimestampConverter();

  @override
  DateTime? fromJson(Object? json) {
    if (json == null) return null;
    if (json is Timestamp) return json.toDate();
    if (json is String && json.isNotEmpty) return DateTime.tryParse(json);
    return null;
  }

  @override
  Object? toJson(DateTime? date) => date?.toIso8601String();
}
