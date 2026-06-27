import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_gradients.dart';
import '../../../../core/providers/firebase_providers.dart';
import '../../data/notification_repository.dart';
import '../providers/notification_providers.dart';
import '../../domain/notification_model.dart';
import '../../../community/data/team_repository.dart';
import '../../../follow/presentation/screens/follow_requests_screen.dart';
import '../../../profile/presentation/screens/profile_screen.dart';

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final notificationsAsync = ref.watch(notificationsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        flexibleSpace: Container(
          decoration: BoxDecoration(gradient: AppGradients.primary),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.done_all_rounded),
            tooltip: 'Mark all as read',
            onPressed: () async {
              final user = ref.read(authStateProvider).value;
              if (user != null) {
                await ref.read(notificationRepositoryProvider).markAllAsRead(user.uid);
              }
            },
          ),
        ],
      ),
      body: notificationsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (notifications) {
          if (notifications.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.notifications_off_rounded,
                    size: 80,
                    color: isDark ? Colors.white24 : Colors.black45,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No notifications yet',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                    ),
                  ),
                ],
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.all(16),
            itemCount: notifications.length,
            separatorBuilder: (ctx, idx) => const SizedBox(height: 12),
            itemBuilder: (context, index) {
              final notification = notifications[index];
              return _NotificationTile(
                notification: notification,
                isDark: isDark,
                theme: theme,
              );
            },
          );
        },
      ),
    );
  }
}

class _NotificationTile extends ConsumerWidget {
  const _NotificationTile({
    required this.notification,
    required this.isDark,
    required this.theme,
  });

  final NotificationModel notification;
  final bool isDark;
  final ThemeData theme;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    IconData getIcon() {
      switch (notification.type) {
        case 'task_assigned':
          return Icons.assignment_ind_rounded;
        case 'team_invite':
          return Icons.group_add_rounded;
        case 'deadline':
          return Icons.timer_rounded;
        case 'match_found':
          return Icons.handshake_rounded;
        case 'follow_request':
          return Icons.person_add_rounded;
        case 'follow_accepted':
          return Icons.how_to_reg_rounded;
        case 'system':
        default:
          return Icons.info_rounded;
      }
    }

    Color getIconColor() {
      if (notification.isRead) {
        return isDark ? Colors.grey.shade600 : Colors.grey.shade400;
      }
      return AppColors.accent;
    }

    return InkWell(
      onTap: () async {
        if (!notification.isRead) {
          ref.read(notificationRepositoryProvider).markAsRead(notification.id);
        }
        
        if (notification.type == 'follow_request') {
          // Navigate to the Follow Requests screen.
          if (context.mounted) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const FollowRequestsScreen()),
            );
          }
        } else if (notification.type == 'follow_accepted') {
          // Navigate to the profile of the user who accepted.
          if (notification.refId != null && notification.refId!.isNotEmpty && context.mounted) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ProfileScreen(userId: notification.refId!),
              ),
            );
          }
        } else if (notification.type == 'team_invite' || notification.type == 'join_request') {
          if (notification.refId != null && notification.refId!.contains(':')) {
            final parts = notification.refId!.split(':');
            final targetUserId = parts[0];
            final joinCode = parts[1];
            final role = parts.length > 2 ? parts[2] : 'Member';
            
            try {
              final team = await ref.read(teamRepositoryProvider).joinTeamByCode(
                joinCode: joinCode,
                userId: targetUserId,
                role: role,
              );
              if (team != null && context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(notification.type == 'team_invite' ? 'Successfully joined team!' : 'User accepted to team!'), 
                    backgroundColor: Colors.green
                  ),
                );
              }
            } catch (e) {
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Failed: $e'), backgroundColor: Colors.red),
                );
              }
            }
          }
        }
      },
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: notification.isRead
              ? (isDark ? AppColors.darkCard : AppColors.lightCard)
              : (isDark ? AppColors.darkCard.withValues(alpha: 0.8) : Colors.blue.withValues(alpha: 0.05)),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: notification.isRead
                ? (isDark ? AppColors.darkDivider : AppColors.lightDivider)
                : AppColors.accent.withValues(alpha: 0.5),
          ),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              backgroundColor: getIconColor().withValues(alpha: 0.15),
              child: Icon(getIcon(), color: getIconColor(), size: 20),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          notification.title,
                          style: theme.textTheme.titleMedium?.copyWith(
                            fontWeight: notification.isRead ? FontWeight.normal : FontWeight.bold,
                          ),
                        ),
                      ),
                      if (notification.createdAt != null)
                        Text(
                          _formatDate(notification.createdAt!),
                          style: theme.textTheme.labelSmall?.copyWith(
                            color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${notification.body}${_getTapHint(notification)}',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: notification.isRead
                          ? (isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary)
                          : (isDark ? Colors.white : Colors.black87),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getTapHint(NotificationModel n) {
    if (n.isRead) return '';
    switch (n.type) {
      case 'follow_request':
        return '\n\nTap to view requests.';
      case 'follow_accepted':
        return '\n\nTap to view profile.';
      case 'team_invite':
      case 'join_request':
        return '\n\nTap to accept.';
      default:
        return '';
    }
  }

  String _formatDate(DateTime dt) {
    final now = DateTime.now();
    final diff = now.difference(dt);

    if (diff.inMinutes < 1) return 'Just now';
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    return DateFormat('MMM d').format(dt);
  }
}
