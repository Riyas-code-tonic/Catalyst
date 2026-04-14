import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_gradients.dart';
import '../providers/community_providers.dart';
import '../../domain/team.dart';
import '../../domain/team_member.dart';
import '../../data/team_repository.dart';

class EditTeamScreen extends ConsumerStatefulWidget {
  const EditTeamScreen({super.key, required this.team});

  final Team team;

  @override
  ConsumerState<EditTeamScreen> createState() => _EditTeamScreenState();
}

class _EditTeamScreenState extends ConsumerState<EditTeamScreen> {
  late TextEditingController _nameCtrl;
  late TextEditingController _descCtrl;
  late TextEditingController _ideaCtrl;
  
  late String _commitment;
  late String _timePref;
  late String _expPref;
  
  late Map<String, int> _roleReqs;
  late Map<String, int> _idealComp;
  late Map<String, int> _priorities;

  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _nameCtrl = TextEditingController(text: widget.team.name);
    _descCtrl = TextEditingController(text: widget.team.description ?? '');
    _ideaCtrl = TextEditingController(text: widget.team.teamIdea ?? '');
    
    _commitment = widget.team.commitment;
    _timePref = widget.team.timePreference;
    _expPref = widget.team.experiencePreference;
    
    _roleReqs = Map<String, int>.from(widget.team.roleRequirements);
    _idealComp = Map<String, int>.from(widget.team.idealTeamComposition);
    _priorities = Map<String, int>.from(widget.team.rolePriorities);
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _descCtrl.dispose();
    _ideaCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (_nameCtrl.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Team name is required')),
      );
      return;
    }

    if (_roleReqs.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('At least one role requirement is needed')),
      );
      return;
    }

    setState(() => _isSaving = true);
    
    try {
      await ref.read(teamRepositoryProvider).updateTeam(
        teamId: widget.team.id,
        name: _nameCtrl.text.trim(),
        description: _descCtrl.text.trim(),
        teamIdea: _ideaCtrl.text.trim(),
        commitment: _commitment,
        timePreference: _timePref,
        experiencePreference: _expPref,
        roleRequirements: _roleReqs,
        idealTeamComposition: _idealComp,
        rolePriorities: _priorities,
      );
      
      if (mounted) {
        ref.invalidate(teamProvider(widget.team.id));
        Navigator.pop(context);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Team updated!')),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: $e'), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) setState(() => _isSaving = false);
    }
  }

  void _disband() async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Disband Team?'),
        content: const Text('This will end the team session. Individual work will be preserved but the team will no longer be active.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          TextButton(
            onPressed: () => Navigator.pop(ctx, true), 
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            child: const Text('Disband'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      await ref.read(teamRepositoryProvider).disbandTeam(widget.team.id);
      if (mounted) {
        Navigator.popUntil(context, (route) => route.isFirst);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Team Settings'),
        actions: [
          if (_isSaving)
            const Padding(padding: EdgeInsets.all(16), child: SizedBox(width: 20, height: 20, child: CircularProgressIndicator(strokeWidth: 2)))
          else
            TextButton(onPressed: _save, child: const Text('Save')),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _Section(title: 'Team Details', children: [
            TextField(
              controller: _nameCtrl,
              decoration: const InputDecoration(labelText: 'Team Name', prefixIcon: Icon(Icons.group_rounded)),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _descCtrl,
              decoration: const InputDecoration(labelText: 'Short Description', prefixIcon: Icon(Icons.description_rounded)),
              maxLines: 2,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _ideaCtrl,
              decoration: const InputDecoration(labelText: 'Team Idea / Goal', prefixIcon: Icon(Icons.lightbulb_rounded)),
              maxLines: 3,
            ),
          ]),

          const SizedBox(height: 24),
          _Section(title: 'Role Requirements & Synergy Targets', children: [
            ..._roleReqs.entries.map((entry) => _RoleEditRow(
              role: entry.key,
              slots: entry.value,
              priority: _priorities[entry.key] ?? 3,
              ideal: _idealComp[entry.key] ?? 5,
              onChanged: (slots, priority, ideal) {
                setState(() {
                  _roleReqs[entry.key] = slots;
                  _priorities[entry.key] = priority;
                  _idealComp[entry.key] = ideal;
                });
              },
              onRemove: () => setState(() {
                _roleReqs.remove(entry.key);
                _priorities.remove(entry.key);
                _idealComp.remove(entry.key);
              }),
              isDark: isDark,
            )),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: _showAddRoleDialog,
              icon: const Icon(Icons.add_rounded),
              label: const Text('Add Role Requirement'),
            ),
          ]),

          const SizedBox(height: 24),
          _Section(title: 'Matching Preferences', children: [
            _DropdownTile(
              label: 'Commitment Level',
              value: _commitment,
              items: const ['low', 'moderate', 'hardcore'],
              onChanged: (val) => setState(() => _commitment = val!),
            ),
            _DropdownTile(
              label: 'Time Preference',
              value: _timePref,
              items: const ['morning', 'day', 'night'],
              onChanged: (val) => setState(() => _timePref = val!),
            ),
            _DropdownTile(
              label: 'Experience Level',
              value: _expPref,
              items: const ['beginner', 'intermediate', 'advanced'],
              onChanged: (val) => setState(() => _expPref = val!),
            ),
          ]),

          const SizedBox(height: 24),
          _Section(title: 'Member Management', children: [
            Consumer(builder: (ctx, ref, _) {
              final membersAsync = ref.watch(teamMembersProvider(widget.team.id));
              return membersAsync.when(
                data: (members) => Column(
                  children: members.map((m) => _MemberTile(
                    member: m,
                    isLeader: m.userId == widget.team.leaderId,
                    onRemove: () => _removeMember(m.userId),
                  )).toList(),
                ),
                loading: () => const Center(child: CircularProgressIndicator()),
                error: (_, __) => const SizedBox(),
              );
            }),
          ]),

          const SizedBox(height: 24),
          _Section(title: 'Link & Visibility', children: [
            ListTile(
              title: const Text('Team Join Code'),
              subtitle: Text(widget.team.joinCode, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18, letterSpacing: 2)),
              trailing: IconButton(
                onPressed: _regenerateCode,
                icon: const Icon(Icons.refresh_rounded),
                tooltip: 'Regenerate Code',
              ),
            ),
          ]),

          const SizedBox(height: 48),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.red.withOpacity(0.05),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.red.withOpacity(0.2)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text('Danger Zone', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: _disband,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
                  child: const Text('Disband Team'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 100),
        ],
      ),
    );
  }

  void _showAddRoleDialog() {
    final roles = ['frontend', 'backend', 'ml', 'designer', 'researcher', 'manager'];
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Role'),
        content: SizedBox(
          width: double.maxFinite,
          child: ListView.builder(
            shrinkWrap: true,
            itemCount: roles.length,
            itemBuilder: (c, i) => ListTile(
              title: Text(roles[i].toUpperCase()),
              onTap: () {
                if (!_roleReqs.containsKey(roles[i])) {
                  setState(() {
                    _roleReqs[roles[i]] = 1;
                    _priorities[roles[i]] = 3;
                    _idealComp[roles[i]] = 5;
                  });
                }
                Navigator.pop(ctx);
              },
            ),
          ),
        ),
      ),
    );
  }

  void _regenerateCode() async {
    await ref.read(teamRepositoryProvider).regenerateJoinCode(widget.team.id);
    ref.invalidate(teamProvider(widget.team.id));
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('New join code generated!')));
  }

  void _removeMember(String userId) async {
    if (userId == widget.team.leaderId) return;
    
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Remove Member?'),
        content: const Text('Are you sure you want to remove this member from the team?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.pop(ctx, true), child: const Text('Remove')),
        ],
      ),
    );

    if (confirm == true) {
      await ref.read(teamRepositoryProvider).leaveTeam(teamId: widget.team.id, userId: userId);
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Member removed')));
    }
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.children});
  final String title;
  final List<Widget> children;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title.toUpperCase(), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: AppColors.accent, letterSpacing: 1.2)),
        const SizedBox(height: 12),
        ...children,
      ],
    );
  }
}

class _RoleEditRow extends StatelessWidget {
  const _RoleEditRow({
    required this.role, 
    required this.slots, 
    required this.priority, 
    required this.ideal,
    required this.onChanged,
    required this.onRemove,
    required this.isDark,
  });
  final String role;
  final int slots;
  final int priority;
  final int ideal;
  final Function(int, int, int) onChanged;
  final VoidCallback onRemove;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.05) : Colors.black.withOpacity(0.02),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(role.toUpperCase(), style: const TextStyle(fontWeight: FontWeight.bold)),
              const Spacer(),
              IconButton(onPressed: onRemove, icon: const Icon(Icons.remove_circle_outline_rounded, color: Colors.red, size: 20)),
            ],
          ),
          const Divider(),
          _ControlRow(label: 'Slots Needed', value: slots, min: 1, max: 10, onChanged: (v) => onChanged(v, priority, ideal)),
          _ControlRow(label: 'Search Priority', value: priority, min: 1, max: 5, onChanged: (v) => onChanged(slots, v, ideal)),
          _ControlRow(label: 'Ideal Strength', value: ideal, min: 1, max: 10, onChanged: (v) => onChanged(slots, priority, v)),
        ],
      ),
    );
  }
}

class _ControlRow extends StatelessWidget {
  const _ControlRow({required this.label, required this.value, required this.min, required this.max, required this.onChanged});
  final String label;
  final int value;
  final int min;
  final int max;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(label, style: const TextStyle(fontSize: 13)),
        const Spacer(),
        IconButton(onPressed: value > min ? () => onChanged(value - 1) : null, icon: const Icon(Icons.remove_rounded, size: 18)),
        Text('$value', style: const TextStyle(fontWeight: FontWeight.bold)),
        IconButton(onPressed: value < max ? () => onChanged(value + 1) : null, icon: const Icon(Icons.add_rounded, size: 18)),
      ],
    );
  }
}

class _DropdownTile extends StatelessWidget {
  const _DropdownTile({required this.label, required this.value, required this.items, required this.onChanged});
  final String label;
  final String value;
  final List<String> items;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: DropdownButtonFormField<String>(
        value: value,
        decoration: InputDecoration(labelText: label, filled: true),
        items: items.map((s) => DropdownMenuItem(value: s, child: Text(s.toUpperCase()))).toList(),
        onChanged: onChanged,
      ),
    );
  }
}

class _MemberTile extends StatelessWidget {
  const _MemberTile({required this.member, required this.isLeader, required this.onRemove});
  final TeamMember member;
  final bool isLeader;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const CircleAvatar(child: Icon(Icons.person)),
      title: Text(member.userId.substring(0, 8)), // placeholder for actual name
      subtitle: Text(isLeader ? 'Leader' : 'Member'),
      trailing: isLeader ? null : IconButton(onPressed: onRemove, icon: const Icon(Icons.person_remove_rounded, color: Colors.red)),
    );
  }
}
