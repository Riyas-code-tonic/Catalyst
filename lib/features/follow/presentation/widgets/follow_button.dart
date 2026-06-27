import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../notifications/data/notification_repository.dart';
import '../../data/follow_repository.dart';
import '../providers/follow_providers.dart';

/// A self-contained button that shows the follow state between
/// the currently logged-in user and [targetUid].
///
/// States:
///  • none     → "Follow"     (filled accent button)
///  • pending  → "Requested"  (outlined grey)
///  • following→ "Following"  (outlined accent, long-press to unfollow)
///
/// Hidden if [targetUid] is null or same as current user.
class FollowButton extends ConsumerWidget {
  const FollowButton({
    super.key,
    required this.targetUid,
    required this.targetName,
    this.targetPhotoUrl,
  });

  final String targetUid;
  final String targetName;
  final String? targetPhotoUrl;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentUser = ref.watch(currentUserProvider).value;
    if (currentUser == null || currentUser.uid == targetUid) {
      return const SizedBox.shrink();
    }

    final statusKey = '${currentUser.uid}::$targetUid';
    final statusAsync = ref.watch(followStatusProvider(statusKey));

    return statusAsync.when(
      data: (status) => _buildButton(context, ref, status, currentUser.uid,
          currentUser.displayName ?? 'Someone', currentUser.photoUrl),
      loading: () => const SizedBox(
        width: 80,
        height: 32,
        child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
      ),
      // On error, fall back to showing "Follow" so the button is always visible.
      error: (e, __) => _buildButton(
        context, ref, FollowStatus.none, currentUser.uid,
        currentUser.displayName ?? 'Someone', currentUser.photoUrl,
      ),
    );
  }

  Widget _buildButton(
    BuildContext context,
    WidgetRef ref,
    FollowStatus status,
    String currentUid,
    String currentName,
    String? currentPhotoUrl,
  ) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return switch (status) {
      FollowStatus.none => ElevatedButton(
          onPressed: () => _sendRequest(context, ref, currentUid, currentName, currentPhotoUrl),
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.accent,
            foregroundColor: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            minimumSize: const Size(100, 36),
          ),
          child: const Text('Follow', style: TextStyle(fontWeight: FontWeight.bold)),
        ),
      FollowStatus.pending => OutlinedButton(
          onPressed: null,
          style: OutlinedButton.styleFrom(
            foregroundColor: Colors.grey,
            side: const BorderSide(color: Colors.grey),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            minimumSize: const Size(100, 36),
          ),
          child: const Text('Requested', style: TextStyle(fontWeight: FontWeight.bold)),
        ),
      FollowStatus.following => GestureDetector(
          onLongPress: () => _confirmUnfollow(context, ref, currentUid),
          child: OutlinedButton(
            onPressed: () => _confirmUnfollow(context, ref, currentUid),
            style: OutlinedButton.styleFrom(
              foregroundColor: isDark ? AppColors.accentDark : AppColors.accent,
              side: BorderSide(color: isDark ? AppColors.accentDark : AppColors.accent),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              minimumSize: const Size(100, 36),
            ),
            child: const Text('Following', style: TextStyle(fontWeight: FontWeight.bold)),
          ),
        ),
    };
  }

  Future<void> _sendRequest(
    BuildContext context,
    WidgetRef ref,
    String currentUid,
    String currentName,
    String? currentPhotoUrl,
  ) async {
    final repo = ref.read(followRepositoryProvider);
    final error = await repo.sendFollowRequest(
      fromUid: currentUid,
      fromName: currentName,
      fromPhotoUrl: currentPhotoUrl,
      toUid: targetUid,
    );

    if (error != null) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(error)),
        );
      }
      return;
    }

    // Send in-app notification to target.
    await ref.read(notificationRepositoryProvider).createNotification(
          userId: targetUid,
          type: 'follow_request',
          title: 'New Follow Request',
          body: '$currentName wants to follow you',
          refId: currentUid,
        );

    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Follow request sent!')),
      );
    }
  }

  Future<void> _confirmUnfollow(
    BuildContext context,
    WidgetRef ref,
    String currentUid,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Unfollow?'),
        content: Text('Stop following $targetName?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true),
            child: const Text('Unfollow', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      await ref.read(followRepositoryProvider).unfollow(
            currentUid: currentUid,
            targetUid: targetUid,
          );
    }
  }
}
