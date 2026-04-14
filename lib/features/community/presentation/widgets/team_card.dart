import 'package:flutter/material.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_gradients.dart';
import '../../domain/team.dart';

class TeamCard extends StatelessWidget {
  const TeamCard({
    super.key,
    required this.team,
    required this.memberCount,
    this.onTap,
  });

  final Team team;
  final int memberCount;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: Container(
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
            // ── Gradient header strip ──
            Container(
              height: 6,
              decoration: BoxDecoration(
                gradient: team.status == 'active'
                    ? AppGradients.accent
                    : AppGradients.darkCard,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(16),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ── Title + status ──
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          team.name,
                          style: theme.textTheme.titleLarge,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      _StatusBadge(
                        status: team.status,
                        isDark: isDark,
                      ),
                    ],
                  ),
                  if (team.description != null &&
                      team.description!.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text(
                      team.description!,
                      style: theme.textTheme.bodySmall,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                  // ── Members + roles row ──
                  Row(
                    children: [
                      Icon(
                        Icons.people_rounded,
                        size: 16,
                        color: isDark
                            ? AppColors.accentDark
                            : AppColors.accent,
                      ),
                      const SizedBox(width: 4),
                      Builder(builder: (context) {
                        final totalSlots = team.roleRequirements.values.fold(0, (a, b) => a + b) + 1; // +1 for leader
                        return Text(
                          '$memberCount / $totalSlots',
                          style: theme.textTheme.bodySmall?.copyWith(
                            fontWeight: FontWeight.w600,
                          ),
                        );
                      }),
                      const SizedBox(width: 16),
                      if (team.roleRequirements.isNotEmpty) ...[
                        Icon(
                          Icons.work_rounded,
                          size: 16,
                          color: isDark
                              ? AppColors.secondaryDark
                              : AppColors.secondary,
                        ),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            team.roleRequirements.keys.join(', '),
                            style: theme.textTheme.bodySmall,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ],
                  ),
                  if (team.commitment != 'moderate' || team.experiencePreference != 'intermediate') ...[
                    const SizedBox(height: 8),
                    Wrap(
                      spacing: 8,
                      children: [
                        _PrefChip(label: team.commitment, icon: Icons.speed_rounded, isDark: isDark),
                        _PrefChip(label: team.experiencePreference, icon: Icons.bolt_rounded, isDark: isDark),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatusBadge extends StatelessWidget {
  const _StatusBadge({required this.status, required this.isDark});
  final String status;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    final Color bg;
    final Color fg;

    switch (status) {
      case 'active':
        bg = AppColors.success.withValues(alpha: 0.15);
        fg = AppColors.success;
        break;
      case 'completed':
        bg = AppColors.info.withValues(alpha: 0.15);
        fg = AppColors.info;
        break;
      default:
        bg = AppColors.warning.withValues(alpha: 0.15);
        fg = AppColors.warning;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status[0].toUpperCase() + status.substring(1),
        style: TextStyle(
          color: fg,
          fontSize: 11,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class _PrefChip extends StatelessWidget {
  const _PrefChip({required this.label, required this.icon, required this.isDark});
  final String label;
  final IconData icon;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.black.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: Colors.grey),
          const SizedBox(width: 4),
          Text(
            label[0].toUpperCase() + label.substring(1),
            style: const TextStyle(fontSize: 10, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}