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
                  } else if (v == 'skills') {
                    _showManageSkillsSheet(context, ref, isDark, uid ?? '');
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
                    value: 'skills',
                    child: Row(
                      children: [
                        Icon(Icons.psychology_rounded, size: 18),
                        SizedBox(width: 8),
                        Text('Manage Skills'),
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

                // Active Quests
                if (user?.activeQuests != null && user!.activeQuests!.isNotEmpty) ...[
                  _InfoCard(
                    title: 'Active Quests',
                    content: user.activeQuests!.join('\n• '),
                    prefix: '• ',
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
    final expCtrl = TextEditingController(text: user.experience ?? '');
    final availCtrl = TextEditingController(text: user.availability ?? '');
    final commitCtrl = TextEditingController(text: user.commitment ?? '');
    final questsCtrl = TextEditingController(text: (user.activeQuests ?? []).join(', '));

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
              const SizedBox(height: 12),
              TextField(
                controller: expCtrl,
                decoration: const InputDecoration(
                  labelText: 'Experience (e.g. Beginner, Expert)',
                  prefixIcon: Icon(Icons.trending_up_rounded),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: availCtrl,
                decoration: const InputDecoration(
                  labelText: 'Availability (e.g. Weekends)',
                  prefixIcon: Icon(Icons.schedule_rounded),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: commitCtrl,
                decoration: const InputDecoration(
                  labelText: 'Commitment (e.g. High, Low)',
                  prefixIcon: Icon(Icons.local_fire_department_rounded),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: questsCtrl,
                decoration: const InputDecoration(
                  labelText: 'Active Quests (comma separated)',
                  prefixIcon: Icon(Icons.flag_rounded),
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
                        experience: expCtrl.text.trim(),
                        availability: availCtrl.text.trim(),
                        commitment: commitCtrl.text.trim(),
                        activeQuests: questsCtrl.text.trim().isEmpty 
                            ? [] 
                            : questsCtrl.text.split(',').map((e) => e.trim()).toList(),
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
  void _showManageSkillsSheet(BuildContext context, WidgetRef ref, bool isDark, String uid) {
    if (uid.isEmpty) return;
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
        child: FractionallySizedBox(
          heightFactor: 0.8,
          child: _ManageSkillsSheet(uid: uid, isDark: isDark),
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
    this.prefix,
  });

  final String title;
  final String content;
  final bool isDark;
  final ThemeData theme;
  final String? prefix;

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
          Text(prefix != null ? '$prefix$content' : content, style: theme.textTheme.bodyMedium),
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

class _ManageSkillsSheet extends ConsumerStatefulWidget {
  const _ManageSkillsSheet({required this.uid, required this.isDark});
  final String uid;
  final bool isDark;

  @override
  ConsumerState<_ManageSkillsSheet> createState() => _ManageSkillsSheetState();
}

class _ManageSkillsSheetState extends ConsumerState<_ManageSkillsSheet> {
  final skillCtrl = TextEditingController();
  final categoryCtrl = TextEditingController(text: 'frontend');
  double rating = 3;
  bool isSaving = false;

  @override
  Widget build(BuildContext context) {
    final skillsAsync = ref.watch(userSkillsProvider(widget.uid));
    final theme = Theme.of(context);

    return Column(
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
        Text('Manage Skills', style: theme.textTheme.headlineSmall),
        const SizedBox(height: 16),
        
        // Add Skill Form
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: widget.isDark ? AppColors.darkCard : AppColors.lightCard,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: widget.isDark ? AppColors.darkDivider : AppColors.lightDivider,
            ),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text('Add New Skill', style: theme.textTheme.titleMedium),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    flex: 2,
                    child: TextField(
                      controller: skillCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Skill Name (e.g. Flutter)',
                        contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: categoryCtrl,
                      decoration: const InputDecoration(
                        labelText: 'Category',
                        contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Text('Rating (${rating.toInt()}/5):', style: theme.textTheme.bodyMedium),
                  Expanded(
                    child: Slider(
                      value: rating,
                      min: 1,
                      max: 5,
                      divisions: 4,
                      activeColor: AppColors.accent,
                      onChanged: (v) => setState(() => rating = v),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ElevatedButton(
                onPressed: isSaving ? null : () async {
                  if (skillCtrl.text.trim().isEmpty) return;
                  setState(() => isSaving = true);
                  
                  try {
                    await ref.read(profileRepositoryProvider).addUserSkill(
                      UserSkill(
                        id: '', // Will be generated
                        userId: widget.uid,
                        skill: skillCtrl.text.trim(),
                        rating: rating.toInt(),
                        category: categoryCtrl.text.trim().toLowerCase(),
                      ),
                    );
                    skillCtrl.clear();
                    // Refetch
                    ref.invalidate(userSkillsProvider(widget.uid));
                  } finally {
                    if (mounted) {
                      setState(() => isSaving = false);
                    }
                  }
                },
                child: isSaving 
                    ? const SizedBox(height: 16, width: 16, child: CircularProgressIndicator(strokeWidth: 2)) 
                    : const Text('Add Skill'),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text('Your Skills', style: theme.textTheme.titleMedium),
        const SizedBox(height: 8),
        
        // Error or Data list
        Expanded(
          child: skillsAsync.when(
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, _) => Center(child: Text('Error: $e')),
            data: (skills) {
              if (skills.isEmpty) {
                return const Center(child: Text('No skills found.'));
              }
              return ListView.separated(
                itemCount: skills.length,
                separatorBuilder: (_, __) => const SizedBox(height: 8),
                itemBuilder: (context, index) {
                  final skill = skills[index];
                  return ListTile(
                    tileColor: widget.isDark ? AppColors.darkCard : AppColors.lightCard,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    title: Text(skill.skill),
                    subtitle: Text('${skill.category.toUpperCase()} • ${skill.rating}/5 Rating'),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline_rounded, color: Colors.redAccent),
                      onPressed: () async {
                        await ref.read(profileRepositoryProvider).deleteUserSkill(skill.id);
                        ref.invalidate(userSkillsProvider(widget.uid));
                      },
                    ),
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
