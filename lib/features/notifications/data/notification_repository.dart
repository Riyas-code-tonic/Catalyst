import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/firebase_providers.dart';
import '../domain/notification_model.dart';

class NotificationRepository {
  NotificationRepository(this._firestore);
  final FirebaseFirestore _firestore;

  Stream<List<NotificationModel>> watchUserNotifications(String userId) {
    return _firestore
        .collection('notifications')
        .where('userId', isEqualTo: userId)
        .snapshots()
        .map((snapshot) {
      final list = snapshot.docs.map((doc) {
        final data = doc.data();
        data['id'] = doc.id;
        // Handle Firestore Timestamps
        if (data['createdAt'] is Timestamp) {
          data['createdAt'] = (data['createdAt'] as Timestamp).toDate().toIso8601String();
        }
        return NotificationModel.fromJson(data);
      }).toList();
      
      // Sort in memory to avoid indexing issues
      list.sort((a, b) => (b.createdAt ?? DateTime.now()).compareTo(a.createdAt ?? DateTime.now()));
      return list;
    });
  }

  Future<void> markAsRead(String notificationId) async {
    await _firestore
        .collection('notifications')
        .doc(notificationId)
        .update({'isRead': true});
  }

  Future<void> markAllAsRead(String userId) async {
    final snapshot = await _firestore
        .collection('notifications')
        .where('userId', isEqualTo: userId)
        .where('isRead', isEqualTo: false)
        .get();

    final batch = _firestore.batch();
    for (final doc in snapshot.docs) {
      batch.update(doc.reference, {'isRead': true});
    }
    await batch.commit();
  }

  Future<void> createNotification({
    required String userId,
    required String type,
    required String title,
    required String body,
    String? refId,
  }) async {
    final doc = _firestore.collection('notifications').doc();
    final model = NotificationModel(
      id: doc.id,
      userId: userId,
      type: type,
      title: title,
      body: body,
      isRead: false,
      refId: refId,
      createdAt: DateTime.now(),
    );

    final data = model.toJson();
    data['createdAt'] = FieldValue.serverTimestamp();
    await doc.set(data);
  }
}

final notificationRepositoryProvider = Provider<NotificationRepository>((ref) {
  return NotificationRepository(ref.watch(firestoreProvider));
});
