import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:catalyst/core/constants/app_colors.dart';
import 'package:catalyst/core/constants/app_gradients.dart';
import 'package:catalyst/core/providers/firebase_providers.dart';
import 'package:catalyst/features/community/data/message_repository.dart';
import 'package:catalyst/features/community/data/team_repository.dart';
import 'package:catalyst/features/community/domain/team.dart';
import 'package:catalyst/features/community/domain/team_member.dart';
import 'package:catalyst/features/community/presentation/providers/community_providers.dart';
import 'package:catalyst/features/community/presentation/widgets/chat_bubble.dart';
import 'package:catalyst/features/profile/data/profile_repository.dart';
import 'package:catalyst/features/profile/presentation/screens/profile_screen.dart';
import 'package:catalyst/features/auth/domain/app_user.dart';

import 'package:catalyst/features/tasks/data/task_repository.dart';
import 'package:catalyst/features/tasks/domain/task.dart';
import 'package:catalyst/features/tasks/presentation/providers/task_providers.dart';
import 'package:catalyst/features/tasks/presentation/widgets/create_task_sheet.dart';

import 'package:catalyst/features/matching/presentation/providers/matching_providers.dart';
import 'package:catalyst/features/matching/algorithm/recommendation_engine.dart';
import 'package:catalyst/features/matching/presentation/screens/teammate_search_screen.dart';
import 'package:catalyst/features/auth/presentation/providers/auth_provider.dart';
import 'package:catalyst/features/notifications/data/notification_repository.dart';
import 'package:catalyst/features/community/presentation/screens/edit_team_screen.dart';
import 'package:catalyst/features/community/presentation/screens/direct_chat_screen.dart';
import 'package:catalyst/features/follow/presentation/widgets/follow_button.dart';

class TeamDashboardScreen extends ConsumerWidget {
  const TeamDashboardScreen({super.key, required this.teamId});

  final String teamId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final teamAsync = ref.watch(teamProvider(teamId));
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return teamAsync.when(
      loading: () => const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      ),
      error: (e, _) => Scaffold(
        body: Center(child: Text('Error: $e')),
      ),
      data: (team) {
        if (team == null) {
          return const Scaffold(
            body: Center(child: Text('Team not found')),
          );
        }
        return _TeamDashboard(team: team, isDark: isDark);
      },
    );
  }
}

class _TeamDashboard extends ConsumerWidget {
  const _TeamDashboard({required this.team, required this.isDark});
  final Team team;
  final bool isDark;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final currentUser = ref.watch(authStateProvider).value;
    final isLeader = currentUser?.uid == team.leaderId;

    const tabCount = 3;

    return DefaultTabController(
      length: tabCount,
      initialIndex: 0,
      child: Scaffold(
        appBar: AppBar(
          title: Text(team.name),
          flexibleSpace: FlexibleSpaceBar(
            background: Container(
              decoration: BoxDecoration(
                gradient: isDark ? AppGradients.darkCard : AppGradients.primary,
              ),
            ),
          ),
          actions: [
            // Copy join code
            IconButton(
              onPressed: () {
                Clipboard.setData(ClipboardData(text: team.joinCode));
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Join code copied: ${team.joinCode}'),
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              icon: const Icon(Icons.copy_rounded),
              tooltip: 'Copy join code',
            ),
          ],
          bottom: TabBar(
            labelColor: isDark ? AppColors.accentDark : AppColors.accent,
            unselectedLabelColor:
                isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
            indicatorColor: isDark ? AppColors.accentDark : AppColors.accent,
            indicatorWeight: 3,
            tabs: [
              const Tab(icon: Icon(Icons.dashboard_outlined), text: 'Dashboard'),
              const Tab(icon: Icon(Icons.chat_rounded), text: 'Chat'),
              const Tab(icon: Icon(Icons.timeline_rounded), text: 'Board'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _DashboardTab(team: team, isDark: isDark),
            _ChatTab(teamId: team.id, isDark: isDark),
            _TimelineTab(isDark: isDark, theme: theme, teamId: team.id, isLeader: isLeader),
          ],
        ),
      ),
    );
  }
}

// ── Dashboard Tab ──────────────────────────────────────────────────

class _DashboardTab extends ConsumerWidget {
  const _DashboardTab({required this.team, required this.isDark});
  final Team team;
  final bool isDark;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final currentUid = ref.watch(authStateProvider).value?.uid;
    final isLeader = currentUid == team.leaderId;

    return RefreshIndicator(
      onRefresh: () => ref.refresh(teamProvider(team.id).future),
      child: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 1. Team Overview (Snapshot)
          _TeamOverviewSection(team: team, isDark: isDark, theme: theme),
          const SizedBox(height: 20),

          // 2. Progress & Tasks (Visual Status)
          _TasksProgressSection(team: team, isDark: isDark, theme: theme),
          const SizedBox(height: 24),

          // 3. Members Section (Management)
          _SectionHeader(title: 'Team Members', icon: Icons.group_rounded),
          const SizedBox(height: 12),
          _MembersSection(team: team, isDark: isDark, isLeader: isLeader),
          const SizedBox(height: 24),

          // 4. Team Requirements & Skills Coverage
          _SectionHeader(title: 'Role Requirements', icon: Icons.psychology_rounded),
          const SizedBox(height: 12),
          _RequirementsSection(team: team, isDark: isDark, theme: theme),
          if (!isLeader) ...[
            const SizedBox(height: 32),
            _LeaveTeamButton(team: team),
          ],
          const SizedBox(height: 24),

          // 5. Recommended Members (Algorithm integration)
          if (isLeader) ...[
            _SectionHeader(
              title: 'Recommended for your Team',
              icon: Icons.recommend_rounded,
              action: TextButton(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (c) => TeammateSearchScreen(team: team)),
                ),
                child: const Text('View All'),
              ),
            ),
            const SizedBox(height: 12),
            _RecommendedSection(team: team, isDark: isDark, theme: theme),
            const SizedBox(height: 24),
          ],

          // 6. Settings (Leader Only)
          if (isLeader) ...[
            _SectionHeader(title: 'Team Management', icon: Icons.settings_rounded),
            const SizedBox(height: 12),
            _SettingsSection(team: team, isDark: isDark, theme: theme),
          ],

          const SizedBox(height: 100),
        ],
      ),
    );
  }
}

// ── 1. Team Overview Card ──────────────────────────────────────────

class _TeamOverviewSection extends StatelessWidget {
  const _TeamOverviewSection({required this.team, required this.isDark, required this.theme});
  final Team team;
  final bool isDark;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    final memberCount = team.currentComposition.values.fold(0, (a, b) => a + b) + 1;
    final totalSlots = team.roleRequirements.values.fold(0, (a, b) => a + b) + 1;

    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: isDark ? AppGradients.darkCard : AppGradients.primary,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10, offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Text(
                  'ACTIVE',
                  style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold),
                ),
              ),
              const Spacer(),
              Text(
                '$memberCount/$totalSlots Members',
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            team.name,
            style: theme.textTheme.headlineMedium?.copyWith(color: Colors.white, fontWeight: FontWeight.bold),
          ),
          if (team.description != null) ...[
            const SizedBox(height: 6),
            Text(
              team.description!,
              style: theme.textTheme.bodyMedium?.copyWith(color: Colors.white70),
            ),
          ],
          const SizedBox(height: 16),
          _InfoChip(icon: Icons.vpn_key_rounded, label: 'Code: ${team.joinCode}'),
        ],
      ),
    );
  }
}

// ── 2. Progress Section ────────────────────────────────────────────

class _TasksProgressSection extends ConsumerWidget {
  const _TasksProgressSection({required this.team, required this.isDark, required this.theme});
  final Team team;
  final bool isDark;
  final ThemeData theme;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasksAsync = ref.watch(tasksStreamProvider(team.id));

    return tasksAsync.when(
      data: (tasks) {
        final total = tasks.length;
        final completed = tasks.where((t) => t.status == 'completed').length;
        final progress = total == 0 ? 0.0 : completed / total;

        return Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : AppColors.lightCard,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: isDark ? AppColors.darkDivider : AppColors.lightDivider),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Progress', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                  Text('${(progress * 100).round()}%', style: theme.textTheme.titleMedium?.copyWith(color: AppColors.accent)),
                ],
              ),
              const SizedBox(height: 12),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 8,
                  backgroundColor: isDark ? Colors.white10 : Colors.black12,
                  valueColor: const AlwaysStoppedAnimation(AppColors.accent),
                ),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  _TaskStat(label: 'Total', count: total, color: Colors.blue),
                  const SizedBox(width: 16),
                  _TaskStat(label: 'Done', count: completed, color: Colors.green),
                  const SizedBox(width: 16),
                  _TaskStat(label: 'Planned', count: total - completed, color: Colors.orange),
                ],
              ),
              if (tasks.isNotEmpty) ...[
                const Divider(height: 24),
                ...tasks.take(2).map((t) => ListTile(
                      contentPadding: EdgeInsets.zero,
                      dense: true,
                      leading: Icon(
                        t.status == 'completed' ? Icons.check_circle_rounded : Icons.radio_button_unchecked,
                        color: t.status == 'completed' ? Colors.green : Colors.grey,
                        size: 20,
                      ),
                      title: Text(t.title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
                      subtitle: Text(
                        t.assignedTo.isEmpty ? 'Unassigned' : t.assignedTo.join(', '),
                        style: const TextStyle(fontSize: 11),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    )),
                TextButton(
                  onPressed: () => DefaultTabController.of(context).animateTo(2),
                  child: const Text('View All Tasks', style: TextStyle(fontSize: 12)),
                ),
              ],
            ],
          ),
        );
      },
      loading: () => const SizedBox(height: 100),
      error: (_, __) => const SizedBox(),
    );
  }
}

class _TaskStat extends StatelessWidget {
  const _TaskStat({required this.label, required this.count, required this.color});
  final String label;
  final int count;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(width: 8, height: 8, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 6),
        Text('$count $label', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
      ],
    );
  }
}

// ── 3. Members List Section ───────────────────────────────────────

class _MembersSection extends ConsumerWidget {
  const _MembersSection({required this.team, required this.isDark, required this.isLeader});
  final Team team;
  final bool isDark;
  final bool isLeader;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final membersAsync = ref.watch(teamMembersProvider(team.id));
    final theme = Theme.of(context);

    return membersAsync.when(
      data: (members) => Column(
        children: members.map((m) => _MemberRow(
          member: m, 
          team: team, 
          isDark: isDark, 
          isCurrentUserLeader: isLeader,
          theme: theme,
        )).toList(),
      ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (_, __) => const SizedBox(),
    );
  }
}

class _MemberRow extends ConsumerWidget {
  const _MemberRow({
    required this.member, 
    required this.team, 
    required this.isDark, 
    required this.isCurrentUserLeader,
    required this.theme,
  });
  final TeamMember member;
  final Team team;
  final bool isDark;
  final bool isCurrentUserLeader;
  final ThemeData theme;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(profileProvider(member.userId));
    final isLeader = member.userId == team.leaderId;
    final currentUid = ref.watch(authStateProvider).value?.uid;
    final isMe = member.userId == currentUid;

    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkSurface : AppColors.lightBg,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            // ── Tappable avatar + name → opens ProfileScreen ──
            Expanded(
              child: InkWell(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ProfileScreen(
                        userId: isMe ? null : member.userId,
                        teamForSynergy: isMe ? null : team,
                      ),
                    ),
                  );
                },
                borderRadius: BorderRadius.circular(8),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 2),
                  child: Row(
                    children: [
                      userAsync.maybeWhen(
                        data: (u) => CircleAvatar(
                          backgroundImage: u?.photoUrl != null ? NetworkImage(u!.photoUrl!) : null,
                          child: u?.photoUrl == null ? const Icon(Icons.person) : null,
                        ),
                        orElse: () => const CircleAvatar(child: CircularProgressIndicator()),
                      ),
                      const SizedBox(width: 12),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          userAsync.maybeWhen(
                            data: (u) => Text(
                              u?.displayName ?? 'Anonymous',
                              style: theme.textTheme.titleSmall,
                            ),
                            orElse: () => const Text('Loading...'),
                          ),
                          Text(isLeader ? 'Leader' : member.role, style: theme.textTheme.bodySmall),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // ── Action buttons ──────────────────────────────────
            if (isLeader)
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 4),
                child: Icon(Icons.verified_user_rounded, color: AppColors.accent, size: 20),
              ),

            // Follow button (only visible for other users, not self)
            if (!isMe)
              userAsync.maybeWhen(
                data: (u) => u != null && !u.isAdmin
                    ? FollowButton(
                        targetUid: member.userId,
                        targetName: u.displayName ?? member.userId,
                        targetPhotoUrl: u.photoUrl,
                      )
                    : const SizedBox.shrink(),
                orElse: () => const SizedBox.shrink(),
              ),

            // DM button (only for other users)
            if (!isMe)
              IconButton(
                onPressed: () async {
                  if (currentUid != null) {
                    final roomId = ref.read(messageRepositoryProvider).getDMRoomId(currentUid, member.userId);
                    final AppUser? otherUser = await ref.read(profileProvider(member.userId).future);
                    if (context.mounted && otherUser != null) {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (ctx) => DirectChatScreen(
                            roomId: roomId,
                            otherUser: otherUser,
                          ),
                        ),
                      );
                    }
                  }
                },
                icon: const Icon(Icons.chat_bubble_outline_rounded, color: AppColors.accent, size: 20),
              ),

            // Remove button (leader only, not self)
            if (isCurrentUserLeader && !isLeader)
              IconButton(
                onPressed: () async {
                  final confirm = await showDialog<bool>(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: const Text('Remove Member?'),
                      content: const Text('Are you sure you want to remove this member from the team?'),
                      actions: [
                        TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
                        TextButton(
                          onPressed: () => Navigator.pop(ctx, true),
                          style: TextButton.styleFrom(foregroundColor: Colors.redAccent),
                          child: const Text('Remove'),
                        ),
                      ],
                    ),
                  );

                  if (confirm == true) {
                    await ref.read(teamRepositoryProvider).leaveTeam(
                      teamId: team.id,
                      userId: member.userId,
                    );
                    ref.invalidate(teamMembersProvider(team.id));
                    ref.invalidate(teamProvider(team.id));
                  }
                },
                icon: const Icon(Icons.person_remove_rounded, color: Colors.redAccent, size: 20),
              ),
          ],
        ),
      ),
    );
  }
}

// ── 4. Requirements Section ───────────────────────────────────────

class _RequirementsSection extends StatelessWidget {
  const _RequirementsSection({required this.team, required this.isDark, required this.theme});
  final Team team;
  final bool isDark;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    if (team.roleRequirements.isEmpty) {
      return const Text('No specific roles defined');
    }
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: team.roleRequirements.entries.map((e) {
        final role = e.key;
        final ideal = e.value;
        final current = team.currentComposition[role] ?? 0;
        final isComplete = current >= ideal;

        return Container(
          width: (MediaQuery.of(context).size.width - 42) / 2,
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : Colors.grey.shade100,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: isComplete ? Colors.green.withOpacity(0.3) : Colors.transparent),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(role, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
              const SizedBox(height: 4),
              Text('$current / $ideal Filled', style: TextStyle(
                color: isComplete ? Colors.green : Colors.orange,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              )),
              const SizedBox(height: 6),
              LinearProgressIndicator(
                value: ideal == 0 ? 1.0 : current / ideal,
                minHeight: 4,
                backgroundColor: isDark ? Colors.white10 : Colors.black12,
                valueColor: AlwaysStoppedAnimation(isComplete ? Colors.green : Colors.orange),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

// ── 5. Recommended Section ────────────────────────────────────────

class _RecommendedSection extends ConsumerWidget {
  const _RecommendedSection({required this.team, required this.isDark, required this.theme});
  final Team team;
  final bool isDark;
  final ThemeData theme;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final recommendsAsync = ref.watch(allCandidatesProvider(team.id));

    return recommendsAsync.when(
      data: (rec) {
        if (rec.isEmpty) return const Text('No matches found yet.');
        return SizedBox(
          height: 140,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: rec.length.clamp(0, 5),
            itemBuilder: (ctx, i) {
              final r = rec[i];
              return Container(
                width: 200,
                margin: const EdgeInsets.only(right: 12),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: isDark ? AppColors.darkCard : AppColors.lightCard,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: AppColors.accent.withOpacity(0.2)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 12,
                          backgroundImage: r.candidate.photoUrl != null ? NetworkImage(r.candidate.photoUrl!) : null,
                        ),
                        const SizedBox(width: 8),
                        Expanded(child: Text(r.candidate.displayName ?? 'Recruit', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12), maxLines: 1)),
                        const Icon(Icons.star_rounded, color: Colors.amber, size: 14),
                        Text(r.percentLabel, style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Expanded(child: Text(r.explanation.split('\n').first, style: const TextStyle(fontSize: 10), maxLines: 2, overflow: TextOverflow.ellipsis)),
                    const SizedBox(height: 8),
                    SizedBox(
                      width: double.infinity,
                      height: 24,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(padding: EdgeInsets.zero),
                        onPressed: () async {
                          try {
                            await ref.read(notificationRepositoryProvider).createNotification(
                              userId: r.candidate.uid,
                              type: 'team_invite',
                              title: 'Team Invitation',
                              body: 'You have been invited to join ${team.name} as ${r.bestRole ?? 'Member'}',
                              refId: '${r.candidate.uid}:${team.joinCode}:${r.bestRole ?? 'Member'}',
                            );
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Invitation sent to ${r.candidate.displayName}!'),
                                  behavior: SnackBarBehavior.floating,
                                  backgroundColor: AppColors.accent,
                                ),
                              );
                            }
                          } catch (e) {
                            if (context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Error: $e'),
                                  backgroundColor: Colors.red,
                                ),
                              );
                            }
                          }
                        }, 
                        child: const Text('Invite', style: TextStyle(fontSize: 10)),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
      loading: () => const CircularProgressIndicator(),
      error: (_, __) => const SizedBox(),
    );
  }
}

class _LeaveTeamButton extends ConsumerWidget {
  const _LeaveTeamButton({required this.team});
  final Team team;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return OutlinedButton.icon(
      onPressed: () => _confirmLeave(context, ref),
      icon: const Icon(Icons.exit_to_app_rounded, color: Colors.red),
      label: const Text('Leave Team', style: TextStyle(color: Colors.red)),
      style: OutlinedButton.styleFrom(
        side: const BorderSide(color: Colors.red),
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    );
  }

  void _confirmLeave(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Leave Team?'),
        content: Text('Are you sure you want to leave ${team.name}?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('Cancel')),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () async {
              final user = ref.read(authStateProvider).value;
              if (user != null) {
                await ref.read(teamRepositoryProvider).leaveTeam(
                  teamId: team.id,
                  userId: user.uid,
                );
                ref.invalidate(userTeamsProvider);
                if (context.mounted) {
                  Navigator.pop(ctx); // Close dialog
                  Navigator.pop(context); // Go back to community screen
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Left ${team.name}')),
                  );
                }
              }
            },
            child: const Text('Leave'),
          ),
        ],
      ),
    );
  }
}

// ── 6. Settings Section ───────────────────────────────────────────

class _SettingsSection extends ConsumerWidget {
  const _SettingsSection({required this.team, required this.isDark, required this.theme});
  final Team team;
  final bool isDark;
  final ThemeData theme;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Column(
      children: [
        _SettingsTile(
          icon: Icons.admin_panel_settings_rounded, 
          title: 'Open Management Dashboard',
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => EditTeamScreen(team: team)),
          ),
        ),
      ],
    );
  }
}

class _SettingsTile extends StatelessWidget {
  const _SettingsTile({required this.icon, required this.title, required this.onTap, this.isDestructive = false});
  final IconData icon;
  final String title;
  final VoidCallback onTap;
  final bool isDestructive;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: isDestructive ? Colors.redAccent : null),
      title: Text(title, style: TextStyle(color: isDestructive ? Colors.redAccent : null)),
      trailing: const Icon(Icons.chevron_right_rounded),
      onTap: onTap,
    );
  }
}

// ── Shared Helpers ────────────────────────────────────────────────

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.icon, this.action});
  final String title;
  final IconData icon;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppColors.accent),
        const SizedBox(width: 8),
        Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        const Spacer(),
        if (action != null) action!,
      ],
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: Colors.white70),
        const SizedBox(width: 4),
        Text(label, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500)),
      ],
    );
  }
}


// ── Chat Tab ──────────────────────────────────────────────────────

class _ChatTab extends ConsumerStatefulWidget {
  const _ChatTab({required this.teamId, required this.isDark});
  final String teamId;
  final bool isDark;

  @override
  ConsumerState<_ChatTab> createState() => _ChatTabState();
}

class _ChatTabState extends ConsumerState<_ChatTab> {
  final _messageCtrl = TextEditingController();
  final _scrollCtrl = ScrollController();

  @override
  void dispose() {
    _messageCtrl.dispose();
    _scrollCtrl.dispose();
    super.dispose();
  }

  void _sendMessage() async {
    final text = _messageCtrl.text.trim();
    if (text.isEmpty) return;

    final user = ref.read(currentUserProvider).value;
    if (user == null) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Wait for profile to load...')),
        );
      }
      return;
    }

    final repo = ref.read(messageRepositoryProvider);
    final teamId = widget.teamId;
    final senderId = user.uid;
    final senderName = user.displayName;
    final senderPhotoUrl = user.photoUrl;

    _messageCtrl.clear();

    try {
      await repo.sendMessage(
        chatId: teamId,
        senderId: senderId,
        senderName: senderName,
        senderPhotoUrl: senderPhotoUrl,
        text: text,
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Failed to send: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final messagesAsync = ref.watch(messagesStreamProvider(widget.teamId));
    final theme = Theme.of(context);
    final currentUid = ref.watch(authStateProvider).value?.uid;

    return Column(
      children: [
        // ── Message list ──
        Expanded(
          child: messagesAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.error_outline_rounded, color: Colors.red, size: 48),
                  const SizedBox(height: 16),
                  Text('Chat unavailable', style: theme.textTheme.titleMedium),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Text(
                      e.toString(),
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () => ref.invalidate(messagesStreamProvider(widget.teamId)),
                    child: const Text('Retry'),
                  ),
                ],
              ),
            ),
            data: (messages) {
              if (messages.isEmpty) {
                return Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.chat_bubble_outline_rounded,
                        size: 48,
                        color: widget.isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.lightTextSecondary,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'No messages yet',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: widget.isDark
                              ? AppColors.darkTextSecondary
                              : AppColors.lightTextSecondary,
                        ),
                      ),
                      Text(
                        'Say hello to your team!',
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                );
              }

              // Auto-scroll to bottom on new messages
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (_scrollCtrl.hasClients) {
                  _scrollCtrl.animateTo(
                    _scrollCtrl.position.maxScrollExtent,
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.easeOut,
                  );
                }
              });

              return ListView.builder(
                controller: _scrollCtrl,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 8,
                ),
                itemCount: messages.length,
                itemBuilder: (ctx, index) {
                  final msg = messages[index];
                  return ChatBubble(
                    text: msg.text,
                    senderName: msg.senderId == 'system'
                        ? 'System'
                        : (msg.senderName ?? msg.senderId.substring(0, 8)),
                    isMe: msg.senderId == currentUid,
                    isSystem: msg.type == 'system',
                    senderPhotoUrl: msg.senderPhotoUrl,
                    timestamp: msg.sentAt,
                  );
                },
              );
            },
          ),
        ),

        // ── Message input ──
        Container(
          padding: const EdgeInsets.fromLTRB(12, 8, 8, 12),
          decoration: BoxDecoration(
            color: widget.isDark ? AppColors.darkSurface : Colors.white,
            border: Border(
              top: BorderSide(
                color: widget.isDark
                    ? AppColors.darkDivider
                    : AppColors.lightDivider,
              ),
            ),
          ),
          child: SafeArea(
            top: false,
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _messageCtrl,
                    decoration: InputDecoration(
                      hintText: 'Type a message...',
                      filled: true,
                      fillColor: widget.isDark
                          ? AppColors.darkCard
                          : AppColors.lightBg,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(24),
                        borderSide: BorderSide.none,
                      ),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                    ),
                    textInputAction: TextInputAction.send,
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  decoration: BoxDecoration(
                    gradient: AppGradients.accent,
                    shape: BoxShape.circle,
                  ),
                  child: IconButton(
                    onPressed: _sendMessage,
                    icon: const Icon(Icons.send_rounded, color: Colors.white),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ── Timeline Tab (placeholder for Phase 5: Tasks) ─────────────────

class _TimelineTab extends ConsumerWidget {
  const _TimelineTab({required this.isDark, required this.theme, required this.teamId, required this.isLeader});
  final bool isDark;
  final ThemeData theme;
  final String teamId;
  final bool isLeader;

  void _updateStatus(BuildContext context, WidgetRef ref, String taskId, String newStatus) async {
    try {
      await ref.read(taskRepositoryProvider).updateTaskStatus(teamId, taskId, newStatus);
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to update: $e'), backgroundColor: Colors.red),
        );
      }
    }
  }

  void _deleteTask(BuildContext context, WidgetRef ref, String taskId) async {
    try {
      await ref.read(taskRepositoryProvider).deleteTask(teamId, taskId);
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to delete: $e'), backgroundColor: Colors.red),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasksAsync = ref.watch(tasksStreamProvider(teamId));

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: isLeader ? FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (ctx) => CreateTaskSheet(teamId: teamId),
          );
        },
        child: const Icon(Icons.add_task),
      ) : null,
      body: tasksAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (e, _) => Center(child: Text('Error: $e')),
        data: (tasks) {
          if (tasks.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.check_circle_outline_rounded,
                    size: 64,
                    color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'No tasks yet',
                    style: theme.textTheme.headlineSmall?.copyWith(
                      color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Tap the button to create a task',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                    ),
                  ),
                ],
              ),
            );
          }

          final statuses = ['not_started', 'in_progress', 'completed'];
          final statusLabels = {
            'not_started': 'To Do',
            'in_progress': 'In Progress',
            'completed': 'Done',
          };

          return ListView.builder(
            padding: const EdgeInsets.all(16).copyWith(bottom: 80),
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              final task = tasks[index];
              return Card(
                color: isDark ? AppColors.darkCard : AppColors.lightBg,
                margin: const EdgeInsets.only(bottom: 12),
                child: ListTile(
                  title: Text(task.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: task.description?.isNotEmpty == true ? Text(task.description!) : null,
                  trailing: isLeader ? PopupMenuButton<String>(
                    initialValue: task.status,
                    onSelected: (val) {
                      if (val == 'delete') {
                        _deleteTask(context, ref, task.id);
                      } else {
                        _updateStatus(context, ref, task.id, val);
                      }
                    },
                    itemBuilder: (ctx) => [
                      ...statuses.map((s) => PopupMenuItem(
                            value: s,
                            child: Text('Mark as ${statusLabels[s]}'),
                          )),
                      const PopupMenuDivider(),
                      const PopupMenuItem(
                        value: 'delete',
                        child: Text('Delete Task', style: TextStyle(color: Colors.red)),
                      ),
                    ],
                  ) : null,
                  leading: CircleAvatar(
                    backgroundColor: task.status == 'completed'
                        ? Colors.green.withValues(alpha: 0.2)
                        : task.status == 'in_progress'
                            ? Colors.orange.withValues(alpha: 0.2)
                            : Colors.grey.withValues(alpha: 0.2),
                    child: Icon(
                      task.status == 'completed'
                          ? Icons.check_circle_rounded
                          : task.status == 'in_progress'
                              ? Icons.run_circle_rounded
                              : Icons.radio_button_unchecked_rounded,
                      color: task.status == 'completed'
                          ? Colors.green
                          : task.status == 'in_progress'
                              ? Colors.orange
                              : Colors.grey,
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
