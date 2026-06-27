import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../notifications/data/notification_repository.dart';
import '../../data/follow_repository.dart';
import '../providers/follow_providers.dart';

class FollowRequestsScreen extends ConsumerWidget {
  const FollowRequestsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final requestsAsync = ref.watch(incomingFollowRequestsProvider);

    return Scaffold(
      backgroundColor: isDark ? AppColors.darkBg : AppColors.lightBg,
      appBar: AppBar(
        backgroundColor: isDark ? AppColors.darkSurface : AppColors.lightSurface,
        elevation: 0,
        title: const Text(
          'Follow Requests',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: requestsAsync.when(
        data: (requests) {
          if (requests.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.people_outline_rounded,
                    size: 56,
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.lightTextSecondary,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No pending follow requests',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: isDark
                          ? AppColors.darkTextSecondary
                          : AppColors.lightTextSecondary,
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: requests.length,
            separatorBuilder: (_, __) => const SizedBox(height: 10),
            itemBuilder: (_, index) {
              final req = requests[index];
              return _RequestCard(
                requestId: req.id,
                fromUid: req.fromUid,
                fromName: req.fromName,
                fromPhotoUrl: req.fromPhotoUrl,
                createdAt: req.createdAt,
                isDark: isDark,
                theme: theme,
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
      ),
    );
  }
}

class _RequestCard extends ConsumerWidget {
  const _RequestCard({
    required this.requestId,
    required this.fromUid,
    required this.fromName,
    this.fromPhotoUrl,
    this.createdAt,
    required this.isDark,
    required this.theme,
  });

  final String requestId;
  final String fromUid;
  final String fromName;
  final String? fromPhotoUrl;
  final DateTime? createdAt;
  final bool isDark;
  final ThemeData theme;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentUser = ref.watch(currentUserProvider).value;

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
            backgroundImage:
                fromPhotoUrl != null ? NetworkImage(fromPhotoUrl!) : null,
            child: fromPhotoUrl == null
                ? const Icon(Icons.person, size: 22)
                : null,
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  fromName,
                  style: const TextStyle(
                      fontWeight: FontWeight.bold, fontSize: 14),
                ),
                if (createdAt != null)
                  Text(
                    '${createdAt!.day}/${createdAt!.month}/${createdAt!.year}',
                    style: const TextStyle(fontSize: 11, color: Colors.grey),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          // Accept button
          IconButton(
            onPressed: () => _accept(context, ref, currentUser?.uid ?? ''),
            icon: const Icon(Icons.check_circle_rounded, color: Colors.green, size: 30),
            tooltip: 'Accept',
          ),
          // Reject button
          IconButton(
            onPressed: () => _reject(context, ref, currentUser?.uid ?? ''),
            icon: const Icon(Icons.cancel_rounded, color: Colors.red, size: 30),
            tooltip: 'Decline',
          ),
        ],
      ),
    );
  }

  Future<void> _accept(
      BuildContext context, WidgetRef ref, String currentUid) async {
    if (currentUid.isEmpty) return;
    try {
      await ref.read(followRepositoryProvider).acceptFollowRequest(
            requestId: requestId,
            fromUid: fromUid,
            toUid: currentUid,
          );

      // Send accepted notification to the requester.
      await ref.read(notificationRepositoryProvider).createNotification(
            userId: fromUid,
            type: 'follow_accepted',
            title: 'Follow Request Accepted',
            body:
                '${ref.read(currentUserProvider).value?.displayName ?? 'Someone'} accepted your follow request',
            refId: currentUid,
          );

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('You are now following $fromName back!')),
        );
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }

  Future<void> _reject(
      BuildContext context, WidgetRef ref, String currentUid) async {
    if (currentUid.isEmpty) return;
    try {
      await ref.read(followRepositoryProvider).rejectFollowRequest(
            requestId: requestId,
            fromUid: fromUid,
            toUid: currentUid,
          );
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e')),
        );
      }
    }
  }
}
