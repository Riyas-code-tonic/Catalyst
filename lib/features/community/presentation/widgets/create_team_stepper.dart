import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_gradients.dart';
import '../../../arena/data/hackathon_repository.dart';
import '../../../arena/domain/hackathon.dart';
import '../../../arena/presentation/providers/arena_providers.dart';
import '../providers/community_providers.dart';

class CreateTeamStepper extends ConsumerStatefulWidget {
  const CreateTeamStepper({super.key, this.preselectedHackathon});
  
  final Hackathon? preselectedHackathon;

  @override
  ConsumerState<CreateTeamStepper> createState() => _CreateTeamStepperState();
}

class _CreateTeamStepperState extends ConsumerState<CreateTeamStepper> {
  int _currentStep = 0;
  
  // Step 1: Details
  final _nameCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _ideaCtrl = TextEditingController();

  // Step 2: Hackathon & Roles
  Hackathon? _selectedHackathon;
  final Map<String, int> _roleRequirements = {};

  // Step 3: Preferences
  String _commitment = 'moderate';
  String _timePref = 'day';
  String _expPref = 'intermediate';

  @override
  void initState() {
    super.initState();
    _nameCtrl.addListener(() {
      if (_currentStep == 0) setState(() {});
    });
    
    if (widget.preselectedHackathon != null) {
      _selectedHackathon = widget.preselectedHackathon;
      for (var role in _selectedHackathon!.allowedRoles) {
        _roleRequirements[role] = 0;
      }
    }
  }

  @override
  void dispose() {
    _nameCtrl.dispose();
    _descCtrl.dispose();
    _ideaCtrl.dispose();
    super.dispose();
  }

  void _nextStep() {
    if (_currentStep < 3) {
      setState(() => _currentStep++);
    }
  }

  void _prevStep() {
    if (_currentStep > 0) {
      setState(() => _currentStep--);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Container(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom,
      ),
      decoration: BoxDecoration(
        color: isDark ? AppColors.darkSurface : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 12),
          Center(
            child: Container(
              width: 40, height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          const SizedBox(height: 24),
          _buildProgressHeader(),
          const SizedBox(height: 24),
          Flexible(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: _buildCurrentStep(isDark, theme),
            ),
          ),
          _buildActions(isDark),
        ],
      ),
    );
  }

  Widget _buildProgressHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: List.generate(4, (i) {
          final isActive = i <= _currentStep;
          return Expanded(
            child: Container(
              height: 4,
              margin: EdgeInsets.only(right: i == 3 ? 0 : 8),
              decoration: BoxDecoration(
                color: isActive 
                  ? AppColors.accent 
                  : Colors.grey.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildCurrentStep(bool isDark, ThemeData theme) {
    switch (_currentStep) {
      case 0: return _buildStepDetails(isDark, theme);
      case 1: return _buildStepRoles(isDark, theme);
      case 2: return _buildStepPreferences(isDark, theme);
      case 3: return _buildStepReview(isDark, theme);
      default: return const SizedBox.shrink();
    }
  }

  // --- Step 1: Details ---
  Widget _buildStepDetails(bool isDark, ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Team Details', style: theme.textTheme.headlineSmall),
        const SizedBox(height: 8),
        Text('Give your team a unique identity', style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey)),
        const SizedBox(height: 24),
        TextField(
          controller: _nameCtrl,
          decoration: const InputDecoration(
            labelText: 'Team Name *',
            prefixIcon: Icon(Icons.group_rounded),
          ),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: _descCtrl,
          maxLines: 2,
          decoration: const InputDecoration(
            labelText: 'Description',
            prefixIcon: Icon(Icons.description_rounded),
          ),
        ),
        const SizedBox(height: 16),
        TextField(
          controller: _ideaCtrl,
          maxLines: 3,
          decoration: const InputDecoration(
            labelText: 'Team Idea / Project (Optional)',
            hintText: 'What do you plan to build?',
            prefixIcon: Icon(Icons.lightbulb_rounded),
          ),
        ),
      ],
    );
  }

  // --- Step 2: Roles & Hackathon ---
  Widget _buildStepRoles(bool isDark, ThemeData theme) {
    final hackathonsAsync = ref.watch(hackathonsByStatusProvider('active'));
      
    // Simplified: just get all hackathons to pick from
    final allHackathonsAsync = ref.watch(StreamProvider((ref) => 
      ref.read(hackathonRepositoryProvider).watchHackathonsByStatus('active')));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Roles & Hackathon', style: theme.textTheme.headlineSmall),
        const SizedBox(height: 8),
        Text('Select which hackathon you are joining', style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey)),
        const SizedBox(height: 16),
        
        allHackathonsAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Text('Error: $e'),
          data: (list) {
            if (list.isEmpty) return const Text('No active hackathons found.');
            return DropdownButtonFormField<Hackathon>(
              value: _selectedHackathon,
              decoration: const InputDecoration(
                labelText: 'Select Hackathon',
                prefixIcon: Icon(Icons.emoji_events_rounded),
              ),
              items: list.map((h) => DropdownMenuItem(
                value: h,
                child: Text(h.title),
              )).toList(),
              onChanged: (h) {
                setState(() {
                  _selectedHackathon = h;
                  _roleRequirements.clear();
                  if (h != null) {
                    for (var role in h.allowedRoles) {
                      _roleRequirements[role] = 0;
                    }
                  }
                });
              },
            );
          },
        ),
        
        if (_selectedHackathon != null) ...[
          const SizedBox(height: 24),
          const Text('Team Requirements', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          const SizedBox(height: 8),
          const Text('How many participants do you need for each role?', style: TextStyle(color: Colors.grey, fontSize: 12)),
          const SizedBox(height: 12),
          ..._selectedHackathon!.allowedRoles.map((role) => Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: Row(
              children: [
                Expanded(child: Text(role)),
                IconButton(
                  onPressed: () => setState(() {
                    if (_roleRequirements[role]! > 0) _roleRequirements[role] = _roleRequirements[role]! - 1;
                  }),
                  icon: const Icon(Icons.remove_circle_outline),
                ),
                Text('${_roleRequirements[role]}', style: const TextStyle(fontWeight: FontWeight.bold)),
                IconButton(
                  onPressed: () => setState(() {
                    _roleRequirements[role] = _roleRequirements[role]! + 1;
                  }),
                  icon: const Icon(Icons.add_circle_outline),
                ),
              ],
            ),
          )),
        ],
      ],
    );
  }

  // --- Step 3: Preferences ---
  Widget _buildStepPreferences(bool isDark, ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Team Preferences', style: theme.textTheme.headlineSmall),
        const SizedBox(height: 8),
        Text('Set expectations for potential teammates', style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey)),
        const SizedBox(height: 24),
        
        _buildChoiceChip('Commitment Level', ['low', 'moderate', 'hardcore'], _commitment, (val) => setState(() => _commitment = val)),
        const SizedBox(height: 24),
        _buildChoiceChip('Preferred Working Time', ['morning', 'day', 'night'], _timePref, (val) => setState(() => _timePref = val)),
        const SizedBox(height: 24),
        _buildChoiceChip('Preferred Experience', ['beginner', 'intermediate', 'advanced'], _expPref, (val) => setState(() => _expPref = val)),
      ],
    );
  }

  Widget _buildChoiceChip(String label, List<String> options, String current, Function(String) onSelected) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          children: options.map((opt) {
            final isSelected = current == opt;
            return ChoiceChip(
              label: Text(opt[0].toUpperCase() + opt.substring(1)),
              selected: isSelected,
              onSelected: (s) {
                if (s) onSelected(opt);
              },
              selectedColor: AppColors.accent.withValues(alpha: 0.2),
              labelStyle: TextStyle(
                color: isSelected ? AppColors.accent : Colors.grey,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  // --- Step 4: Review ---
  Widget _buildStepReview(bool isDark, ThemeData theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Review & Create', style: theme.textTheme.headlineSmall),
        const SizedBox(height: 16),
        _buildReviewItem('Name', _nameCtrl.text),
        _buildReviewItem('Hackathon', _selectedHackathon?.title ?? 'None'),
        _buildReviewItem('Commitment', _commitment),
        _buildReviewItem('Roles Needed', _roleRequirements.entries
            .where((e) => e.value > 0)
            .map((e) => '${e.key}: ${e.value}')
            .join(', ')
            .isEmpty ? 'None specified' : _roleRequirements.entries.where((e) => e.value > 0).map((e) => '${e.key}: ${e.value}').join(', ')),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.accent.withValues(alpha: 0.05),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: AppColors.accent.withValues(alpha: 0.2)),
          ),
          child: const Row(
            children: [
              Icon(Icons.info_outline_rounded, color: AppColors.accent),
              SizedBox(width: 12),
              Expanded(
                child: Text(
                  'By creating this team, you will automatically be assigned as the Leader.',
                  style: TextStyle(fontSize: 12, color: AppColors.accent),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildReviewItem(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        ],
      ),
    );
  }

  Widget _buildActions(bool isDark) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Row(
        children: [
          if (_currentStep > 0)
            Expanded(
              child: TextButton(
                onPressed: _prevStep,
                child: const Text('Back'),
              ),
            ),
          if (_currentStep > 0) const SizedBox(width: 16),
          Consumer(
            builder: (context, ref, _) {
              final createState = ref.watch(createTeamNotifierProvider);
              final isLoading = createState.isLoading;
              
              return Expanded(
                flex: 2,
                child: ElevatedButton(
                  onPressed: (_canGoNext() && !isLoading) 
                    ? (_currentStep == 3 ? _createTeam : _nextStep) 
                    : null,
                  child: isLoading 
                    ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                    : Text(_currentStep == 3 ? 'Create Team' : 'Continue'),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  bool _canGoNext() {
    if (_currentStep == 0) return _nameCtrl.text.trim().isNotEmpty;
    if (_currentStep == 1) return _selectedHackathon != null;
    return true;
  }

  void _createTeam() async {
    final team = await ref.read(createTeamNotifierProvider.notifier).createTeam(
      name: _nameCtrl.text.trim(),
      description: _descCtrl.text.trim(),
      teamIdea: _ideaCtrl.text.trim(),
      hackathonId: _selectedHackathon?.id,
      roleRequirements: _roleRequirements,
      commitment: _commitment,
      timePreference: _timePref,
      experiencePreference: _expPref,
    );

    if (mounted && team != null) {
      Navigator.pop(context);
    }
  }
}
