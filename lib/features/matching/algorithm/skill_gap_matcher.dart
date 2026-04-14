import '../../profile/domain/user_skill.dart';

class SkillGapMatcher {
  static const _categoryImportance = {
    'Frontend': 1.0,
    'Backend': 1.0,
    'Design': 0.9,
    'ML / AI': 0.85,
    'DevOps': 0.8,
    'Other': 0.7,
  };

  static Map<String, int> teamCoverage(List<UserSkill> memberSkills) {
    final coverage = <String, int>{};
    for (final skill in memberSkills) {
      final existing = coverage[skill.skill] ?? 0;
      if (skill.rating > existing) {
        coverage[skill.skill] = skill.rating;
      }
    }
    return coverage;
  }


  static SkillGapResult score({
    required Map<String, int> teamCoverage,
    required List<UserSkill> candidateSkills,
    required List<String>? roleSlots,
  }) {
    if (candidateSkills.isEmpty) {
      return const SkillGapResult(score: 0, explanation: 'No skills listed');
    }

    double totalValue = 0;
    double maxPossibleValue = 0;
    final gaps = <String>[];
    final upgrades = <String>[];

    for (final skill in candidateSkills) {
      final importance = _categoryImportance[skill.category] ?? 0.7;
      final ratingWeight = skill.rating / 5.0;

      // Bonus if this skill matches a declared role slot
      final roleBoost = (roleSlots != null &&
              roleSlots.any((r) =>
                  r.toLowerCase().contains(skill.skill.toLowerCase()) ||
                  skill.skill.toLowerCase().contains(r.toLowerCase())))
          ? 0.3
          : 0.0;

      final existingRating = teamCoverage[skill.skill] ?? 0;

      if (existingRating == 0) {
      
        final value = importance * ratingWeight * (1.0 + roleBoost);
        totalValue += value;
        gaps.add(skill.skill);
      } else if (skill.rating > existingRating) {
       
        final upgrade =
            importance * ((skill.rating - existingRating) / 5.0) * 0.5;
        totalValue += upgrade;
        upgrades.add(skill.skill);
      }
     

      maxPossibleValue += importance * 1.0 * (1.0 + roleBoost);
    }

    final normalized = maxPossibleValue > 0
        ? (totalValue / maxPossibleValue).clamp(0.0, 1.0)
        : 0.0;

  
    final parts = <String>[];
    if (gaps.isNotEmpty) parts.add('Fills gaps: ${gaps.join(", ")}');
    if (upgrades.isNotEmpty) parts.add('Upgrades: ${upgrades.join(", ")}');
    if (parts.isEmpty) parts.add('Skills already covered by team');

    return SkillGapResult(
      score: normalized,
      explanation: parts.join('. '),
    );
  }
}


class SkillGapResult {
  const SkillGapResult({required this.score, required this.explanation});

  final double score;
  
  final String explanation;
}
