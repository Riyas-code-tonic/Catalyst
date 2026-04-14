import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../onboarding_provider.dart';
import '../../domain/onboarding_form.dart';

class OnboardingScreen extends ConsumerWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final step = ref.watch(onboardingStepProvider);

    // Listen for submit completion — router handles redirect automatically
    ref.listen(onboardingNotifierProvider, (_, next) {
      if (next.hasError) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(next.error.toString()),
            backgroundColor: Colors.red,
          ),
        );
      }
    });

    return Scaffold(
      backgroundColor: const Color(0xFFC4E4FF),
      body: SafeArea(
        child: Column(
          children: [
            _ProgressHeader(step: step),
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                child: switch (step) {
                  0 => const _StepBasicInfo(),
                  1 => const _StepSkills(),
                  2 => const _StepAvailability(),
                  3 => const _StepReview(),
                  _ => const SizedBox.shrink(),
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Progress Header
// ─────────────────────────────────────────────

class _ProgressHeader extends StatelessWidget {
  const _ProgressHeader({required this.step});
  final int step;

  static const _titles = [
    'Basic Info',
    'Your Skills',
    'Availability',
    'Review',
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: List.generate(4, (i) {
              return Expanded(
                child: Container(
                  margin: const EdgeInsets.only(right: 4),
                  height: 4,
                  decoration: BoxDecoration(
                    color: i <= step
                        ? const Color(0xFFD20062)
                        : Colors.white.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: 12),
          Text(
            'Step ${step + 1} of 4',
            style: const TextStyle(color: Colors.black45, fontSize: 12),
          ),
          Text(
            _titles[step],
            style: const TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Color(0xFFD20062),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Step 1: Basic Info
// ─────────────────────────────────────────────

class _StepBasicInfo extends ConsumerStatefulWidget {
  const _StepBasicInfo();

  @override
  ConsumerState<_StepBasicInfo> createState() => _StepBasicInfoState();
}

class _StepBasicInfoState extends ConsumerState<_StepBasicInfo> {
  final _nameController = TextEditingController();
  final _bioController = TextEditingController();
  final _collegeController = TextEditingController();
  final _githubController = TextEditingController();
  String _gender = '';

  @override
  void initState() {
    super.initState();
    // Pre-fill if user already entered something
    final form = ref.read(onboardingFormProvider);
    _nameController.text = form.displayName;
    _bioController.text = form.bio;
    _collegeController.text = form.college;
    _githubController.text = form.github;
    _gender = form.gender;
  }

  @override
  void dispose() {
    _nameController.dispose();
    _bioController.dispose();
    _collegeController.dispose();
    _githubController.dispose();
    super.dispose();
  }

  bool get _isValid =>
      _nameController.text.trim().isNotEmpty &&
      _collegeController.text.trim().isNotEmpty &&
      _gender.isNotEmpty;

  void _next() {
    ref.read(onboardingFormProvider.notifier).update((f) => f.copyWith(
          displayName: _nameController.text.trim(),
          bio: _bioController.text.trim(),
          college: _collegeController.text.trim(),
          github: _githubController.text.trim(),
          gender: _gender,
        ));
    ref.read(onboardingStepProvider.notifier).state = 1;
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          _Field(_nameController, 'Full Name *', Icons.person),
          const SizedBox(height: 16),
          _Field(_bioController, 'Short Bio', Icons.info_outline, maxLines: 3),
          const SizedBox(height: 16),
          _Field(_collegeController, 'College / University *', Icons.school),
          const SizedBox(height: 16),
          _Field(_githubController, 'GitHub Username', Icons.code),
          const SizedBox(height: 20),

          // Gender selector
          Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Gender *',
              style: TextStyle(
                color: Colors.black54,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: ['Male', 'Female', 'Other', 'Prefer not to say']
                .map((g) => Expanded(
                      child: GestureDetector(
                        onTap: () => setState(() => _gender = g),
                        child: Container(
                          margin: const EdgeInsets.only(right: 8),
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: _gender == g
                                ? const Color(0xFFD6589F)
                                : Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                              color: _gender == g
                                  ? const Color(0xFFD6589F)
                                  : Colors.grey.shade300,
                            ),
                          ),
                          child: Text(
                            g.length > 6 ? g.split(' ')[0] : g,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: _gender == g
                                  ? Colors.white
                                  : Colors.black87,
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ))
                .toList(),
          ),

          const SizedBox(height: 32),
          _NextButton(onPressed: _isValid ? _next : null),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Step 2: Skills
// ─────────────────────────────────────────────

class _StepSkills extends ConsumerStatefulWidget {
  const _StepSkills();

  @override
  ConsumerState<_StepSkills> createState() => _StepSkillsState();
}

class _StepSkillsState extends ConsumerState<_StepSkills> {
  final List<SkillEntry> _selected = [];

  // Predefined skill options grouped by category
  static const _skillOptions = {
    'Frontend': ['Flutter', 'React', 'Vue', 'Angular', 'Swift', 'Kotlin'],
    'Backend': ['Node.js', 'Python', 'Django', 'FastAPI', 'Go', 'Java', 'Dart Frog'],
    'Design': ['Figma', 'UI/UX', 'Graphic Design', 'Motion Design'],
    'ML / AI': ['TensorFlow', 'PyTorch', 'Data Science', 'NLP', 'Computer Vision'],
    'DevOps': ['Docker', 'Kubernetes', 'AWS', 'GCP', 'Firebase', 'CI/CD'],
    'Other': ['Blockchain', 'AR/VR', 'IoT', 'Game Dev', 'Cybersecurity'],
  };

  @override
  void initState() {
    super.initState();
    final form = ref.read(onboardingFormProvider);
    _selected.addAll(form.skills);
  }

  bool _isSelected(String skill) => _selected.any((s) => s.skill == skill);

  void _toggle(String skill, String category) {
    setState(() {
      if (_isSelected(skill)) {
        _selected.removeWhere((s) => s.skill == skill);
      } else {
        _selected.add(SkillEntry(skill: skill, category: category));
      }
    });
  }

  void _updateRating(String skill, int rating) {
    setState(() {
      final entry = _selected.firstWhere((s) => s.skill == skill);
      entry.rating = rating;
    });
  }

  void _next() {
    ref.read(onboardingFormProvider.notifier)
        .update((f) => f.copyWith(skills: List.from(_selected)));
    ref.read(onboardingStepProvider.notifier).state = 2;
  }

  void _back() {
    ref.read(onboardingStepProvider.notifier).state = 0;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Pick your skills and rate your level',
                  style: TextStyle(color: Colors.black54),
                ),
                const SizedBox(height: 20),

                // Skill chips grouped by category
                ..._skillOptions.entries.map((entry) => Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          entry.key,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFD20062),
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: entry.value.map((skill) {
                            final selected = _isSelected(skill);
                            return GestureDetector(
                              onTap: () => _toggle(skill, entry.key),
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 14, vertical: 8),
                                decoration: BoxDecoration(
                                  color: selected
                                      ? const Color(0xFFD6589F)
                                      : Colors.white,
                                  borderRadius: BorderRadius.circular(20),
                                  border: Border.all(
                                    color: selected
                                        ? const Color(0xFFD6589F)
                                        : Colors.grey.shade300,
                                  ),
                                ),
                                child: Text(
                                  skill,
                                  style: TextStyle(
                                    color: selected
                                        ? Colors.white
                                        : Colors.black87,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 16),
                      ],
                    )),

                // Rating for selected skills
                if (_selected.isNotEmpty) ...[
                  const Divider(),
                  const SizedBox(height: 8),
                  const Text(
                    'Rate your level in each selected skill',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Color(0xFFD20062),
                    ),
                  ),
                  const SizedBox(height: 12),
                  ..._selected.map((entry) => _SkillRatingRow(
                        skill: entry.skill,
                        rating: entry.rating,
                        onRatingChanged: (r) => _updateRating(entry.skill, r),
                      )),
                ],
              ],
            ),
          ),
        ),
        _BottomNavRow(
          onBack: _back,
          onNext: _selected.isNotEmpty ? _next : null,
        ),
      ],
    );
  }
}

class _SkillRatingRow extends StatelessWidget {
  const _SkillRatingRow({
    required this.skill,
    required this.rating,
    required this.onRatingChanged,
  });

  final String skill;
  final int rating;
  final ValueChanged<int> onRatingChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [
          Expanded(
            child: Text(
              skill,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
          Row(
            children: List.generate(5, (i) {
              final filled = i < rating;
              return GestureDetector(
                onTap: () => onRatingChanged(i + 1),
                child: Icon(
                  filled ? Icons.star : Icons.star_border,
                  color: const Color(0xFFD6589F),
                  size: 24,
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Step 3: Availability
// ─────────────────────────────────────────────

class _StepAvailability extends ConsumerStatefulWidget {
  const _StepAvailability();

  @override
  ConsumerState<_StepAvailability> createState() => _StepAvailabilityState();
}

class _StepAvailabilityState extends ConsumerState<_StepAvailability> {
  String _experience = '';
  String _availability = '';
  String _commitment = '';

  @override
  void initState() {
    super.initState();
    final form = ref.read(onboardingFormProvider);
    _experience = form.experience;
    _availability = form.availability;
    _commitment = form.commitment;
  }

  bool get _isValid =>
      _experience.isNotEmpty &&
      _availability.isNotEmpty &&
      _commitment.isNotEmpty;

  void _next() {
    ref.read(onboardingFormProvider.notifier).update((f) => f.copyWith(
          experience: _experience,
          availability: _availability,
          commitment: _commitment,
        ));
    ref.read(onboardingStepProvider.notifier).state = 3;
  }

  void _back() => ref.read(onboardingStepProvider.notifier).state = 1;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _OptionGroup(
                  title: 'Experience Level *',
                  options: const ['Beginner', 'Intermediate', 'Expert'],
                  selected: _experience,
                  onSelect: (v) => setState(() => _experience = v),
                ),
                const SizedBox(height: 24),
                _OptionGroup(
                  title: 'Availability *',
                  options: const [
                    'Weekends only',
                    'Evenings',
                    'Full-time',
                    'Flexible',
                  ],
                  selected: _availability,
                  onSelect: (v) => setState(() => _availability = v),
                ),
                const SizedBox(height: 24),
                _OptionGroup(
                  title: 'Commitment Level *',
                  options: const ['Low', 'Medium', 'High'],
                  selected: _commitment,
                  onSelect: (v) => setState(() => _commitment = v),
                  descriptions: const {
                    'Low': 'Just exploring, casual participation',
                    'Medium': 'Dedicated but balanced',
                    'High': 'All-in, winning is the goal',
                  },
                ),
              ],
            ),
          ),
        ),
        _BottomNavRow(
          onBack: _back,
          onNext: _isValid ? _next : null,
        ),
      ],
    );
  }
}

class _OptionGroup extends StatelessWidget {
  const _OptionGroup({
    required this.title,
    required this.options,
    required this.selected,
    required this.onSelect,
    this.descriptions,
  });

  final String title;
  final List<String> options;
  final String selected;
  final ValueChanged<String> onSelect;
  final Map<String, String>? descriptions;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: Color(0xFFD20062),
          ),
        ),
        const SizedBox(height: 12),
        ...options.map((opt) {
          final isSelected = selected == opt;
          return GestureDetector(
            onTap: () => onSelect(opt),
            child: Container(
              width: double.infinity,
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
              decoration: BoxDecoration(
                color: isSelected ? const Color(0xFFD6589F) : Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: isSelected
                      ? const Color(0xFFD6589F)
                      : Colors.grey.shade300,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    opt,
                    style: TextStyle(
                      color: isSelected ? Colors.white : Colors.black87,
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                  if (descriptions?[opt] != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      descriptions![opt]!,
                      style: TextStyle(
                        color: isSelected
                            ? Colors.white.withValues(alpha: 0.8)
                            : Colors.black45,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// Step 4: Review + Submit
// ─────────────────────────────────────────────

class _StepReview extends ConsumerWidget {
  const _StepReview();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final form = ref.watch(onboardingFormProvider);
    final submitState = ref.watch(onboardingNotifierProvider);
    final isLoading = submitState.isLoading;

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Everything look good?',
                  style: TextStyle(color: Colors.black54),
                ),
                const SizedBox(height: 20),

                _ReviewCard(title: 'Basic Info', rows: [
                  _row('Name', form.displayName),
                  _row('Bio', form.bio.isEmpty ? '—' : form.bio),
                  _row('Gender', form.gender),
                  _row('College', form.college),
                  _row('GitHub', form.github.isEmpty ? '—' : '@${form.github}'),
                ]),

                const SizedBox(height: 16),

                _ReviewCard(title: 'Skills (${form.skills.length})', rows: [
                  ...form.skills.map(
                    (s) => _row(s.skill, '★' * s.rating.toInt() + '☆' * (5 - s.rating.toInt()).toInt()),

                  ),
                  if (form.skills.isEmpty) _row('', 'No skills selected'),
                ]),

                const SizedBox(height: 16),

                _ReviewCard(title: 'Availability', rows: [
                  _row('Experience', form.experience),
                  _row('Availability', form.availability),
                  _row('Commitment', form.commitment),
                ]),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            children: [
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed: isLoading
                      ? null
                      : () => ref
                          .read(onboardingNotifierProvider.notifier)
                          .submit(),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFD20062),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  child: isLoading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : const Text(
                          "Let's Go 🚀",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                ),
              ),
              const SizedBox(height: 12),
              TextButton(
                onPressed: isLoading
                    ? null
                    : () => ref
                        .read(onboardingStepProvider.notifier)
                        .state = 2,
                child: const Text(
                  'Go back and edit',
                  style: TextStyle(color: Colors.black54),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  TableRow _row(String label, String value) => TableRow(children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Text(label,
              style: const TextStyle(color: Colors.black45, fontSize: 13)),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Text(value,
              style: const TextStyle(
                  fontWeight: FontWeight.w500, fontSize: 13)),
        ),
      ]);
}

class _ReviewCard extends StatelessWidget {
  const _ReviewCard({required this.title, required this.rows});
  final String title;
  final List<TableRow> rows;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              color: Color(0xFFD20062),
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 10),
          Table(
            columnWidths: const {
              0: FlexColumnWidth(1),
              1: FlexColumnWidth(2),
            },
            children: rows,
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────
// Shared Widgets
// ─────────────────────────────────────────────

class _Field extends StatelessWidget {
  const _Field(this.controller, this.label, this.icon,
      {this.maxLines = 1});

  final TextEditingController controller;
  final String label;
  final IconData icon;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: const Color(0xFFD6589F)),
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: Color(0xFFD6589F)),
        ),
      ),
    );
  }
}

class _NextButton extends StatelessWidget {
  const _NextButton({required this.onPressed});
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFD6589F),
          foregroundColor: Colors.white,
          disabledBackgroundColor: Colors.grey.shade300,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
        child: const Text(
          'Continue',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}

class _BottomNavRow extends StatelessWidget {
  const _BottomNavRow({required this.onBack, required this.onNext});
  final VoidCallback onBack;
  final VoidCallback? onNext;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Row(
        children: [
          OutlinedButton(
            onPressed: onBack,
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFFD6589F),
              side: const BorderSide(color: Color(0xFFD6589F)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
              padding:
                  const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
            ),
            child: const Text('Back'),
          ),
          const SizedBox(width: 16),
          Expanded(child: _NextButton(onPressed: onNext)),
        ],
      ),
    );
  }
}