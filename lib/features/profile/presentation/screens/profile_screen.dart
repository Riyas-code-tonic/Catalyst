import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_gradients.dart';
import '../../../../core/theme/theme_provider.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../auth/domain/app_user.dart';
import '../../data/profile_repository.dart';
import '../../domain/user_skill.dart';
import '../../../community/presentation/providers/community_providers.dart';
import '../../../community/presentation/screens/team_dashboard_screen.dart';
import '../../../community/domain/team.dart';
import '../../../matching/algorithm/recommendation_engine.dart';
import '../../../follow/presentation/providers/follow_providers.dart';
import '../../../follow/presentation/widgets/follow_button.dart';
import '../../../follow/presentation/screens/followers_following_screen.dart';
import '../../../follow/presentation/screens/follow_requests_screen.dart';
import 'edit_profile_screen.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key, this.userId, this.teamForSynergy});
  
  final String? userId; // If null, show current user
  final Team? teamForSynergy; // If provided, show synergy score

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final isMe = userId == null;
    
    final userAsync = isMe 
        ? ref.watch(currentUserProvider)
        : ref.watch(profileProvider(userId!));

    return userAsync.when(
      data: (user) {
        if (user == null) {
          return const Scaffold(body: Center(child: Text('User not found')));
        }
        final uid = user.uid;

        return Scaffold(
          body: CustomScrollView(
            slivers: [
              // 1. Header & Basic Info
              _SliverProfileHeader(user: user, isDark: isDark, theme: theme, isMe: isMe),

              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    // Social Stats (followers / following)
                    _SocialStatsRow(uid: uid, isDark: isDark, theme: theme, isMe: isMe, user: user),
                    const SizedBox(height: 24),

                    // 6. Synergy Score (Only if team context provided)
                    if (teamForSynergy != null) ...[
                      _SynergyScoreSection(user: user, team: teamForSynergy!, isDark: isDark, theme: theme),
                      const SizedBox(height: 24),
                    ],

                    // 1 & 2. Identity & Academic
                    _IdentityQuickSection(user: user, isDark: isDark, theme: theme),
                    const SizedBox(height: 24),

                    // 4. Skills DNA
                    _SkillDnaDetailed(uid: uid, isDark: isDark, theme: theme),
                    const SizedBox(height: 24),

                    // 5. Preferences
                    _PreferencesSection(user: user, isDark: isDark, theme: theme),
                    const SizedBox(height: 24),

                    // 7. Activity
                    _ActivitySection(user: user, isDark: isDark, theme: theme),
                    const SizedBox(height: 24),

                    // Optional: Teams list (Contextual)
                    _TeamsSection(uid: uid, isDark: isDark, theme: theme),
                    const SizedBox(height: 24),

                    // 9. Actions (Only if viewing self)
                    if (isMe) ...[
                      _ActionsSection(user: user, isDark: isDark, theme: theme),
                      const SizedBox(height: 24),
                    ],

                    // 9b. Stats
                    _StatsGrid(uid: uid, isDark: isDark, theme: theme),
                    
                    const SizedBox(height: 100),
                  ]),
                ),
              ),
            ],
          ),
        );
      },
      loading: () => const Scaffold(body: Center(child: CircularProgressIndicator())),
      error: (e, __) => Scaffold(body: Center(child: Text('Error: $e'))),
    );
  }
}

// ── 6. Synergy Score Section ─────────────────────────────────────

class _SynergyScoreSection extends ConsumerWidget {
  const _SynergyScoreSection({required this.user, required this.team, required this.isDark, required this.theme});
  final AppUser user;
  final Team team;
  final bool isDark;
  final ThemeData theme;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final skillsAsync = ref.watch(userSkillsProvider(user.uid));

    return skillsAsync.when(
      data: (skills) {
        final rec = RecommendationEngine.scoreSingle(
          team: team,
          candidate: user,
          candidateSkills: skills,
        );

        return Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: AppGradients.accent,
            borderRadius: BorderRadius.circular(24),
            boxShadow: [BoxShadow(color: AppColors.accent.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 4))],
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Synergy Match', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18)),
                      Text('How well this user fits your team', style: TextStyle(color: Colors.white70, fontSize: 11)),
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(20)),
                    child: Text(rec.percentLabel, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.check_circle_outline_rounded, color: Colors.white, size: 16),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      rec.explanation.split('\n').first, // Just the primary reason for brief view
                      style: const TextStyle(color: Colors.white, fontSize: 13),
                    ),
                  ),
                ],
              ),
            ],
          ),
        );
      },
      loading: () => Container(height: 80, alignment: Alignment.center, child: const CircularProgressIndicator(color: Colors.white)),
      error: (_, __) => const SizedBox(),
    );
  }
}

// ── 1. Header (Identity Layer) ────────────────────────────────────

class _SliverProfileHeader extends StatelessWidget {
  const _SliverProfileHeader({required this.user, required this.isDark, required this.theme, required this.isMe});
  final AppUser user;
  final bool isDark;
  final ThemeData theme;
  final bool isMe;

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 340,
      pinned: true,
      backgroundColor: isDark ? AppColors.darkSurface : AppColors.lightBg,
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          children: [
            Container(height: 200, decoration: BoxDecoration(gradient: isDark ? AppGradients.darkCard : AppGradients.primary)),
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _ProfileAvatarLarge(user: user, isDark: isDark),
                    const SizedBox(height: 12),
                    Text(user.displayName ?? 'Catalyst User', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (user.rolePrimary != null) _RoleBadge(role: user.rolePrimary!),
                        if (user.gender != null) ...[
                          const SizedBox(width: 8),
                          _RoleBadge(role: user.gender!, isGender: true),
                        ],
                      ],
                    ),
                    const SizedBox(height: 12),
                    if (user.bio != null)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 40),
                        child: Text(
                          user.bio!,
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      actions: isMe
          ? [ _ProfileOptionsMenu(isDark: isDark, user: user) ]
          : [
              // Follow button for other users' profiles
              Padding(
                padding: const EdgeInsets.only(right: 8),
                child: FollowButton(
                  targetUid: user.uid,
                  targetName: user.displayName ?? 'User',
                  targetPhotoUrl: user.photoUrl,
                ),
              ),
            ],
    );
  }
}

// ── Shared UI Sub-Widgets ─────────────────────────────────────────

class _ProfileAvatarLarge extends StatelessWidget {
  const _ProfileAvatarLarge({required this.user, required this.isDark});
  final AppUser user;
  final bool isDark;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(4),
    decoration: const BoxDecoration(gradient: AppGradients.accent, shape: BoxShape.circle),
    child: CircleAvatar(
      radius: 48,
      backgroundColor: isDark ? AppColors.darkSurface : Colors.white,
      backgroundImage: user.photoUrl != null ? NetworkImage(user.photoUrl!) : null,
      child: user.photoUrl == null ? const Icon(Icons.person, size: 40) : null,
    ),
  );
}

class _RoleBadge extends StatelessWidget {
  const _RoleBadge({required this.role, this.isGender = false});
  final String role;
  final bool isGender;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
    decoration: BoxDecoration(
      color: (isGender ? Colors.blue : AppColors.accent).withOpacity(0.1), 
      borderRadius: BorderRadius.circular(20), 
      border: Border.all(color: (isGender ? Colors.blue : AppColors.accent).withOpacity(0.3))
    ),
    child: Text(role.toUpperCase(), style: TextStyle(color: isGender ? Colors.blue : AppColors.accent, fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 0.5)),
  );
}

class _SmallTag extends StatelessWidget {
  const _SmallTag({required this.label, required this.isDark});
  final String label;
  final bool isDark;
  @override
  Widget build(BuildContext context) => Chip(
    label: Text(label, style: const TextStyle(fontSize: 11)),
    backgroundColor: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.05),
    side: BorderSide.none,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    visualDensity: VisualDensity.compact,
  );
}

class _IdentityQuickSection extends StatelessWidget {
  const _IdentityQuickSection({required this.user, required this.isDark, required this.theme});
  final AppUser user;
  final bool isDark;
  final ThemeData theme;
  @override
  Widget build(BuildContext context) => Column(
    children: [
      Row(children: [
        _InfoCard(icon: Icons.school_rounded, title: 'College', value: user.college ?? 'Not set', isDark: isDark),
        const SizedBox(width: 12),
        _InfoCard(icon: Icons.code_rounded, title: 'GitHub Username', value: user.github != null ? '@${user.github}' : 'Not set', isDark: isDark),
      ]),
      if (user.tags.isNotEmpty) ...[
        const SizedBox(height: 16),
        SizedBox(
          height: 32,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            scrollDirection: Axis.horizontal,
            itemCount: user.tags.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (ctx, i) => _SmallTag(label: user.tags[i], isDark: isDark),
          ),
        ),
      ]
    ],
  );
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.icon, required this.title, required this.value, required this.isDark});
  final IconData icon;
  final String title;
  final String value;
  final bool isDark;
  @override
  Widget build(BuildContext context) => Expanded(
    child: Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(color: isDark ? AppColors.darkCard : AppColors.lightCard, borderRadius: BorderRadius.circular(20), border: Border.all(color: isDark ? AppColors.darkDivider : AppColors.lightDivider)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: AppColors.accent),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(fontSize: 11, color: Colors.grey)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13), maxLines: 1, overflow: TextOverflow.ellipsis),
        ],
      ),
    ),
  );
}

class _SkillDnaDetailed extends ConsumerWidget {
  const _SkillDnaDetailed({required this.uid, required this.isDark, required this.theme});
  final String uid;
  final bool isDark;
  final ThemeData theme;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final skillsAsync = ref.watch(userSkillsProvider(uid));
    
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const _HeadedTitle(title: 'Skill DNA', icon: Icons.auto_graph_rounded),
      const SizedBox(height: 4),
      const Text(
        'Visual representation of your technical stack',
        style: TextStyle(fontSize: 11, color: Colors.grey),
      ),
      const SizedBox(height: 16),
      Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCard : AppColors.lightCard,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(
            color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
          ),
          boxShadow: [
            if (!isDark)
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
          ],
        ),
        child: skillsAsync.when(
          data: (skills) {
            if (skills.isEmpty) return const Center(child: Text('No skills recorded.'));

            // DEDUPLICATION: Group by skill name and take the max rating
            final uniqueSkills = <String, UserSkill>{};
            for (final s in skills) {
              final name = s.skill.trim();
              if (!uniqueSkills.containsKey(name) || uniqueSkills[name]!.rating < s.rating) {
                uniqueSkills[name] = s;
              }
            }
            final displaySkills = uniqueSkills.values.toList()
              ..sort((a, b) => b.rating.compareTo(a.rating)); // Sort by rating

            return LayoutBuilder(
              builder: (context, constraints) {
                final isGrid = displaySkills.length >= 4;
                final itemWidth = isGrid ? (constraints.maxWidth - 20) / 2 : constraints.maxWidth;
                
                return Wrap(
                  spacing: 20,
                  runSpacing: 16,
                  children: displaySkills.map((s) => SizedBox(
                    width: itemWidth,
                    child: _SkillBar(skill: s, isDark: isDark),
                  )).toList(),
                );
              },
            );
          },
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (_, __) => const SizedBox(),
        ),
      ),
    ]);
  }
}

class _SkillBar extends StatelessWidget {
  const _SkillBar({required this.skill, required this.isDark});
  final UserSkill skill;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final normalizedRating = (skill.rating / 10).clamp(0.0, 1.0);
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                skill.skill,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 13,
                  letterSpacing: 0.2,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: AppColors.accent.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(6),
              ),
              child: Text(
                '${skill.rating}/10',
                style: const TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  color: AppColors.accent,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Stack(
          children: [
            Container(
              height: 6,
              decoration: BoxDecoration(
                color: isDark ? Colors.white10 : Colors.black.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(3),
              ),
            ),
            FractionallySizedBox(
              widthFactor: normalizedRating,
              child: Container(
                height: 6,
                decoration: BoxDecoration(
                  gradient: AppGradients.accent,
                  borderRadius: BorderRadius.circular(3),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.accent.withValues(alpha: 0.3),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _PreferencesSection extends StatelessWidget {
  const _PreferencesSection({required this.user, required this.isDark, required this.theme});
  final AppUser user;
  final bool isDark;
  final ThemeData theme;
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    const _HeadedTitle(title: 'Preferences', icon: Icons.tune_rounded),
    const SizedBox(height: 12),
    _IconInfoTile(icon: Icons.bolt_rounded, label: 'Commitment', value: user.commitment ?? 'moderate', isDark: isDark),
    _IconInfoTile(icon: Icons.schedule_rounded, label: 'Working Time', value: user.availability ?? 'anytime', isDark: isDark),
    _IconInfoTile(icon: Icons.trending_up_rounded, label: 'Experience', value: user.experience ?? 'intermediate', isDark: isDark),
  ]);
}

class _ActivitySection extends StatelessWidget {
  const _ActivitySection({required this.user, required this.isDark, required this.theme});
  final AppUser user;
  final bool isDark;
  final ThemeData theme;
  @override
  Widget build(BuildContext context) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    const _HeadedTitle(title: 'Activity', icon: Icons.local_fire_department_rounded),
    const SizedBox(height: 12),
    _IconInfoTile(icon: Icons.emoji_events_rounded, label: 'Hackathon Status', value: user.status ?? 'Active', valueColor: Colors.green, isDark: isDark),
    if ((user.activeQuests ?? []).isNotEmpty) ...[
      const SizedBox(height: 12),
      ...(user.activeQuests ?? []).map((q) => Padding(
        padding: const EdgeInsets.only(bottom: 6),
        child: Row(children: [const Icon(Icons.check_circle_outline_rounded, size: 16, color: AppColors.accent), const SizedBox(width: 8), Text(q, style: const TextStyle(fontSize: 13))]),
      )),
    ],
  ]);
}

class _TeamsSection extends ConsumerWidget {
  const _TeamsSection({required this.uid, required this.isDark, required this.theme});
  final String uid;
  final bool isDark;
  final ThemeData theme;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final teamsAsync = ref.watch(userTeamsByUidProvider(uid));
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const _HeadedTitle(title: 'Teams', icon: Icons.groups_rounded),
      const SizedBox(height: 12),
      teamsAsync.when(
        data: (teams) {
          if (teams.isEmpty) return const Text('No team participation yet.', style: TextStyle(color: Colors.grey, fontSize: 13));
          return Column(children: teams.map((t) => ListTile(
            contentPadding: EdgeInsets.zero,
            leading: CircleAvatar(backgroundColor: AppColors.accent.withOpacity(0.1), child: const Icon(Icons.group_work_rounded, color: AppColors.accent)),
            title: Text(t.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (ctx) => TeamDashboardScreen(teamId: t.id))),
          )).toList());
        },
        loading: () => const SizedBox(),
        error: (_, __) => const SizedBox(),
      ),
    ]);
  }
}

class _StatsGrid extends ConsumerWidget {
  const _StatsGrid({required this.uid, required this.isDark, required this.theme});
  final String uid;
  final bool isDark;
  final ThemeData theme;
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final teamCount = ref.watch(userTeamCountProvider(uid)).value ?? 0;
    final hackCount = ref.watch(userHackathonCountProvider(uid)).value ?? 0;
    return GridView.count(
      crossAxisCount: 3, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: 1.1,
      children: [
        _StatCard(label: 'Teams', value: '$teamCount', isDark: isDark),
        _StatCard(label: 'Hacks', value: '$hackCount', isDark: isDark),
        _StatBoxPlaceholder(label: 'Tasks', value: '0', isDark: isDark),
      ],
    );
  }
}

class _ActionsSection extends ConsumerWidget {
  const _ActionsSection({required this.user, required this.isDark, required this.theme});
  final AppUser user;
  final bool isDark;
  final ThemeData theme;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final skillsAsync = ref.watch(userSkillsProvider(user.uid));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _HeadedTitle(title: 'Settings & Actions', icon: Icons.settings_suggest_rounded),
        const SizedBox(height: 12),
        _ActionTile(
          icon: Icons.edit_rounded, 
          label: 'Edit Profile', 
          onTap: () {
            skillsAsync.whenData((skills) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => EditProfileScreen(user: user, initialSkills: skills),
                ),
              );
            });
          },
        ),
        _ActionTile(icon: Icons.settings_rounded, label: 'App Settings', onTap: () {}),
        _ActionTile(icon: Icons.notifications_active_rounded, label: 'Notification Preferences', onTap: () {}),
      ],
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({required this.icon, required this.label, required this.onTap});
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      leading: Icon(icon, size: 20, color: AppColors.accent),
      title: Text(label, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
      trailing: const Icon(Icons.chevron_right_rounded, size: 20),
      contentPadding: EdgeInsets.zero,
      dense: true,
    );
  }
}

class _StatCard extends StatelessWidget {
  const _StatCard({required this.label, required this.value, required this.isDark});
  final String label, value; final bool isDark;
  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(color: isDark ? AppColors.darkCard : AppColors.lightCard, borderRadius: BorderRadius.circular(20), border: Border.all(color: isDark ? AppColors.darkDivider : AppColors.lightDivider)),
    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.accent)),
      Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey, fontWeight: FontWeight.w500)),
    ]),
  );
}

class _StatBoxPlaceholder extends StatelessWidget {
  const _StatBoxPlaceholder({required this.label, required this.value, required this.isDark});
  final String label, value; final bool isDark;
  @override
  Widget build(BuildContext context) => Container(
    decoration: BoxDecoration(color: isDark ? AppColors.darkCard : AppColors.lightCard, borderRadius: BorderRadius.circular(20), border: Border.all(color: isDark ? AppColors.darkDivider : AppColors.lightDivider)),
    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      const Icon(Icons.lock_outline_rounded, size: 16, color: Colors.grey),
      const SizedBox(height: 4),
      Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey)),
    ]),
  );
}

class _IconInfoTile extends StatelessWidget {
  const _IconInfoTile({required this.icon, required this.label, required this.value, this.valueColor, required this.isDark});
  final IconData icon; final String label, value; final Color? valueColor; final bool isDark;
  @override
  Widget build(BuildContext context) => ListTile(
    contentPadding: EdgeInsets.zero,
    leading: Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: (valueColor ?? Colors.grey).withOpacity(0.1), shape: BoxShape.circle), child: Icon(icon, size: 18, color: valueColor ?? Colors.grey)),
    title: Text(label, style: const TextStyle(fontSize: 13, color: Colors.grey)),
    trailing: Text(value.toUpperCase(), style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: valueColor)),
  );
}

class _HeadedTitle extends StatelessWidget {
  const _HeadedTitle({required this.title, required this.icon});
  final String title; final IconData icon;
  @override
  Widget build(BuildContext context) => Row(children: [Icon(icon, size: 18, color: AppColors.accent), const SizedBox(width: 8), Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 17))]);
}


// ── Social Stats Row ─────────────────────────────────────────────

class _SocialStatsRow extends ConsumerWidget {
  const _SocialStatsRow({
    required this.uid,
    required this.isDark,
    required this.theme,
    required this.isMe,
    required this.user,
  });

  final String uid;
  final bool isDark;
  final ThemeData theme;
  final bool isMe;
  final AppUser user;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final countsAsync = ref.watch(socialCountsProvider(uid));
    final pendingCount = isMe ? ref.watch(incomingRequestsCountProvider) : 0;

    return countsAsync.when(
      data: (counts) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCard : AppColors.lightCard,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
              color: isDark ? AppColors.darkDivider : AppColors.lightDivider),
        ),
        child: Row(
          children: [
            // Followers count
            Expanded(
              child: _SocialStatTile(
                label: 'Followers',
                count: counts.followersCount,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => FollowersFollowingScreen(
                      ownerUid: uid,
                      ownerName: user.displayName ?? 'User',
                      showFollowers: true,
                    ),
                  ),
                ),
              ),
            ),
            // Divider
            Container(width: 1, height: 32,
                color: isDark ? AppColors.darkDivider : AppColors.lightDivider),
            // Following count
            Expanded(
              child: _SocialStatTile(
                label: 'Following',
                count: counts.followingCount,
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => FollowersFollowingScreen(
                      ownerUid: uid,
                      ownerName: user.displayName ?? 'User',
                      showFollowers: false,
                    ),
                  ),
                ),
              ),
            ),
            // Follow Requests entry (own profile only)
            if (isMe) ...[ 
              Container(width: 1, height: 32,
                  color: isDark ? AppColors.darkDivider : AppColors.lightDivider),
              Expanded(
                child: InkWell(
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                        builder: (_) => const FollowRequestsScreen()),
                  ),
                  borderRadius: BorderRadius.circular(12),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Stack(
                          alignment: Alignment.topRight,
                          children: [
                            const Icon(Icons.person_add_rounded,
                                color: AppColors.accent, size: 22),
                            if (pendingCount > 0)
                              Container(
                                padding: const EdgeInsets.all(3),
                                decoration: const BoxDecoration(
                                    color: Colors.red,
                                    shape: BoxShape.circle),
                                child: Text('$pendingCount',
                                    style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 8,
                                        fontWeight: FontWeight.bold)),
                              ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        const Text('Requests',
                            style:
                                TextStyle(fontSize: 11, color: Colors.grey)),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
      loading: () => const SizedBox(height: 56),
      error: (_, __) => const SizedBox.shrink(),
    );
  }
}

class _SocialStatTile extends StatelessWidget {
  const _SocialStatTile({
    required this.label,
    required this.count,
    required this.onTap,
  });
  final String label;
  final int count;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                '$count',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: AppColors.accent,
                ),
              ),
              Text(label,
                  style:
                      const TextStyle(fontSize: 11, color: Colors.grey)),
            ],
          ),
        ),
      );
}


class _ProfileOptionsMenu extends ConsumerWidget {
  const _ProfileOptionsMenu({required this.isDark, required this.user});
  final bool isDark; final AppUser user;
  @override
  Widget build(BuildContext context, WidgetRef ref) => PopupMenuButton<String>(
    icon: const Icon(Icons.more_vert_rounded),
    onSelected: (v) {
      if (v == 'signout') ref.read(authNotifierProvider.notifier).signOut();
    },
    itemBuilder: (_) => [
      const PopupMenuItem(value: 'signout', child: Row(children: [Icon(Icons.logout_rounded, size: 18, color: Colors.red), SizedBox(width: 8), Text('Sign Out', style: TextStyle(color: Colors.red))])),
    ],
  );
}

class _EditField extends StatelessWidget {
  const _EditField({required this.ctrl, required this.label, required this.icon, this.maxLines = 1});
  final TextEditingController ctrl; final String label; final IconData icon; final int maxLines;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: TextField(controller: ctrl, maxLines: maxLines, decoration: InputDecoration(labelText: label, prefixIcon: Icon(icon), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)))),
  );
}
