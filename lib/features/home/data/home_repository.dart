import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../core/providers/firebase_providers.dart';
import '../domain/post.dart';

class HomeRepository {
  HomeRepository(this._firestore);

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _postsRef =>
      _firestore.collection('posts');

  /// Real-time stream of all posts, newest first.
  Stream<List<Post>> streamPosts() {
    return _postsRef
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snap) =>
            snap.docs.map((doc) => Post.fromJson(doc.data())).toList());
  }

  /// Create a new post (admin-only logic enforced at UI layer).
  Future<void> createPost({
    required String authorId,
    required String authorName,
    String? authorPhotoUrl,
    required String content,
    String? imageUrl,
  }) async {
    final id = const Uuid().v4();
    final post = Post(
      id: id,
      authorId: authorId,
      authorName: authorName,
      authorPhotoUrl: authorPhotoUrl,
      content: content,
      imageUrl: imageUrl,
      createdAt: DateTime.now(),
    );
    await _postsRef.doc(id).set(post.toJson());
  }

  /// Delete a post by ID.
  Future<void> deletePost(String postId) async {
    await _postsRef.doc(postId).delete();
  }
}

// ── Riverpod Providers ────────────────────────────────────────────

final homeRepositoryProvider = Provider<HomeRepository>((ref) {
  return HomeRepository(ref.watch(firestoreProvider));
});

/// Real-time posts stream.
final postsStreamProvider = StreamProvider<List<Post>>((ref) {
  return ref.watch(homeRepositoryProvider).streamPosts();
});
