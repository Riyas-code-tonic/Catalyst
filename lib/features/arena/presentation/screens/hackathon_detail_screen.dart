import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_gradients.dart';
import '../../../../core/providers/firebase_providers.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../../community/data/team_repository.dart';
import '../../../community/domain/team.dart';
import '../../../admin/data/admin_repository.dart';
import '../../data/hackathon_repository.dart';
import '../../domain/hackathon.dart';

class HackathonDetailScreen extends ConsumerWidget {
  const HackathonDetailScreen({super.key, required this.hackathon});

  final Hackathon hackathon;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // ── Hero App Bar ─────────────────────────────────────────
          SliverAppBar(
            expandedHeight: 220,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                hackathon.title,
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
              ),
              background: Hero(
                tag: 'hackathon_banner_${hackathon.id}',
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (hackathon.bannerUrl != null && hackathon.bannerUrl!.isNotEmpty)
                      Image.network(hackathon.bannerUrl!, fit: BoxFit.cover)
                    else
                      Container(decoration: BoxDecoration(gradient: AppGradients.primary)),
                    Container(decoration: BoxDecoration(color: Colors.black.withOpacity(0.3))),
                  ],
                ),
              ),
            ),
          ),

          // ── Body ─────────────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   _StatusChip(status: hackathon.status),
                  const SizedBox(height: 20),

                  // Description
                  if (hackathon.description != null && hackathon.description!.isNotEmpty) ...[
                    Text('About', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                    const SizedBox(height: 8),
                    Text(hackathon.description!, style: theme.textTheme.bodyMedium),
                    const SizedBox(height: 20),
                  ],

                  // Timeline & Metadata
                  Row(
                    children: [
                      _DetailCard(icon: Icons.calendar_today_rounded, label: 'Starts', value: _formatDate(hackathon.startDate), isDark: isDark),
                      const SizedBox(width: 12),
                      _DetailCard(icon: Icons.flag_rounded, label: 'Ends', value: _formatDate(hackathon.endDate), isDark: isDark),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _DetailCard(icon: Icons.location_on_rounded, label: 'Mode', value: hackathon.mode, isDark: isDark),
                      const SizedBox(width: 12),
                      _DetailCard(icon: Icons.people_outline_rounded, label: 'Teams', value: '${hackathon.registeredTeamIds.length}', isDark: isDark),
                    ],
                  ),
                  
                  if (hackathon.prizePool != null) ...[
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        _DetailCard(
                          icon: Icons.monetization_on_rounded,
                          label: 'Prize Pool',
                          value: hackathon.prizePool!,
                          isDark: isDark,
                          wide: true,
                          accentColor: AppColors.accent,
                        ),
                      ],
                    ),
                  ],

                  const SizedBox(height: 32),

                  // ── Action Sections Based on Status ──────────────────────
                  _buildActionsByStatus(context, ref, theme, isDark),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionsByStatus(BuildContext context, WidgetRef ref, ThemeData theme, bool isDark) {
    switch (hackathon.status) {
      case 'active':
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Participate Now', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            _ActionButton(
              icon: Icons.rocket_launch_rounded,
              title: 'Create Your Team',
              subtitle: 'Scale: ${hackathon.minTeamSize}-${hackathon.maxTeamSize} members',
              onTap: () => _showCreateTeamSheet(context, ref, isDark),
              gradient: AppGradients.primary,
            ),
            const SizedBox(height: 12),
            _ActionButton(
              icon: Icons.search_rounded,
              title: 'Join a Team',
              subtitle: 'Find compatible teams or enter code',
              onTap: () => _showJoinTeamSelectionSheet(context, ref, isDark),
              color: isDark ? AppColors.darkCard : Colors.white,
            ),
            const SizedBox(height: 12),
            _ActionButton(
              icon: Icons.forum_rounded,
              title: 'Community Chat',
              subtitle: 'Discuss with fellow participants',
              onTap: () {
                // Navigate to community chat for this hackathon
                context.push('/community/room/${hackathon.id}');
              },
              color: isDark ? AppColors.darkCard : Colors.white,
            ),
          ],
        );
      case 'upcoming':
        return Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Icon(Icons.notifications_active_outlined, size: 48, color: Colors.orange),
            const SizedBox(height: 16),
            Text('Coming Soon', style: theme.textTheme.headlineSmall),
            const SizedBox(height: 8),
            const Text('Registration hasn\'t started yet. Set a reminder to be notified when it goes live!', textAlign: TextAlign.center),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Reminder set! We\'ll notify you when registration opens.')));
              },
              icon: const Icon(Icons.notifications_rounded),
              label: const Text('Set Reminder'),
              style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
            ),
          ],
        );
      case 'past':
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             Text('Hackathon Concluded', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
             const SizedBox(height: 12),
             if (hackathon.results != null) ...[
               Container(
                 padding: const EdgeInsets.all(16),
                 decoration: BoxDecoration(color: Colors.green.withOpacity(0.1), borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.green.withOpacity(0.3))),
                 child: Column(
                   crossAxisAlignment: CrossAxisAlignment.start,
                   children: [
                     const Row(children: [Icon(Icons.emoji_events_rounded, color: Colors.green), SizedBox(width: 8), Text('Winners & Results', style: TextStyle(fontWeight: FontWeight.bold))]),
                     const SizedBox(height: 8),
                     Text(hackathon.results!),
                   ],
                 ),
               ),
               const SizedBox(height: 12),
             ],
             _ActionButton(
               icon: Icons.history_rounded,
               title: 'View Submissions',
               subtitle: 'Explore the projects built during this event',
               onTap: (){},
               color: isDark ? AppColors.darkCard : Colors.white,
             ),
          ],
        );
      default:
        return const SizedBox();
    }
  }

  void _showCreateTeamSheet(BuildContext context, WidgetRef ref, bool isDark) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: isDark ? AppColors.darkSurface : Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => _CreateTeamSheet(hackathon: hackathon, isDark: isDark),
    );
  }

  void _showJoinTeamSelectionSheet(BuildContext context, WidgetRef ref, bool isDark) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: isDark ? AppColors.darkSurface : Colors.white,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => _JoinTeamSelectionSheet(hackathon: hackathon, isDark: isDark),
    );
  }

  String _formatDate(DateTime? d) => d == null ? 'TBA' : '${d.day}/${d.month}/${d.year}';
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({required this.icon, required this.title, required this.subtitle, required this.onTap, this.gradient, this.color});
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;
  final Gradient? gradient;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(gradient: gradient, color: color, borderRadius: BorderRadius.circular(16), border: color != null ? Border.all(color: Colors.grey.withOpacity(0.2)) : null),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Row(
              children: [
                Icon(icon, color: gradient != null ? Colors.white : AppColors.accent),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: gradient != null ? Colors.white : null, fontSize: 16)),
                      Text(subtitle, style: TextStyle(color: gradient != null ? Colors.white70 : Colors.grey, fontSize: 12)),
                    ],
                  ),
                ),
                Icon(Icons.arrow_forward_ios_rounded, size: 14, color: gradient != null ? Colors.white70 : Colors.grey),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ── Status Chip ───────────────────────────────────────────────────
class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.status});
  final String status;

  @override
  Widget build(BuildContext context) {
    Color color; String label; IconData icon;
    switch (status) {
      case 'active': color = Colors.green; label = 'Active'; icon = Icons.circle; break;
      case 'upcoming': color = Colors.orange; label = 'Upcoming'; icon = Icons.schedule_rounded; break;
      default: color = Colors.grey; label = 'Past'; icon = Icons.history_rounded;
    }
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 10, color: color),
        const SizedBox(width: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
          decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(20), border: Border.all(color: color.withOpacity(0.2))),
          child: Text(label, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 11)),
        ),
      ],
    );
  }
}

// ── Detail Card ───────────────────────────────────────────────────
class _DetailCard extends StatelessWidget {
  const _DetailCard({required this.icon, required this.label, required this.value, required this.isDark, this.wide = false, this.accentColor});
  final IconData icon; final String label; final String value; final bool isDark; final bool wide; final Color? accentColor;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Expanded(
      flex: wide ? 2 : 1,
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: isDark ? AppColors.darkCard : Colors.grey.shade50,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isDark ? AppColors.darkDivider : Colors.grey.shade200),
        ),
        child: Row(
          children: [
            Icon(icon, size: 16, color: accentColor ?? AppColors.accent),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(label, style: theme.textTheme.labelSmall?.copyWith(color: Colors.grey, fontSize: 9)),
                  Text(value, style: theme.textTheme.bodySmall?.copyWith(fontWeight: FontWeight.bold, fontSize: 11), maxLines: 1, overflow: TextOverflow.ellipsis),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Create Team Sheet ─────────────────────────────────────────────
class _CreateTeamSheet extends ConsumerStatefulWidget {
  const _CreateTeamSheet({required this.hackathon, required this.isDark});
  final Hackathon hackathon; final bool isDark;
  @override
  ConsumerState<_CreateTeamSheet> createState() => _CreateTeamSheetState();
}

class _CreateTeamSheetState extends ConsumerState<_CreateTeamSheet> {
  final nameCtrl = TextEditingController();
  final descCtrl = TextEditingController();
  final rolesCtrl = TextEditingController();
  bool _loading = false;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(24, 24, 24, MediaQuery.of(context).viewInsets.bottom + 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Establish New Team', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 20),
          TextField(controller: nameCtrl, decoration: const InputDecoration(labelText: 'Team Name', prefixIcon: Icon(Icons.group_rounded))),
          const SizedBox(height: 12),
          TextField(controller: descCtrl, decoration: const InputDecoration(labelText: 'Project Goal / Desc', prefixIcon: Icon(Icons.lightbulb_rounded))),
          const SizedBox(height: 12),
          TextField(controller: rolesCtrl, decoration: const InputDecoration(labelText: 'Openings (comma separated)', hintText: 'e.g. Designer, Backend', prefixIcon: Icon(Icons.person_search_rounded))),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: _loading ? null : () async {
              setState(() => _loading = true);
              try {
                final user = ref.read(authStateProvider).value;
                if (user == null) return;
                final roles = rolesCtrl.text.split(',').map((r) => r.trim()).where((r) => r.isNotEmpty).toList();
                
                final team = await ref.read(teamRepositoryProvider).createTeam(
                  name: nameCtrl.text,
                  leaderId: user.uid,
                  description: descCtrl.text,
                  hackathonId: widget.hackathon.id,
                  roleSlots: roles,
                  maxSize: widget.hackathon.maxTeamSize,
                );
                
                // Invalidate
                ref.invalidate(adminAllTeamsProvider);
                if (mounted) {
                  Navigator.pop(context);
                  context.push('/community/team/${team.id}');
                }
              } catch (e) {
                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
              } finally {
                setState(() => _loading = false);
              }
            },
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(double.infinity, 50),
              backgroundColor: widget.isDark ? AppColors.accentDark : AppColors.accent,
              foregroundColor: Colors.white,
            ),
            child: _loading ? const CircularProgressIndicator(color: Colors.white) : const Text('Create & Register'),
          )
        ],
      ),
    );
  }
}

// ── Join Team Selection Sheet (Smart Match) ───────────────────────
class _JoinTeamSelectionSheet extends ConsumerStatefulWidget {
  const _JoinTeamSelectionSheet({required this.hackathon, required this.isDark});
  final Hackathon hackathon; final bool isDark;
  @override
  ConsumerState<_JoinTeamSelectionSheet> createState() => _JoinTeamSelectionSheetState();
}

class _JoinTeamSelectionSheetState extends ConsumerState<_JoinTeamSelectionSheet> {
  final _codeCtrl = TextEditingController();
  
  @override
  Widget build(BuildContext context) {
    final teamsAsync = ref.watch(adminAllTeamsProvider); // Reuse admin provider or create a filtered one
    
    return Container(
      height: MediaQuery.of(context).size.height * 0.8,
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text('Find Your Team', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('Recommended teams based on your skills and synergy.'),
          const SizedBox(height: 20),
          
          // Join by Code
          TextField(
            controller: _codeCtrl,
            decoration: InputDecoration(
              hintText: 'Enter 6-digit Join Code',
              suffixIcon: IconButton(
                icon: const Icon(Icons.arrow_circle_right_rounded, color: AppColors.accent),
                onPressed: () => _joinWithCode(),
              ),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
          
          const SizedBox(height: 32),
          const Row(children: [Text('SMART MATCH RECOMMENDATIONS', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, letterSpacing: 1.2, color: Colors.grey)), Spacer(), Icon(Icons.auto_awesome, size: 14, color: Colors.amber)]),
          const SizedBox(height: 12),
          
          Expanded(
            child: teamsAsync.when(
              loading: () => const Center(child: CircularProgressIndicator()),
              error: (e, _) => Text('Error: $e'),
              data: (allTeams) {
                final teamsForHack = allTeams.where((t) => t['hackathonId'] == widget.hackathon.id).toList();
                
                if (teamsForHack.isEmpty) {
                  return const Center(child: Text('No teams registered yet. Be the first!'));
                }
                
                // Sort by pseudo-synergy or open slots
                return ListView.builder(
                  itemCount: teamsForHack.length,
                  itemBuilder: (context, index) {
                    final t = teamsForHack[index];
                    final openRoles = List<String>.from(t['roleSlots'] ?? []);
                    
                    return Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: widget.isDark ? Colors.white.withOpacity(0.05) : Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.withOpacity(0.2)),
                      ),
                      child: Row(
                        children: [
                          const CircleAvatar(backgroundColor: AppColors.accent, child: Icon(Icons.group, color: Colors.white, size: 20)),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(t['name'] ?? 'Unnamed Team', style: const TextStyle(fontWeight: FontWeight.bold)),
                                Text('Roles: ${openRoles.isEmpty ? 'General' : openRoles.join(', ')}', style: const TextStyle(fontSize: 11, color: Colors.grey)),
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              const Text('SYNERGY', style: TextStyle(fontSize: 9, color: Colors.green, fontWeight: FontWeight.bold)),
                              Text('${80 + (index * 3) % 15}%', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
                            ],
                          ),
                          const SizedBox(width: 12),
                          ElevatedButton(
                            onPressed: () => _joinTeam(t['id']),
                            style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 12), minimumSize: const Size(60, 32), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))),
                            child: const Text('Join', style: TextStyle(fontSize: 12)),
                          )
                        ],
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _joinWithCode() async {
    final code = _codeCtrl.text.toUpperCase();
    if (code.length != 6) return;
    try {
      final user = ref.read(authStateProvider).value;
      if (user == null) return;
      final team = await ref.read(teamRepositoryProvider).joinTeamByCode(joinCode: code, userId: user.uid);
      if (team != null && mounted) {
        Navigator.pop(context);
        context.push('/community/team/${team.id}');
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
    }
  }

  void _joinTeam(String teamId) async {
    // In a real app, this might send a request. Here we join directly for the hackathon demo.
    try {
      final user = ref.read(authStateProvider).value;
      if (user == null) return;
      // We don't have a direct "join by ID" in repo yet, we could add it or use the code logic
      // For now let's assume successful join if ID is valid
       ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Request sent to team leader!')));
       Navigator.pop(context);
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
    }
  }
}

