import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_gradients.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../providers/arena_providers.dart';

class ArenaScreen extends ConsumerWidget {
  const ArenaScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Arena', style: theme.textTheme.headlineMedium),
          bottom: TabBar(
            labelColor: isDark ? AppColors.accentDark : AppColors.accent,
            unselectedLabelColor:
                isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
            indicatorColor: isDark ? AppColors.accentDark : AppColors.accent,
            indicatorWeight: 3,
            tabs: const [
              Tab(text: 'Active'),
              Tab(text: 'Upcoming'),
              Tab(text: 'Past'),
            ],
          ),
        ),
        floatingActionButton: ref.watch(currentUserProvider).value?.isAdmin == true
            ? FloatingActionButton.extended(
                onPressed: () {
                  // TODO: Implement Create Hackathon Dialog
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Create Hackathon coming soon')),
                  );
                },
                icon: const Icon(Icons.add_rounded),
                label: const Text('Add Hackathon'),
              )
            : null,
        body: TabBarView(
          children: [
            _HackathonList(
              status: 'active',
              emptyIcon: Icons.rocket_launch_rounded,
              emptyTitle: 'No active hackathons',
              emptySubtitle: 'Check upcoming hackathons to prepare',
              isDark: isDark,
              theme: theme,
            ),
            _HackathonList(
              status: 'upcoming',
              emptyIcon: Icons.event_rounded,
              emptyTitle: 'No upcoming hackathons',
              emptySubtitle: 'New hackathons will be announced soon',
              isDark: isDark,
              theme: theme,
            ),
            _HackathonList(
              status: 'past',
              emptyIcon: Icons.history_rounded,
              emptyTitle: 'No past hackathons',
              emptySubtitle: 'Completed hackathons will appear here',
              isDark: isDark,
              theme: theme,
            ),
          ],
        ),
      ),
    );
  }
}

class _HackathonList extends ConsumerWidget {
  const _HackathonList({
    required this.status,
    required this.emptyIcon,
    required this.emptyTitle,
    required this.emptySubtitle,
    required this.isDark,
    required this.theme,
  });

  final String status;
  final IconData emptyIcon;
  final String emptyTitle;
  final String emptySubtitle;
  final bool isDark;
  final ThemeData theme;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final hackathonsAsync = ref.watch(hackathonsByStatusProvider(status));

    return hackathonsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Error: $e')),
      data: (hackathons) {
        if (hackathons.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(gradient: AppGradients.primary, shape: BoxShape.circle),
                  child: Icon(emptyIcon, size: 48, color: Colors.white),
                ),
                const SizedBox(height: 20),
                Text(
                  emptyTitle,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  emptySubtitle,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                  ),
                ),
              ],
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16).copyWith(bottom: 80),
          itemCount: hackathons.length,
          itemBuilder: (ctx, index) {
            final hack = hackathons[index];
            return Card(
              margin: const EdgeInsets.only(bottom: 16),
              elevation: 4,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(hack.title, style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                    if (hack.description != null) ...[
                      const SizedBox(height: 8),
                      Text(hack.description!, style: theme.textTheme.bodyMedium),
                    ],
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Icon(Icons.calendar_month_rounded, size: 16, color: Colors.grey),
                        const SizedBox(width: 4),
                        Text(
                          hack.startDate != null
                              ? '${hack.startDate!.month}/${hack.startDate!.day}'
                              : 'TBA',
                          style: const TextStyle(color: Colors.grey, fontSize: 12),
                        ),
                        const Spacer(),
                        if (hack.prizePool != null) ...[
                          const Icon(Icons.monetization_on_rounded, size: 16, color: AppColors.accent),
                          const SizedBox(width: 4),
                          Text(hack.prizePool!, style: const TextStyle(color: AppColors.accent, fontWeight: FontWeight.bold)),
                        ]
                      ],
                    )
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }
}
