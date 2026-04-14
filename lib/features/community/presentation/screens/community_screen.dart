import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../domain/team.dart';
import '../../domain/team_member.dart';
import '../providers/community_providers.dart';
import '../widgets/create_team_stepper.dart';
import '../widgets/team_card.dart';

class CommunityScreen extends ConsumerWidget {
  const CommunityScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text('Community', style: theme.textTheme.headlineMedium),
      ),
      body: _MyTeamsTab(isDark: isDark, theme: theme),
    );
  }
}

// ── My Teams Tab ─────────────────────────────────────────────────

class _MyTeamsTab extends ConsumerWidget {
  const _MyTeamsTab({required this.isDark, required this.theme});
  final bool isDark;
  final ThemeData theme;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final teamsAsync = ref.watch(userTeamsProvider);

    return teamsAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Error: $e')),
      data: (teams) {
        if (teams.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  Icons.groups_rounded,
                  size: 64,
                  color: isDark
                      ? AppColors.darkTextSecondary
                      : AppColors.lightTextSecondary,
                ),
                const SizedBox(height: 16),
                Text(
                  'No teams yet',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.lightTextSecondary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Visit the Arena to join or create a team',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.lightTextSecondary,
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton.icon(
                  onPressed: () => context.go('/arena'),
                  icon: const Icon(Icons.emoji_events_rounded),
                  label: const Text('Go to Arena'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isDark ? AppColors.accentDark : AppColors.accent,
                    foregroundColor: Colors.white,
                  ),
                ),
              ],
            ),
          );
        }

        final currentTeams = teams.where((t) => t.status == 'active').toList();
        final pastTeams = teams.where((t) => t.status == 'completed').toList();

        return RefreshIndicator(
          onRefresh: () async => ref.invalidate(userTeamsProvider),
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              if (currentTeams.isNotEmpty) ...[
                _SectionHeader(title: 'Active Teams', count: currentTeams.length),
                ...currentTeams.map((t) => _TeamCardWithCount(team: t, isDark: isDark)),
                const SizedBox(height: 24),
              ],
              if (pastTeams.isNotEmpty) ...[
                _SectionHeader(title: 'Past Teams', count: pastTeams.length),
                ...pastTeams.map((t) => Opacity(
                      opacity: 0.7,
                      child: _TeamCardWithCount(team: t, isDark: isDark),
                    )),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.count});
  final String title;
  final int count;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12, left: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title.toUpperCase(),
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              letterSpacing: 1.2,
              color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: isDark ? Colors.white10 : Colors.black.withOpacity(0.05),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              '$count',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: isDark ? Colors.white70 : Colors.black54,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TeamCardWithCount extends ConsumerWidget {
  const _TeamCardWithCount({required this.team, required this.isDark});
  final Team team;
  final bool isDark;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final countAsync = ref.watch(teamMemberCountProvider(team.id));

    return TeamCard(
      team: team,
      memberCount: countAsync.when(
        data: (count) => count,
        loading: () => 0,
        error: (e, st) => 0,
      ),
      onTap: () => context.push('/community/team/${team.id}'),
    );
  }
}


