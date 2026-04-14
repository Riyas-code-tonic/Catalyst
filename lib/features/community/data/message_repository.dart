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

  /// Stream messages for a chat (team or DM), ordered by sentAt ascending.
  Stream<List<Message>> streamMessages(String chatId) {
    return _messagesRef
        .where('teamId', isEqualTo: chatId)
        .snapshots()
        .map((snap) {
      final messages = snap.docs.map((d) {
        final data = d.data();
        data['id'] = d.id;
        data['teamId'] ??= chatId;
        data['senderId'] ??= 'unknown';
        data['text'] ??= '';
        return Message.fromJson(data);
      }).toList();
      // Sort in memory to avoid indexing issues
      messages.sort((a, b) => (a.sentAt ?? DateTime.now()).compareTo(b.sentAt ?? DateTime.now()));
      return messages;
    });
  }

  /// Unique room ID for two users.
  String getDMRoomId(String uid1, String uid2) {
    final list = [uid1, uid2]..sort();
    return 'dm_${list[0]}_${list[1]}';
  }

  /// Send a text message.
  Future<void> sendMessage({
    required String chatId,
    required String senderId,
    String? senderName,
    String? senderPhotoUrl,
    required String text,
  }) async {
    final id = const Uuid().v4();
    final message = Message(
      id: id,
      teamId: chatId, // Reusing field as chatId
      senderId: senderId,
      senderName: senderName,
      senderPhotoUrl: senderPhotoUrl,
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
