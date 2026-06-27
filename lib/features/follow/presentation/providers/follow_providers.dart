import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../auth/presentation/providers/auth_provider.dart';
import '../../data/follow_repository.dart';
import '../../domain/follow_request.dart';

// Re-export key types so callers only need to import this one file.
export '../../domain/follow_request.dart' show FollowStatus;
export '../../data/follow_repository.dart' show SocialCounts;

// ── Current user's follow status toward a target user ──────────────

/// Family key: "$currentUid::$targetUid"
final followStatusProvider =
    StreamProvider.family<FollowStatus, String>((ref, key) {
  final parts = key.split('::');
  if (parts.length != 2) return Stream.value(FollowStatus.none);
  final currentUid = parts[0];
  final targetUid = parts[1];
  return ref
      .watch(followRepositoryProvider)
      .streamFollowStatus(currentUid, targetUid);
});

// ── Real-time social counts for any uid ──────────────────────────

final socialCountsProvider =
    StreamProvider.family<SocialCounts, String>((ref, uid) {
  return ref.watch(followRepositoryProvider).streamSocialCounts(uid);
});

// ── Incoming follow requests for current user ────────────────────

final incomingFollowRequestsProvider =
    StreamProvider<List<FollowRequest>>((ref) {
  final currentUser = ref.watch(currentUserProvider).value;
  if (currentUser == null) return Stream.value([]);
  return ref
      .watch(followRepositoryProvider)
      .streamIncomingRequests(currentUser.uid);
});

/// Count of incoming requests (used for badge).
final incomingRequestsCountProvider = Provider<int>((ref) {
  return ref.watch(incomingFollowRequestsProvider).value?.length ?? 0;
});

// ── Followers / Following lists ───────────────────────────────────

final followersListProvider =
    StreamProvider.family<List<String>, String>((ref, uid) {
  return ref.watch(followRepositoryProvider).streamFollowers(uid);
});

final followingListProvider =
    StreamProvider.family<List<String>, String>((ref, uid) {
  return ref.watch(followRepositoryProvider).streamFollowing(uid);
});
