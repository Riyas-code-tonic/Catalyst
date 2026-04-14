import '../../profile/domain/user_skill.dart';

/// Analyzes which skills a team is missing and scores how well
/// a candidate fills those gaps.
///
/// ## Algorithm
/// 1. Aggregate all existing team members' skills into a coverage map.
/// 2. Compare against a set of "ideal skills" (all skill categories or
///    the team's declared role slots).
/// 3. For each candidate, score: how many uncovered skills they bring,
///    weighted by their rating.
class SkillGapMatcher {
  /// All skills the platform tracks, grouped by category importance.
  /// Higher weight = more impactful gap to fill.
  static const _categoryImportance = {
    'Frontend': 1.0,
    'Backend': 1.0,
    'Design': 0.9,
    'ML / AI': 0.85,
    'DevOps': 0.8,
    'Other': 0.7,
  };

  /// Build a skill coverage map for a team.
  ///
  /// Returns {skillName: bestRating} for all skills present on the team.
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

  /// Score a candidate against the team's existing coverage.
  ///
  /// Returns a normalized score in [0.0, 1.0] where:
  /// - 1.0 = perfectly fills all gaps with high ratings
  /// - 0.0 = adds nothing new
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
        // Complete gap fill — high value
        final value = importance * ratingWeight * (1.0 + roleBoost);
        totalValue += value;
        gaps.add(skill.skill);
      } else if (skill.rating > existingRating) {
        // Upgrade existing skill — partial value
        final upgrade =
            importance * ((skill.rating - existingRating) / 5.0) * 0.5;
        totalValue += upgrade;
        upgrades.add(skill.skill);
      }
      // Redundant skill → no value added

      maxPossibleValue += importance * 1.0 * (1.0 + roleBoost);
    }

    final normalized = maxPossibleValue > 0
        ? (totalValue / maxPossibleValue).clamp(0.0, 1.0)
        : 0.0;

    // Build explanation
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

/// Result of a skill gap analysis for one candidate.
class SkillGapResult {
  const SkillGapResult({required this.score, required this.explanation});

  /// Normalized score in [0.0, 1.0].
  final double score;

  /// Human-readable explanation of why this score was given.
  final String explanation;
}
