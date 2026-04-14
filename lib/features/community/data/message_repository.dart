import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../core/providers/firebase_providers.dart';
import '../domain/message.dart';

class MessageRepository {
  MessageRepository(this._firestore);

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _messagesRef =>
      _firestore.collection('messages');

  /// Stream messages for a team, ordered by sentAt ascending.
  Stream<List<Message>> streamMessages(String teamId) {
    return _messagesRef
        .where('teamId', isEqualTo: teamId)
        .orderBy('sentAt', descending: false)
        .snapshots()
        .map((snap) =>
            snap.docs.map((d) => Message.fromJson(d.data())).toList());
  }

  /// Send a text message.
  Future<void> sendMessage({
    required String teamId,
    required String senderId,
    required String text,
  }) async {
    final id = const Uuid().v4();
    final message = Message(
      id: id,
      teamId: teamId,
      senderId: senderId,
      text: text,
      type: 'text',
      sentAt: DateTime.now(),
    );
    await _messagesRef.doc(id).set(message.toJson());
  }

  /// Send a system message (e.g., "John joined the team").
  Future<void> sendSystemMessage({
    required String teamId,
    required String text,
  }) async {
    final id = const Uuid().v4();
    final message = Message(
      id: id,
      teamId: teamId,
      senderId: 'system',
      text: text,
      type: 'system',
      sentAt: DateTime.now(),
    );
    await _messagesRef.doc(id).set(message.toJson());
  }
}

// ── Riverpod Providers ────────────────────────────────────────────

final messageRepositoryProvider = Provider<MessageRepository>((ref) {
  return MessageRepository(ref.watch(firestoreProvider));
});

/// Real-time message stream for a specific team.
final messagesStreamProvider =
    StreamProvider.family<List<Message>, String>((ref, teamId) {
  return ref.watch(messageRepositoryProvider).streamMessages(teamId);
});
