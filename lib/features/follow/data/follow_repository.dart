import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../core/providers/firebase_providers.dart';
import '../domain/follow_request.dart';

/// Social counts snapshot for a user (followers / following).
class SocialCounts {
  const SocialCounts({this.followersCount = 0, this.followingCount = 0});
  final int followersCount;
  final int followingCount;
}

class FollowRepository {
  FollowRepository(this._firestore);
  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _requests =>
      _firestore.collection('followRequests');
  CollectionReference<Map<String, dynamic>> get _users =>
      _firestore.collection('users');

  // ── Send Follow Request ──────────────────────────────────────────

  /// Returns null on success, or an error string if something blocked it.
  Future<String?> sendFollowRequest({
    required String fromUid,
    required String fromName,
    String? fromPhotoUrl,
    required String toUid,
  }) async {
    // Guard: cannot follow admin accounts.
    final targetDoc = await _users.doc(toUid).get();
    if (!targetDoc.exists) return 'User not found.';
    if (targetDoc.data()?['isAdmin'] == true) return 'Cannot follow this account.';

    // Guard: cannot follow yourself.
    if (fromUid == toUid) return 'Cannot follow yourself.';

    // Guard: already following? (read from sender doc — no compound query)
    final senderDoc = await _users.doc(fromUid).get();
    final senderData = senderDoc.data() ?? {};
    final followingList = List<String>.from(senderData['following'] ?? []);
    if (followingList.contains(toUid)) return 'Already following.';

    // Guard: request already pending? (check sentRequestsTo array — no compound query)
    final sentTo = List<String>.from(senderData['sentRequestsTo'] ?? []);
    if (sentTo.contains(toUid)) return 'Request already sent.';

    final requestId = const Uuid().v4();
    final request = FollowRequest(
      id: requestId,
      fromUid: fromUid,
      toUid: toUid,
      fromName: fromName,
      fromPhotoUrl: fromPhotoUrl,
      status: 'pending',
      createdAt: DateTime.now(),
    );

    final batch = _firestore.batch();

    // 1. Create request doc.
    final data = request.toJson();
    data['createdAt'] = FieldValue.serverTimestamp();
    batch.set(_requests.doc(requestId), data);

    // 2. Update sender: track sent request by requestId AND by target UID.
    //    sentRequestsTo stores UIDs (no index needed for status check).
    batch.set(
      _users.doc(fromUid),
      {
        'followRequestsSent': FieldValue.arrayUnion([requestId]),
        'sentRequestsTo': FieldValue.arrayUnion([toUid]),
      },
      SetOptions(merge: true),
    );

    // 3. Update receiver: track received request by requestId.
    batch.set(
      _users.doc(toUid),
      {
        'followRequestsReceived': FieldValue.arrayUnion([requestId]),
      },
      SetOptions(merge: true),
    );

    await batch.commit();
    return null; // success
  }

  // ── Accept Follow Request ────────────────────────────────────────

  Future<void> acceptFollowRequest({
    required String requestId,
    required String fromUid,
    required String toUid,
  }) async {
    final batch = _firestore.batch();

    // 1. Delete the request doc.
    batch.delete(_requests.doc(requestId));

    // 2. toUid gains a follower; also clear the received request.
    batch.set(
      _users.doc(toUid),
      {
        'followers': FieldValue.arrayUnion([fromUid]),
        'followersCount': FieldValue.increment(1),
        'followRequestsReceived': FieldValue.arrayRemove([requestId]),
      },
      SetOptions(merge: true),
    );

    // 3. fromUid is now following toUid; clear the sent tracking arrays.
    batch.set(
      _users.doc(fromUid),
      {
        'following': FieldValue.arrayUnion([toUid]),
        'followingCount': FieldValue.increment(1),
        'followRequestsSent': FieldValue.arrayRemove([requestId]),
        'sentRequestsTo': FieldValue.arrayRemove([toUid]),
      },
      SetOptions(merge: true),
    );

    await batch.commit();
  }

  // ── Reject Follow Request ────────────────────────────────────────

  Future<void> rejectFollowRequest({
    required String requestId,
    required String fromUid,
    required String toUid,
  }) async {
    final batch = _firestore.batch();

    batch.delete(_requests.doc(requestId));

    batch.set(
      _users.doc(toUid),
      {'followRequestsReceived': FieldValue.arrayRemove([requestId])},
      SetOptions(merge: true),
    );

    batch.set(
      _users.doc(fromUid),
      {
        'followRequestsSent': FieldValue.arrayRemove([requestId]),
        'sentRequestsTo': FieldValue.arrayRemove([toUid]),
      },
      SetOptions(merge: true),
    );

    await batch.commit();
  }

  // ── Unfollow ─────────────────────────────────────────────────────

  Future<void> unfollow({
    required String currentUid,
    required String targetUid,
  }) async {
    final batch = _firestore.batch();

    batch.set(
      _users.doc(targetUid),
      {
        'followers': FieldValue.arrayRemove([currentUid]),
        'followersCount': FieldValue.increment(-1),
      },
      SetOptions(merge: true),
    );

    batch.set(
      _users.doc(currentUid),
      {
        'following': FieldValue.arrayRemove([targetUid]),
        'followingCount': FieldValue.increment(-1),
      },
      SetOptions(merge: true),
    );

    await batch.commit();
  }

  // ── Real-time Streams ─────────────────────────────────────────────

  /// Stream the follow status between [currentUid] and [targetUid].
  ///
  /// Uses only the current user's own document — no compound queries,
  /// no composite indexes required.
  Stream<FollowStatus> streamFollowStatus(String currentUid, String targetUid) {
    return _users.doc(currentUid).snapshots().map((doc) {
      final data = doc.data();
      if (data == null) return FollowStatus.none;

      // Check if already following.
      final following = List<String>.from(data['following'] ?? []);
      if (following.contains(targetUid)) return FollowStatus.following;

      // Check if a request was already sent (stored as target UID array).
      final sentTo = List<String>.from(data['sentRequestsTo'] ?? []);
      if (sentTo.contains(targetUid)) return FollowStatus.pending;

      return FollowStatus.none;
    });
  }

  /// Stream real-time social counts for [uid].
  Stream<SocialCounts> streamSocialCounts(String uid) {
    return _users.doc(uid).snapshots().map((doc) {
      final data = doc.data();
      if (data == null) return const SocialCounts();
      return SocialCounts(
        followersCount: (data['followersCount'] as num?)?.toInt() ?? 0,
        followingCount: (data['followingCount'] as num?)?.toInt() ?? 0,
      );
    });
  }

  /// Stream incoming follow requests for [uid].
  Stream<List<FollowRequest>> streamIncomingRequests(String uid) {
    // Single-field query — no composite index needed.
    return _requests
        .where('toUid', isEqualTo: uid)
        .snapshots()
        .map((snap) {
      final list = snap.docs
          .where((doc) => doc.data()['status'] == 'pending')
          .map((doc) {
        final data = doc.data();
        data['id'] = doc.id;
        return FollowRequest.fromJson(data);
      }).toList();
      list.sort((a, b) => (b.createdAt ?? DateTime.now())
          .compareTo(a.createdAt ?? DateTime.now()));
      return list;
    });
  }

  /// Stream the list of follower UIDs for [uid].
  Stream<List<String>> streamFollowers(String uid) {
    return _users.doc(uid).snapshots().map((doc) {
      return List<String>.from(doc.data()?['followers'] ?? []);
    });
  }

  /// Stream the list of following UIDs for [uid].
  Stream<List<String>> streamFollowing(String uid) {
    return _users.doc(uid).snapshots().map((doc) {
      return List<String>.from(doc.data()?['following'] ?? []);
    });
  }

  /// Check if [viewerUid] follows [ownerUid] (one-time fetch for privacy gate).
  Future<bool> doesFollow(String viewerUid, String ownerUid) async {
    final doc = await _users.doc(viewerUid).get();
    final following = List<String>.from(doc.data()?['following'] ?? []);
    return following.contains(ownerUid);
  }
}

// ── Provider ──────────────────────────────────────────────────────

final followRepositoryProvider = Provider<FollowRepository>((ref) {
  return FollowRepository(ref.watch(firestoreProvider));
});
