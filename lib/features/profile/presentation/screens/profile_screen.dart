import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_gradients.dart';
import '../../../../core/theme/theme_provider.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../data/profile_repository.dart';
import '../../domain/user_skill.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final user = ref.watch(currentUserProvider).value;
    final uid = user?.uid;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            actions: [
              IconButton(
                onPressed: () =>
                    ref.read(themeModeProvider.notifier).toggle(),
                icon: Icon(
                  isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                ),
              ),
              PopupMenuButton<String>(
                onSelected: (v) {
                  if (v == 'edit') {
                    _showEditProfileSheet(context, ref, isDark);
                  } else if (v == 'signout') {
                    ref.read(authNotifierProvider.notifier).signOut();
                  }
                },
                itemBuilder: (_) => [
                  const PopupMenuItem(
                    value: 'edit',
                    child: Row(
                      children: [
                        Icon(Icons.edit_rounded, size: 18),
                        SizedBox(width: 8),
                        Text('Edit Profile'),
                      ],
                    ),
                  ),
                  const PopupMenuItem(
                    value: 'signout',
                    child: Row(
                      children: [
                        Icon(Icons.logout_rounded, size: 18),
                        SizedBox(width: 8),
                        Text('Sign Out'),
                      ],
                    ),
                  ),
                ],
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: isDark
                      ? AppGradients.darkCard
                      : AppGradients.primary,
                ),
                child: SafeArea(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 32),
                      // Avatar
                      Container(
                        padding: const EdgeInsets.all(3),
                        decoration: const BoxDecoration(
                          gradient: AppGradients.accent,
                          shape: BoxShape.circle,
                        ),
                        child: CircleAvatar(
                          radius: 44,
                          backgroundColor: isDark
                              ? AppColors.darkSurface
                              : Colors.white,
                          backgroundImage: user?.photoUrl != null
                              ? NetworkImage(user!.photoUrl!)
                              : null,
                          child: user?.photoUrl == null
                              ? Icon(
                                  Icons.person_rounded,
                                  size: 44,
                                  color: isDark
                                      ? AppColors.darkTextSecondary
                                      : AppColors.lightTextSecondary,
                                )
                              : null,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        user?.displayName ?? 'User',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          color: isDark
                              ? AppColors.darkText
                              : AppColors.lightText,
                        ),
                      ),
                      if (user?.college != null)
                        Text(
                          user!.college!,
                          style: theme.textTheme.bodySmall?.copyWith(
                            color: isDark
                                ? AppColors.darkTextSecondary
                                : AppColors.lightTextSecondary,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.all(20),
            sliver: SliverList.list(
              children: [
                // Stats row
                if (uid != null) _StatsRow(uid: uid, isDark: isDark, theme: theme),
                if (uid != null) const SizedBox(height: 16),

                // Bio
                if (user?.bio != null && user!.bio!.isNotEmpty) ...[
                  _InfoCard(
                    title: 'About',
                    content: user.bio!,
                    isDark: isDark,
                    theme: theme,
                  ),
                  const SizedBox(height: 16),
                ],

                // Details grid
                _DetailGrid(user: user, isDark: isDark, theme: theme),
                const SizedBox(height: 16),

                // Skill DNA
                if (uid != null)
                  _SkillDnaSection(uid: uid, isDark: isDark, theme: theme),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showEditProfileSheet(
      BuildContext context, WidgetRef ref, bool isDark) {
    final user = ref.read(currentUserProvider).value;
    if (user == null) return;

    final nameCtrl = TextEditingController(text: user.displayName ?? '');
    final bioCtrl = TextEditingController(text: user.bio ?? '');
    final collegeCtrl = TextEditingController(text: user.college ?? '');
    final githubCtrl = TextEditingController(text: user.github ?? '');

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
        child: SingleChildScrollView(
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
              Text('Edit Profile',
                  style: Theme.of(ctx).textTheme.headlineSmall),
              const SizedBox(height: 16),
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(
                  labelText: 'Display Name',
                  prefixIcon: Icon(Icons.person_rounded),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: bioCtrl,
                decoration: const InputDecoration(
                  labelText: 'Bio',
                  prefixIcon: Icon(Icons.info_outline_rounded),
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 12),
              TextField(
                controller: collegeCtrl,
                decoration: const InputDecoration(
                  labelText: 'College',
                  prefixIcon: Icon(Icons.school_rounded),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: githubCtrl,
                decoration: const InputDecoration(
                  labelText: 'GitHub Username',
                  prefixIcon: Icon(Icons.code_rounded),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () async {
                  await ref.read(profileRepositoryProvider).updateProfile(
                        uid: user.uid,
                        displayName: nameCtrl.text.trim(),
                        bio: bioCtrl.text.trim(),
                        college: collegeCtrl.text.trim(),
                        github: githubCtrl.text.trim(),
                      );
                  // Refresh user data
                  ref.invalidate(currentUserProvider);
                  if (ctx.mounted) Navigator.pop(ctx);
                },
                child: const Text('Save Changes'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── Stats Row ─────────────────────────────────────────────────────

class _StatsRow extends ConsumerWidget {
  const _StatsRow({
    required this.uid,
    required this.isDark,
    required this.theme,
  });

  final String uid;
  final bool isDark;
  final ThemeData theme;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final teamCount = ref.watch(userTeamCountProvider(uid));
    final hackathonCount = ref.watch(userHackathonCountProvider(uid));

    return Row(
      children: [
        _StatTile(
          icon: Icons.groups_rounded,
          label: 'Teams',
          value: teamCount.when(
            data: (v) => '$v',
            loading: () => '…',
            error: (e, st) => '0',
          ),
          isDark: isDark,
          theme: theme,
        ),
        const SizedBox(width: 12),
        _StatTile(
          icon: Icons.emoji_events_rounded,
          label: 'Hackathons',
          value: hackathonCount.when(
            data: (v) => '$v',
            loading: () => '…',
            error: (e, st) => '0',
          ),
          isDark: isDark,
          theme: theme,
        ),
        const SizedBox(width: 12),
        _StatTile(
          icon: Icons.star_rounded,
          label: 'XP',
          value: '0',
          isDark: isDark,
          theme: theme,
        ),
      ],
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.icon,
    required this.label,
    required this.value,
    required this.isDark,
    required this.theme,
  });

  final IconData icon;
  final String label;
  final String value;
  final bool isDark;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCard : AppColors.lightCard,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
          ),
        ),
        child: Column(
          children: [
            Icon(icon,
                size: 20,
                color: isDark ? AppColors.accentDark : AppColors.accent),
            const SizedBox(height: 6),
            Text(value, style: theme.textTheme.titleLarge),
            Text(label, style: theme.textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}

// ── Skill DNA Section ─────────────────────────────────────────────

class _SkillDnaSection extends ConsumerWidget {
  const _SkillDnaSection({
    required this.uid,
    required this.isDark,
    required this.theme,
  });

  final String uid;
  final bool isDark;
  final ThemeData theme;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final skillsAsync = ref.watch(userSkillsProvider(uid));

    return Container(
      width: double.infinity,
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
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Text('Skill DNA', style: theme.textTheme.titleLarge),
          ),
          skillsAsync.when(
            loading: () => const Padding(
              padding: EdgeInsets.all(32),
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (e, _) => Padding(
              padding: const EdgeInsets.all(16),
              child: Text('Error loading skills: $e'),
            ),
            data: (skills) {
              if (skills.isEmpty) {
                return Padding(
                  padding: const EdgeInsets.all(32),
                  child: Center(
                    child: Text(
                      'No skills added yet',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: isDark
                            ? AppColors.darkTextSecondary
                            : AppColors.lightTextSecondary,
                      ),
                    ),
                  ),
                );
              }

              // Group skills by category and compute average rating
              final categoryAvg = _computeCategoryAverages(skills);

              if (categoryAvg.length < 3) {
                // Not enough categories for radar — show bar chart
                return _SkillBarChart(
                  categoryAvg: categoryAvg,
                  isDark: isDark,
                  theme: theme,
                );
              }

              return _SkillRadarChart(
                categoryAvg: categoryAvg,
                isDark: isDark,
              );
            },
          ),
        ],
      ),
    );
  }

  Map<String, double> _computeCategoryAverages(List<UserSkill> skills) {
    final grouped = <String, List<int>>{};
    for (final skill in skills) {
      grouped.putIfAbsent(skill.category, () => []).add(skill.rating);
    }
    return grouped.map((cat, ratings) =>
        MapEntry(cat, ratings.reduce((a, b) => a + b) / ratings.length));
  }
}

// ── Radar Chart (3+ categories) ─────────────────────────────────

class _SkillRadarChart extends StatelessWidget {
  const _SkillRadarChart({
    required this.categoryAvg,
    required this.isDark,
  });

  final Map<String, double> categoryAvg;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final categories = categoryAvg.keys.toList();
    final values = categoryAvg.values.toList();

    return SizedBox(
      height: 260,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: RadarChart(
          RadarChartData(
            dataSets: [
              RadarDataSet(
                dataEntries: values.map((v) => RadarEntry(value: v)).toList(),
                fillColor: (isDark ? AppColors.accentDark : AppColors.accent)
                    .withValues(alpha: 0.2),
                borderColor:
                    isDark ? AppColors.accentDark : AppColors.accent,
                borderWidth: 2,
                entryRadius: 3,
              ),
            ],
            radarBackgroundColor: Colors.transparent,
            radarBorderData:
                const BorderSide(color: Colors.transparent),
            titlePositionPercentageOffset: 0.2,
            titleTextStyle: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: isDark ? AppColors.darkText : AppColors.lightText,
            ),
            getTitle: (index, angle) => RadarChartTitle(
              text: _capitalize(categories[index]),
            ),
            tickCount: 5,
            tickBorderData: BorderSide(
              color: (isDark ? AppColors.darkDivider : AppColors.lightDivider)
                  .withValues(alpha: 0.5),
            ),
            gridBorderData: BorderSide(
              color: (isDark ? AppColors.darkDivider : AppColors.lightDivider)
                  .withValues(alpha: 0.3),
            ),
            radarShape: RadarShape.polygon,
          ),
        ),
      ),
    );
  }

  String _capitalize(String s) =>
      s.isEmpty ? s : '${s[0].toUpperCase()}${s.substring(1)}';
}

// ── Bar Chart (< 3 categories) ──────────────────────────────────

class _SkillBarChart extends StatelessWidget {
  const _SkillBarChart({
    required this.categoryAvg,
    required this.isDark,
    required this.theme,
  });

  final Map<String, double> categoryAvg;
  final bool isDark;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    final entries = categoryAvg.entries.toList();
    final accent = isDark ? AppColors.accentDark : AppColors.accent;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: entries.map((e) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _capitalize(e.key),
                      style: theme.textTheme.labelLarge,
                    ),
                    Text(
                      '${e.value.toStringAsFixed(1)} / 5',
                      style: theme.textTheme.bodySmall,
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: LinearProgressIndicator(
                    value: e.value / 5,
                    minHeight: 8,
                    backgroundColor: (isDark
                            ? AppColors.darkDivider
                            : AppColors.lightDivider)
                        .withValues(alpha: 0.5),
                    valueColor: AlwaysStoppedAnimation(accent),
                  ),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  String _capitalize(String s) =>
      s.isEmpty ? s : '${s[0].toUpperCase()}${s.substring(1)}';
}

// ── Shared widgets ────────────────────────────────────────────────

class _InfoCard extends StatelessWidget {
  const _InfoCard({
    required this.title,
    required this.content,
    required this.isDark,
    required this.theme,
  });

  final String title;
  final String content;
  final bool isDark;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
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
          Text(title, style: theme.textTheme.titleLarge),
          const SizedBox(height: 8),
          Text(content, style: theme.textTheme.bodyMedium),
        ],
      ),
    );
  }
}

class _DetailGrid extends StatelessWidget {
  const _DetailGrid({
    required this.user,
    required this.isDark,
    required this.theme,
  });

  final dynamic user;
  final bool isDark;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) {
    final details = <_DetailItem>[
      if (user?.experience != null)
        _DetailItem(Icons.trending_up_rounded, 'Experience', user!.experience!),
      if (user?.availability != null)
        _DetailItem(
            Icons.schedule_rounded, 'Availability', user!.availability!),
      if (user?.commitment != null)
        _DetailItem(Icons.local_fire_department_rounded, 'Commitment',
            user!.commitment!),
      if (user?.github != null && user!.github!.isNotEmpty)
        _DetailItem(Icons.code_rounded, 'GitHub', '@${user!.github}'),
    ];

    if (details.isEmpty) return const SizedBox.shrink();

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: details.map((d) {
        return Container(
          width: (MediaQuery.of(context).size.width - 52) / 2,
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: isDark ? AppColors.darkCard : AppColors.lightCard,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(
              color: isDark ? AppColors.darkDivider : AppColors.lightDivider,
            ),
          ),
          child: Row(
            children: [
              Icon(d.icon,
                  size: 20,
                  color: isDark ? AppColors.accentDark : AppColors.accent),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(d.label, style: theme.textTheme.bodySmall),
                    Text(d.value,
                        style: theme.textTheme.labelLarge,
                        overflow: TextOverflow.ellipsis),
                  ],
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

class _DetailItem {
  const _DetailItem(this.icon, this.label, this.value);
  final IconData icon;
  final String label;
  final String value;
}
