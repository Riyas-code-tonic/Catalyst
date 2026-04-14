class OnboardingForm {
  // Step 1
  final String displayName;
  final String bio;
  final String gender;
  final String college;
  final String github;

  // Step 2
  final List<SkillEntry> skills;

  // Step 3
  final String experience;
  final String availability;
  final String commitment;

  const OnboardingForm({
    this.displayName = '',
    this.bio = '',
    this.gender = '',
    this.college = '',
    this.github = '',
    this.skills = const [],
    this.experience = '',
    this.availability = '',
    this.commitment = '',
  });

  OnboardingForm copyWith({
    String? displayName,
    String? bio,
    String? gender,
    String? college,
    String? github,
    List<SkillEntry>? skills,
    String? experience,
    String? availability,
    String? commitment,
  }) {
    return OnboardingForm(
      displayName: displayName ?? this.displayName,
      bio: bio ?? this.bio,
      gender: gender ?? this.gender,
      college: college ?? this.college,
      github: github ?? this.github,
      skills: skills ?? this.skills,
      experience: experience ?? this.experience,
      availability: availability ?? this.availability,
      commitment: commitment ?? this.commitment,
    );
  }
}

class SkillEntry {
  final String skill;
  final String category;
  int rating; // 1–5

  SkillEntry({
    required this.skill,
    required this.category,
    this.rating = 3,
  });
}