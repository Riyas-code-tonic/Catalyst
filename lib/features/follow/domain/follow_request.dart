import 'package:cloud_firestore/cloud_firestore.dart';

/// Status values for a follow relationship.
enum FollowStatus { none, pending, following }

/// A single follow request document stored in `followRequests/{id}`.
class FollowRequest {
  const FollowRequest({
    required this.id,
    required this.fromUid,
    required this.toUid,
    required this.fromName,
    this.fromPhotoUrl,
    required this.status,
    this.createdAt,
  });

  final String id;
  final String fromUid;
  final String toUid;
  final String fromName;
  final String? fromPhotoUrl;
  final String status; // 'pending'
  final DateTime? createdAt;

  factory FollowRequest.fromJson(Map<String, dynamic> json) {
    DateTime? createdAt;
    final raw = json['createdAt'];
    if (raw is Timestamp) {
      createdAt = raw.toDate();
    } else if (raw is String) {
      createdAt = DateTime.tryParse(raw);
    }

    return FollowRequest(
      id: json['id'] as String? ?? '',
      fromUid: json['fromUid'] as String? ?? '',
      toUid: json['toUid'] as String? ?? '',
      fromName: json['fromName'] as String? ?? 'Unknown',
      fromPhotoUrl: json['fromPhotoUrl'] as String?,
      status: json['status'] as String? ?? 'pending',
      createdAt: createdAt,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'fromUid': fromUid,
        'toUid': toUid,
        'fromName': fromName,
        'fromPhotoUrl': fromPhotoUrl,
        'status': status,
        'createdAt': createdAt?.toIso8601String(),
      };
}
