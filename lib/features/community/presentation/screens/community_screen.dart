import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_colors.dart';
import '../../domain/team.dart';
import '../providers/community_providers.dart';
import '../widgets/team_card.dart';

class CommunityScreen extends ConsumerWidget {
  const CommunityScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        appBar: AppBar(
          title: Text('Community', style: theme.textTheme.headlineMedium),
          bottom: TabBar(
            labelColor: isDark ? AppColors.accentDark : AppColors.accent,
            unselectedLabelColor:
                isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
            indicatorColor: isDark ? AppColors.accentDark : AppColors.accent,
            indicatorWeight: 3,
            tabs: const [
              Tab(text: 'My Teams'),
              Tab(text: 'Discover'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _MyTeamsTab(isDark: isDark, theme: theme),
            _DiscoverTab(isDark: isDark, theme: theme),
          ],
        ),
        floatingActionButton: FloatingActionButton.extended(
          onPressed: () => _showCreateOrJoinSheet(context, ref, isDark),
          backgroundColor: isDark ? AppColors.accentDark : AppColors.accent,
          foregroundColor: Colors.white,
          icon: const Icon(Icons.add_rounded),
          label: const Text('Team'),
        ),
      ),
    );
  }

  void _showCreateOrJoinSheet(
      BuildContext context, WidgetRef ref, bool isDark) {
    showModalBottomSheet(
      context: context,
      backgroundColor: isDark ? AppColors.darkSurface : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade400,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 24),
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.accent.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.add_rounded,
                    color: isDark ? AppColors.accentDark : AppColors.accent),
              ),
              title: const Text('Create a Team'),
              subtitle: const Text('Start your own hackathon team'),
              onTap: () {
                Navigator.pop(ctx);
                _showCreateTeamDialog(context, ref, isDark);
              },
            ),
            const SizedBox(height: 8),
            ListTile(
              leading: Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: AppColors.secondary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(Icons.input_rounded,
                    color:
                        isDark ? AppColors.secondaryDark : AppColors.secondary),
              ),
              title: const Text('Join with Code'),
              subtitle: const Text('Enter a team invite code'),
              onTap: () {
                Navigator.pop(ctx);
                _showJoinDialog(context, ref, isDark);
              },
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }

  void _showCreateTeamDialog(
      BuildContext context, WidgetRef ref, bool isDark) {
    final nameCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final rolesCtrl = TextEditingController();

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: isDark ? AppColors.darkSurface : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(
          24, 24, 24, MediaQuery.of(ctx).viewInsets.bottom + 24,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 40, height: 4,
                decoration: BoxDecoration(
                  color: Colors.grey.shade400,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text('Create Team', style: Theme.of(ctx).textTheme.headlineSmall),
            const SizedBox(height: 16),
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(
                labelText: 'Team Name *',
                hintText: 'e.g. CodeCatalysts',
                prefixIcon: Icon(Icons.group_rounded),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: descCtrl,
              decoration: const InputDecoration(
                labelText: 'Description',
                hintText: 'What is your team about?',
                prefixIcon: Icon(Icons.description_rounded),
              ),
              maxLines: 2,
            ),
            const SizedBox(height: 12),
            TextField(
              controller: rolesCtrl,
              decoration: const InputDecoration(
                labelText: 'Roles (comma-separated)',
                hintText: 'e.g. Frontend, Backend, Designer',
                prefixIcon: Icon(Icons.work_rounded),
              ),
            ),
            const SizedBox(height: 20),
            Consumer(
              builder: (ctx, ref, _) {
                final createState = ref.watch(createTeamNotifierProvider);

                return ElevatedButton(
                  onPressed: createState.isLoading
                      ? null
                      : () async {
                          final name = nameCtrl.text.trim();
                          if (name.isEmpty) return;

                          final roles = rolesCtrl.text
                              .split(',')
                              .map((r) => r.trim())
                              .where((r) => r.isNotEmpty)
                              .toList();

                          final team = await ref
                              .read(createTeamNotifierProvider.notifier)
                              .createTeam(
                                name: name,
                                description: descCtrl.text.trim(),
                                roleSlots: roles,
                              );

                          if (ctx.mounted) {
                            Navigator.pop(ctx);
                            if (team != null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Team created! Join code: ${team.joinCode}',
                                  ),
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                            }
                          }
                        },
                  child: createState.isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Text('Create Team'),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showJoinDialog(BuildContext context, WidgetRef ref, bool isDark) {
    final codeCtrl = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: isDark ? AppColors.darkSurface : Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: const Text('Join a Team'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Enter the 6-character team invite code'),
            const SizedBox(height: 16),
            TextField(
              controller: codeCtrl,
              decoration: const InputDecoration(
                labelText: 'Invite Code',
                hintText: 'e.g. ABC123',
                prefixIcon: Icon(Icons.vpn_key_rounded),
              ),
              textCapitalization: TextCapitalization.characters,
              maxLength: 6,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                letterSpacing: 8,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          Consumer(
            builder: (ctx, ref, _) {
              final joinState = ref.watch(joinTeamNotifierProvider);

              return ElevatedButton(
                onPressed: joinState.isLoading
                    ? null
                    : () async {
                        final code = codeCtrl.text.trim();
                        if (code.length != 6) return;

                        try {
                          final team = await ref
                              .read(joinTeamNotifierProvider.notifier)
                              .joinWithCode(code);

                          if (ctx.mounted) {
                            Navigator.pop(ctx);
                            if (team != null) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content:
                                      Text('Joined team: ${team.name}'),
                                  behavior: SnackBarBehavior.floating,
                                ),
                              );
                            }
                          }
                        } catch (e) {
                          if (ctx.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('$e'),
                                behavior: SnackBarBehavior.floating,
                                backgroundColor: AppColors.error,
                              ),
                            );
                          }
                        }
                      },
                child: joinState.isLoading
                    ? const SizedBox(
                        height: 20,
                        width: 20,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Text('Join'),
              );
            },
          ),
        ],
      ),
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
                  'Create or join a team to get started',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.lightTextSecondary,
                  ),
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: () async => ref.invalidate(userTeamsProvider),
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: teams.length,
            itemBuilder: (ctx, index) {
              final team = teams[index];
              return _TeamCardWithCount(
                team: team,
                isDark: isDark,
              );
            },
          ),
        );
      },
    );
  }
}

/// Wraps TeamCard and fetches member count via provider.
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

// ── Discover Tab ─────────────────────────────────────────────────

class _DiscoverTab extends ConsumerWidget {
  const _DiscoverTab({required this.isDark, required this.theme});
  final bool isDark;
  final ThemeData theme;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final teamsAsync = ref.watch(discoverTeamsProvider);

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
                  Icons.explore_rounded,
                  size: 64,
                  color: isDark
                      ? AppColors.darkTextSecondary
                      : AppColors.lightTextSecondary,
                ),
                const SizedBox(height: 16),
                Text(
                  'No teams to discover',
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.lightTextSecondary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Teams looking for members will appear here',
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: isDark
                        ? AppColors.darkTextSecondary
                        : AppColors.lightTextSecondary,
                  ),
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: () async => ref.invalidate(discoverTeamsProvider),
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: teams.length,
            itemBuilder: (ctx, index) {
              final team = teams[index];
              return _TeamCardWithCount(team: team, isDark: isDark);
            },
          ),
        );
      },
    );
  }
}
