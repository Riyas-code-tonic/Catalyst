import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_gradients.dart';
import '../../../auth/domain/app_user.dart';
import '../../../auth/presentation/providers/auth_provider.dart';
import '../../domain/user_skill.dart';
import '../../data/profile_repository.dart';

class EditProfileScreen extends ConsumerStatefulWidget {
  const EditProfileScreen({super.key, required this.user, required this.initialSkills});
  final AppUser user;
  final List<UserSkill> initialSkills;

  @override
  ConsumerState<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends ConsumerState<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  
  // Controllers
  late TextEditingController _nameController;
  late TextEditingController _bioController;
  late TextEditingController _collegeController;
  late TextEditingController _githubController;
  late TextEditingController _photoUrlController;

  // Selected values
  String? _selectedGender;
  String? _selectedExperience;
  String? _selectedAvailability;
  String? _selectedCommitment;
  String? _status;
  
  // Skills Management
  late List<UserSkill> _currentSkills;
  final List<String> _skillsToDelete = [];

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.user.displayName);
    _bioController = TextEditingController(text: widget.user.bio);
    _collegeController = TextEditingController(text: widget.user.college);
    _githubController = TextEditingController(text: widget.user.github);
    _photoUrlController = TextEditingController(text: widget.user.photoUrl);
    
    _selectedGender = ['Male', 'Female', 'Other', 'Prefer not to say'].contains(widget.user.gender) ? widget.user.gender : null;
    _selectedExperience = ['Beginner', 'Intermediate', 'Expert'].contains(widget.user.experience) ? widget.user.experience : 'Intermediate';
    _selectedAvailability = ['Morning', 'Day', 'Night'].contains(widget.user.availability) ? widget.user.availability : 'Day';
    _selectedCommitment = ['Low', 'Moderate', 'High'].contains(widget.user.commitment) ? widget.user.commitment : 'Moderate';
    _status = widget.user.status;
    
    _currentSkills = List.from(widget.initialSkills);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _bioController.dispose();
    _collegeController.dispose();
    _githubController.dispose();
    _photoUrlController.dispose();
    super.dispose();
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;

    try {
      final repo = ref.read(profileRepositoryProvider);
      
      // 1. Update Profile
      await repo.updateProfile(
        uid: widget.user.uid,
        displayName: _nameController.text,
        bio: _bioController.text,
        college: _collegeController.text,
        github: _githubController.text,
        gender: _selectedGender,
        experience: _selectedExperience,
        availability: _selectedAvailability,
        commitment: _selectedCommitment,
        status: _status,
        photoUrl: _photoUrlController.text,
      );

      // 2. Handle Skill Deletions
      for (final skillId in _skillsToDelete) {
        await repo.deleteUserSkill(skillId);
      }

      // 3. Handle Skill Additions / Updates
      for (final skill in _currentSkills) {
        if (skill.id.isEmpty) {
          // New skill
          await repo.addUserSkill(skill);
        } else {
          // Potential update
          final original = widget.initialSkills.firstWhere((s) => s.id == skill.id);
          if (original.rating != skill.rating) {
            await repo.updateUserSkill(skill.id, skill.rating);
          }
        }
      }

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Profile updated successfully!')),
        );
        Navigator.pop(context);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error updating profile: $e')),
        );
      }
    }
  }

  void _addSkill() {
    final skillController = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Skill'),
        content: TextField(
          controller: skillController,
          decoration: const InputDecoration(hintText: 'e.g. Flutter, Firebase, Python'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              if (skillController.text.isNotEmpty) {
                setState(() {
                  _currentSkills.add(UserSkill(
                    id: '',
                    userId: widget.user.uid,
                    skill: skillController.text,
                    category: 'unassigned',
                    rating: 3,
                  ));
                });
                Navigator.pop(context);
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profile'),
        actions: [
          IconButton(
            onPressed: _saveProfile,
            icon: const Icon(Icons.check_rounded, color: AppColors.accent),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            // 7. Profile Image
            _SectionHeader(title: 'Profile Picture', icon: Icons.camera_alt_rounded),
            _SectionCard(
              isDark: isDark,
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 40,
                    backgroundImage: _photoUrlController.text.isNotEmpty 
                        ? NetworkImage(_photoUrlController.text) 
                        : null,
                    child: _photoUrlController.text.isEmpty ? const Icon(Icons.person, size: 40) : null,
                  ),
                  const SizedBox(height: 12),
                  TextFormField(
                    controller: _photoUrlController,
                    decoration: _inputDecoration('Image URL', Icons.link_rounded),
                    onChanged: (v) => setState(() {}),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // 1. Personal Details
            _SectionHeader(title: 'Personal Details', icon: Icons.person_rounded),
            _SectionCard(
              isDark: isDark,
              child: Column(
                children: [
                  TextFormField(
                    controller: _nameController,
                    decoration: _inputDecoration('Display Name', Icons.badge_rounded),
                    validator: (v) => v!.isEmpty ? 'Name is required' : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _bioController,
                    decoration: _inputDecoration('Bio', Icons.info_outline_rounded),
                    maxLines: 3,
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    value: _selectedGender,
                    decoration: _inputDecoration('Gender', Icons.wc_rounded),
                    items: ['Male', 'Female', 'Other', 'Prefer not to say']
                        .map((g) => DropdownMenuItem(value: g, child: Text(g)))
                        .toList(),
                    onChanged: (v) => setState(() => _selectedGender = v),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // 2. Academic Details
            _SectionHeader(title: 'Academic Details', icon: Icons.school_rounded),
            _SectionCard(
              isDark: isDark,
              child: TextFormField(
                controller: _collegeController,
                decoration: _inputDecoration('College Name', Icons.location_city_rounded),
              ),
            ),
            const SizedBox(height: 24),

            // 3. Technical Details
            _SectionHeader(title: 'Technical Identity', icon: Icons.code_rounded),
            _SectionCard(
              isDark: isDark,
              child: TextFormField(
                controller: _githubController,
                decoration: _inputDecoration('GitHub Username', Icons.alternate_email_rounded),
              ),
            ),
            const SizedBox(height: 24),

            // 4. Skills Input
            _SectionHeader(
              title: 'Skills & Expertise', 
              icon: Icons.psychology_rounded,
              trailing: IconButton(
                onPressed: _addSkill,
                icon: const Icon(Icons.add_circle_outline_rounded, color: AppColors.accent),
              ),
            ),
            _SectionCard(
              isDark: isDark,
              child: _currentSkills.isEmpty
                ? const Center(child: Text('No skills added yet', style: TextStyle(color: Colors.grey)))
                : Column(
                    children: _currentSkills.map((UserSkill skill) => Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Row(
                        children: [
                          Expanded(child: Text(skill.skill, style: const TextStyle(fontWeight: FontWeight.w500))),
                          SizedBox(
                            width: 120,
                            child: Row(
                              children: List.generate(5, (index) => GestureDetector(
                                onTap: () => setState(() => _currentSkills[_currentSkills.indexOf(skill)] = skill.copyWith(rating: index + 1)),
                                child: Icon(
                                  Icons.star_rounded,
                                  size: 20,
                                  color: index < skill.rating ? Colors.amber : Colors.grey.withOpacity(0.3),
                                ),
                              )),
                            ),
                          ),
                          IconButton(
                            onPressed: () => setState(() {
                              if (skill.id.isNotEmpty) _skillsToDelete.add(skill.id);
                              _currentSkills.remove(skill);
                            }),
                            icon: const Icon(Icons.remove_circle_outline_rounded, color: Colors.redAccent, size: 20),
                          ),
                        ],
                      ),
                    )).toList(),
                  ),
            ),
            const SizedBox(height: 24),

            // 5. Preferences Input
            _SectionHeader(title: 'Preferences', icon: Icons.settings_rounded),
            _SectionCard(
              isDark: isDark,
              child: Column(
                children: [
                  DropdownButtonFormField<String>(
                    value: _selectedCommitment,
                    decoration: _inputDecoration('Commitment', Icons.timer_rounded),
                    items: ['Low', 'Moderate', 'High']
                        .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                        .toList(),
                    onChanged: (v) => setState(() => _selectedCommitment = v),
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    value: _selectedAvailability,
                    decoration: _inputDecoration('Time Preference', Icons.wb_sunny_rounded),
                    items: ['Morning', 'Day', 'Night']
                        .map((t) => DropdownMenuItem(value: t, child: Text(t)))
                        .toList(),
                    onChanged: (v) => setState(() => _selectedAvailability = v),
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    value: _selectedExperience,
                    decoration: _inputDecoration('Experience Level', Icons.trending_up_rounded),
                    items: ['Beginner', 'Intermediate', 'Expert']
                        .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                        .toList(),
                    onChanged: (v) => setState(() => _selectedExperience = v),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // 6. Participation Settings
            _SectionHeader(title: 'Status', icon: Icons.rocket_launch_rounded),
            _SectionCard(
              isDark: isDark,
              child: SwitchListTile(
                title: const Text('Hackathon Active Status'),
                subtitle: const Text('Are you looking for teams right now?'),
                value: _status == 'Active',
                onChanged: (v) => setState(() => _status = v ? 'Active' : 'Not Active'),
                activeColor: AppColors.accent,
                contentPadding: EdgeInsets.zero,
              ),
            ),
            
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: _saveProfile,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.accent,
                foregroundColor: Colors.white,
                minimumSize: const Size(double.infinity, 56),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
              ),
              child: const Text('Save Profile Changes', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            ),
            const SizedBox(height: 60),
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, size: 20),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
      filled: true,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.icon, this.trailing});
  final String title;
  final IconData icon;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Row(
        children: [
          Icon(icon, size: 18, color: AppColors.accent),
          const SizedBox(width: 8),
          Text(title.toUpperCase(), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1)),
          const Spacer(),
          if (trailing != null) trailing!,
        ],
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.child, required this.isDark});
  final Widget child;
  final bool isDark;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkCard : AppColors.lightCard,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isDark ? AppColors.darkDivider : AppColors.lightDivider),
      ),
      child: child,
    );
  }
}
