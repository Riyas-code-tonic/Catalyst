import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_gradients.dart';
import '../../../../core/providers/firebase_providers.dart';
import '../../data/message_repository.dart';
import '../../data/team_repository.dart';
import '../../domain/team.dart';
import '../../domain/team_member.dart';
import '../providers/community_providers.dart';
import '../widgets/chat_bubble.dart';

import '../../../tasks/data/task_repository.dart';
import '../../../tasks/domain/task.dart';
import '../../../tasks/presentation/providers/task_providers.dart';
import '../../../tasks/presentation/widgets/create_task_sheet.dart';

import '../../../matching/presentation/screens/teammate_search_screen.dart';
import '../../../auth/presentation/providers/auth_provider.dart';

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

    return DefaultTabController(
      length: 3,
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
            if (isLeader)
              IconButton(
                onPressed: () => _showEditSheet(context, ref),
                icon: const Icon(Icons.edit_rounded),
                tooltip: 'Edit team',
              ),
          ],
          bottom: TabBar(
            labelColor: isDark ? AppColors.accentDark : AppColors.accent,
            unselectedLabelColor:
                isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
            indicatorColor: isDark ? AppColors.accentDark : AppColors.accent,
            indicatorWeight: 3,
            tabs: const [
              Tab(icon: Icon(Icons.people_rounded), text: 'Members'),
              Tab(icon: Icon(Icons.chat_rounded), text: 'Chat'),
              Tab(icon: Icon(Icons.timeline_rounded), text: 'Timeline'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            _MembersTab(team: team, isDark: isDark),
            _ChatTab(teamId: team.id, isDark: isDark),
            _TimelineTab(isDark: isDark, theme: theme, teamId: team.id),
          ],
        ),
      ),
    );
  }

  void _showEditSheet(BuildContext context, WidgetRef ref) {
    final nameCtrl = TextEditingController(text: team.name);
    final descCtrl = TextEditingController(text: team.description ?? '');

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
            Text('Edit Team', style: Theme.of(ctx).textTheme.headlineSmall),
            const SizedBox(height: 16),
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(
                labelText: 'Team Name',
                prefixIcon: Icon(Icons.group_rounded),
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: descCtrl,
              decoration: const InputDecoration(
                labelText: 'Description',
                prefixIcon: Icon(Icons.description_rounded),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () async {
                await ref.read(teamRepositoryProvider).updateTeam(
                      teamId: team.id,
                      name: nameCtrl.text.trim(),
                      description: descCtrl.text.trim(),
                    );
                ref.invalidate(teamProvider(team.id));
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: const Text('Save Changes'),
            ),
          ],
        ),
      ),
    );
  }
}

// ── Members Tab ───────────────────────────────────────────────────

class _MembersTab extends ConsumerWidget {
  const _MembersTab({required this.team, required this.isDark});
  final Team team;
  final bool isDark;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final membersAsync = ref.watch(teamMembersProvider(team.id));
    final theme = Theme.of(context);

    return membersAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Error: $e')),
      data: (members) {
        if (members.isEmpty) {
          return const Center(child: Text('No members'));
        }

        return ListView.separated(
          padding: const EdgeInsets.all(16),
          itemCount: members.length + 1, // +1 for team info header
          separatorBuilder: (context, index) => const SizedBox(height: 8),
          itemBuilder: (ctx, index) {
            final currentUid = ref.watch(authStateProvider).value?.uid;
            final isCurrentUserLeader = currentUid == team.leaderId;

            if (index == 0) {
              // Team info header
              return _TeamInfoHeader(
                team: team,
                memberCount: members.length,
                isDark: isDark,
                theme: theme,
                isLeader: isCurrentUserLeader,
              );
            }

            final member = members[index - 1];
            final isLeader = member.userId == team.leaderId;

            return _ResolvedMemberTile(
              member: member,
              isLeader: isLeader,
              isDark: isDark,
              theme: theme,
            );
          },
        );
      },
    );
  }
}

class _ResolvedMemberTile extends ConsumerWidget {
  const _ResolvedMemberTile({
    required this.member,
    required this.isLeader,
    required this.isDark,
    required this.theme,
  });

  final TeamMember member;
  final bool isLeader;
  final bool isDark;
  final ThemeData theme;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userAsync = ref.watch(userByIdProvider(member.userId));

    return Container(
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
          userAsync.maybeWhen(
            data: (user) => CircleAvatar(
              radius: 20,
              backgroundColor: isDark ? AppColors.darkDivider : AppColors.lightDivider,
              backgroundImage: user?.photoUrl != null ? NetworkImage(user!.photoUrl!) : null,
              child: user?.photoUrl == null
                  ? Icon(
                      Icons.person_rounded,
                      size: 20,
                      color: isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary,
                    )
                  : null,
            ),
            orElse: () => CircleAvatar(
              radius: 20,
              backgroundColor: isDark ? AppColors.darkDivider : AppColors.lightDivider,
              child: const SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2)),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                userAsync.maybeWhen(
                  data: (user) => Text(
                    user?.displayName ?? user?.email ?? member.userId.substring(0, 8),
                    style: theme.textTheme.labelLarge,
                  ),
                  orElse: () => Container(
                    height: 14,
                    width: 100,
                    decoration: BoxDecoration(
                      color: isDark ? Colors.white12 : Colors.black12,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                ),
                Text(
                  member.role,
                  style: theme.textTheme.bodySmall,
                ),
              ],
            ),
          ),
          if (isLeader)
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 10,
                vertical: 4,
              ),
              decoration: BoxDecoration(
                gradient: AppGradients.accent,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'Leader',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _TeamInfoHeader extends StatelessWidget {
  const _TeamInfoHeader({
    required this.team,
    required this.memberCount,
    required this.isDark,
    required this.theme,
    required this.isLeader,
  });

  final Team team;
  final int memberCount;
  final bool isDark;
  final ThemeData theme;
  final bool isLeader;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: isDark ? AppGradients.darkCard : AppGradients.primary,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (team.description != null && team.description!.isNotEmpty) ...[
            Text(
              team.description!,
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 12),
          ],
          Row(
            children: [
              _InfoChip(
                icon: Icons.people_rounded,
                label: '$memberCount / ${team.maxSize} members',
              ),
              const SizedBox(width: 12),
              _InfoChip(
                icon: Icons.vpn_key_rounded,
                label: team.joinCode,
              ),
            ],
          ),
          if (team.roleSlots.isNotEmpty) ...[
            const SizedBox(height: 10),
            Wrap(
              spacing: 6,
              runSpacing: 6,
              children: team.roleSlots.map((role) {
                return Chip(
                  label: Text(role, style: const TextStyle(fontSize: 12)),
                  visualDensity: VisualDensity.compact,
                );
              }).toList(),
            ),
          ],
          if (isLeader) ...[
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => TeammateSearchScreen(team: team),
                    ),
                  );
                },
                style: OutlinedButton.styleFrom(
                  side: BorderSide(color: Colors.white.withValues(alpha: 0.5)),
                  foregroundColor: Colors.white,
                ),
                icon: const Icon(Icons.person_search_rounded),
                label: const Text('Find Recruits'),
              ),
            ),
          ]
        ],
      ),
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
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 12),
        ),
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

    final user = ref.read(authStateProvider).value;
    if (user == null) return;

    _messageCtrl.clear();

    await ref.read(messageRepositoryProvider).sendMessage(
          teamId: widget.teamId,
          senderId: user.uid,
          text: text,
        );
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
            error: (e, _) => Center(child: Text('Error: $e')),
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
                        : msg.senderId.substring(0, 8),
                    isMe: msg.senderId == currentUid,
                    isSystem: msg.type == 'system',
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
  const _TimelineTab({required this.isDark, required this.theme, required this.teamId});
  final bool isDark;
  final ThemeData theme;
  final String teamId;

  void _updateStatus(WidgetRef ref, String taskId, String newStatus) {
    ref.read(taskRepositoryProvider).updateTaskStatus(teamId, taskId, newStatus);
  }

  void _deleteTask(WidgetRef ref, String taskId) {
    ref.read(taskRepositoryProvider).deleteTask(teamId, taskId);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tasksAsync = ref.watch(tasksStreamProvider(teamId));

    return Scaffold(
      backgroundColor: Colors.transparent,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (ctx) => CreateTaskSheet(teamId: teamId),
          );
        },
        child: const Icon(Icons.add_task),
      ),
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
                  trailing: PopupMenuButton<String>(
                    initialValue: task.status,
                    onSelected: (val) {
                      if (val == 'delete') {
                        _deleteTask(ref, task.id);
                      } else {
                        _updateStatus(ref, task.id, val);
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
                  ),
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
