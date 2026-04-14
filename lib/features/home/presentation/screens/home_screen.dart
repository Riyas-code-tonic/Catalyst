import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../auth/domain/app_user.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_gradients.dart';
import '../../../../core/theme/theme_provider.dart';
import '../../../notifications/presentation/providers/notification_providers.dart';
import '../../data/home_repository.dart';
import '../../domain/post.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final user = ref.watch(currentUserProvider).value;
    final postsAsync = ref.watch(postsStreamProvider);
    final isAdmin = user?.isAdmin ?? false;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // ── Gradient App Bar ──
          SliverAppBar(
            expandedHeight: 140,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: isDark
                      ? AppGradients.darkCard
                      : AppGradients.primary,
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Hello${user?.displayName != null ? ", ${user!.displayName}" : ""} 👋',
                                  style: theme.textTheme.headlineMedium,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  'Find your next hackathon team',
                                  style: theme.textTheme.bodyMedium?.copyWith(
                                    color: isDark
                                        ? AppColors.darkTextSecondary
                                        : AppColors.lightTextSecondary,
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                if (isAdmin)
                                  IconButton(
                                    onPressed: () => context.push('/admin'),
                                    icon: const Icon(Icons.admin_panel_settings_outlined),
                                    tooltip: 'Admin Dashboard',
                                  ),
                                Consumer(
                                  builder: (context, ref, _) {
                                    final unreadCount = ref.watch(unreadNotificationsCountProvider);
                                    
                                    return Stack(
                                      children: [
                                        IconButton(
                                          onPressed: () => context.push('/notifications'),
                                          icon: const Icon(Icons.notifications_none_rounded),
                                        ),
                                        if (unreadCount > 0)
                                          Positioned(
                                            right: 8,
                                            top: 8,
                                            child: Container(
                                              padding: const EdgeInsets.all(4),
                                              decoration: const BoxDecoration(
                                                color: Colors.redAccent,
                                                shape: BoxShape.circle,
                                              ),
                                              child: Text(
                                                unreadCount > 9 ? '9+' : unreadCount.toString(),
                                                style: const TextStyle(
                                                  color: Colors.white,
                                                  fontSize: 10,
                                                  fontWeight: FontWeight.bold,
                                                ),
                                              ),
                                            ),
                                          ),
                                      ],
                                    );
                                  },
                                ),
                                // Theme toggle
                                IconButton(
                                  onPressed: () =>
                                      ref.read(themeModeProvider.notifier).toggle(),
                                  icon: Icon(
                                    isDark
                                        ? Icons.light_mode_rounded
                                        : Icons.dark_mode_rounded,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          // ── Feed content ──
          SliverPadding(
            padding: const EdgeInsets.all(20),
            sliver: SliverList.list(
              children: [
                _QuickStatsRow(isDark: isDark, theme: theme),
                const SizedBox(height: 24),
                Text('Announcements', style: theme.textTheme.headlineSmall),
                const SizedBox(height: 12),
                // ── Posts stream ──
                postsAsync.when(
                  loading: () => const Center(
                    child: Padding(
                      padding: EdgeInsets.all(32),
                      child: CircularProgressIndicator(),
                    ),
                  ),
                  error: (e, _) => Center(child: Text('Error: $e')),
                  data: (posts) {
                    if (posts.isEmpty) {
                      return _EmptyFeedCard(isDark: isDark, theme: theme);
                    }
                    return Column(
                      children: posts
                          .map((post) => _PostCard(
                                post: post,
                                isDark: isDark,
                                theme: theme,
                                isAdmin: isAdmin,
                                onDelete: () async {
                                  await ref
                                      .read(homeRepositoryProvider)
                                      .deletePost(post.id);
                                },
                              ))
                          .toList(),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ── Post Card ─────────────────────────────────────────────────────

class _PostCard extends StatelessWidget {
  const _PostCard({
    required this.post,
    required this.isDark,
    required this.theme,
    required this.isAdmin,
    this.onDelete,
  });

  final Post post;
  final bool isDark;
  final ThemeData theme;
  final bool isAdmin;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Gradient accent strip ──
          Container(
            height: 4,
            decoration: BoxDecoration(
              gradient: AppGradients.accent,
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(16)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Author row
                Row(
                  children: [
                    CircleAvatar(
                      radius: 16,
                      backgroundColor: isDark
                          ? AppColors.darkDivider
                          : AppColors.lightDivider,
                      backgroundImage: post.authorPhotoUrl != null
                          ? NetworkImage(post.authorPhotoUrl!)
                          : null,
                      child: post.authorPhotoUrl == null
                          ? const Icon(Icons.person_rounded, size: 16)
                          : null,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            post.authorName ?? 'Admin',
                            style: theme.textTheme.labelLarge,
                          ),
                          if (post.createdAt != null)
                            Text(
                              _formatDate(post.createdAt!),
                              style: theme.textTheme.labelSmall,
                            ),
                        ],
                      ),
                    ),
                    if (isAdmin)
                      IconButton(
                        icon: Icon(Icons.delete_outline_rounded,
                            size: 18,
                            color: isDark
                                ? AppColors.darkTextSecondary
                                : AppColors.lightTextSecondary),
                        onPressed: onDelete,
                      ),
                  ],
                ),
                const SizedBox(height: 12),
                // Content
                Text(post.content, style: theme.textTheme.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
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

class _QuickStatsRow extends StatelessWidget {
  const _QuickStatsRow({required this.isDark, required this.theme});
  final bool isDark;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        _StatCard(
          icon: Icons.people_rounded,
          label: 'Teams',
          value: '0',
          gradient: AppGradients.accent,
          theme: theme,
        ),
        const SizedBox(width: 12),
        _StatCard(
          icon: Icons.emoji_events_rounded,
          label: 'Hackathons',
          value: '0',
          gradient: AppGradients.highlightGradient,
          theme: theme,
        ),
        const SizedBox(width: 12),
        _StatCard(
          icon: Icons.star_rounded,
          label: 'XP',
          value: '0',
          gradient: AppGradients.primary,
          theme: theme,
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.gradient,
    required this.theme,
  });

  final IconData icon;
  final String label;
  final String value;
  final LinearGradient gradient;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: gradient,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: Colors.white, size: 24),
            const SizedBox(height: 8),
            Text(
              value,
              style: theme.textTheme.headlineMedium?.copyWith(
                color: Colors.white,
              ),
            ),
            Text(
              label,
              style: theme.textTheme.bodySmall?.copyWith(
                color: Colors.white.withValues(alpha: 0.8),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _EmptyFeedCard extends StatelessWidget {
  const _EmptyFeedCard({required this.isDark, required this.theme});
  final bool isDark;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
        ),
      ),
      child: Column(
        children: [
          Icon(
            Icons.campaign_rounded,
            size: 48,
            color: isDark
                ? AppColors.darkTextSecondary
                : AppColors.lightTextSecondary,
          ),
          const SizedBox(height: 12),
          Text(
            'No announcements yet',
            style: theme.textTheme.bodyLarge?.copyWith(
              color: isDark
                  ? AppColors.darkTextSecondary
                  : AppColors.lightTextSecondary,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Admin posts will appear here',
            style: theme.textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}