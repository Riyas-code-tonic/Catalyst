import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../profile/data/profile_repository.dart';
import '../../../profile/presentation/screens/profile_screen.dart';
import '../providers/follow_providers.dart';

/// Shows followers OR following list for a given [ownerUid].
/// Privacy gate: viewer must follow the owner to see the list.
class FollowersFollowingScreen extends ConsumerWidget {
  const FollowersFollowingScreen({
    super.key,
    required this.ownerUid,
    required this.ownerName,
    required this.showFollowers,
  });

  final String ownerUid;
  final String ownerName;
  final bool showFollowers; // true = followers, false = following

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final currentUser = ref.watch(currentUserProvider).value;

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBg : AppColors.lightBg,
      appBar: AppBar(
        backgroundColor: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        elevation: 0,
        title: Text(
          showFollowers ? 'Followers of $ownerName' : '$ownerName is Following',
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
        ),
      ),
      body: currentUser == null
          ? const Center(child: CircularProgressIndicator())
          : _PrivacyGatedList(
              viewerUid: currentUser.uid,
              ownerUid: ownerUid,
              ownerName: ownerName,
              showFollowers: showFollowers,
              isDark: isDark,
              theme: theme,
            ),
    );
  }
}

// ── Privacy gate: check if viewer follows the owner ───────────────

class _PrivacyGatedList extends ConsumerWidget {
  const _PrivacyGatedList({
    required this.viewerUid,
    required this.ownerUid,
    required this.ownerName,
    required this.showFollowers,
    required this.isDark,
    required this.theme,
  });

  final String viewerUid;
  final String ownerUid;
  final String ownerName;
  final bool showFollowers;
  final bool isDark;
  final ThemeData theme;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // If the viewer IS the owner, show the full list.
    if (viewerUid == ownerUid) {
      return _UserList(
        ownerUid: ownerUid,
        showFollowers: showFollowers,
        isDark: isDark,
        theme: theme,
      );
    }

    // Check if viewer follows the owner.
    final statusKey = '$viewerUid::$ownerUid';
    final statusAsync = ref.watch(followStatusProvider(statusKey));

    return statusAsync.when(
      data: (status) {
        if (status == FollowStatus.following) {
          return _UserList(
            ownerUid: ownerUid,
            showFollowers: showFollowers,
            isDark: isDark,
            theme: theme,
          );
        }
        // Privacy gate — not a follower.
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.lock_outline_rounded,
                    size: 56,
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.lightTextSecondary),
                const SizedBox(height: 16),
                Text(
                  'Follow this user to view their network.',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.lightTextSecondary,
                  ),
                ),
              ],
            ),
          ),
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (_, __) => const Center(child: Text('Error loading')),
    );
  }
}

// ── Actual list widget ────────────────────────────────────────────

class _UserList extends ConsumerWidget {
  const _UserList({
    required this.ownerUid,
    required this.showFollowers,
    required this.isDark,
    required this.theme,
  });

  final String ownerUid;
  final bool showFollowers;
  final bool isDark;
  final ThemeData theme;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final listAsync = showFollowers
        ? ref.watch(followersListProvider(ownerUid))
        : ref.watch(followingListProvider(ownerUid));

    return listAsync.when(
      data: (uids) {
        if (uids.isEmpty) {
          return Center(
            child: Text(
              showFollowers ? 'No followers yet.' : 'Not following anyone yet.',
              style: theme.textTheme.bodyMedium
                  ?.copyWith(color: AppColors.lightTextSecondary),
            ),
          );
        }
        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: uids.length,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder: (_, index) =>
              _UserCard(uid: uids[index], isDark: isDark, theme: theme),
        );
      },
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Error: $e')),
    );
  }
}

// ── Single user card in the list ──────────────────────────────────

class _UserCard extends ConsumerWidget {
  const _UserCard({
    required this.uid,
    required this.isDark,
    required this.theme,
  });

  final String uid;
  final bool isDark;
  final ThemeData theme;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(profileProvider(uid));

    return userAsync.when(
      data: (user) {
        if (user == null || user.isAdmin) return const SizedBox.shrink();
        final skills = user.tags.take(3).join(' • ');

        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : AppColors.lightCard,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
                color: isDark ? AppColors.darkDivider : AppColors.lightDivider),
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: 26,
                backgroundImage: user.photoUrl != null
                    ? NetworkImage(user.photoUrl!)
                    : null,
                child: user.photoUrl == null
                    ? const Icon(Icons.person, size: 22)
                    : null,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(user.displayName ?? 'User',
                        style: const TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 14)),
                    if (skills.isNotEmpty)
                      Text(skills,
                          style: const TextStyle(
                              fontSize: 11, color: Colors.grey),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis),
                  ],
                ),
              ),
              TextButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProfileScreen(userId: uid),
                  ),
                ),
                style: TextButton.styleFrom(
                  foregroundColor: AppColors.accent,
                  padding: const EdgeInsets.symmetric(horizontal: 12),
                ),
                child: const Text('View Profile',
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
              ),
            ],
          ),
        );
      },
      loading: () => const SizedBox(
        height: 72,
        child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
      ),
      error: (_, __) => const SizedBox.shrink(),
    );
  }
}


