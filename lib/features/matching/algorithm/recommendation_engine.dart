import '../../auth/domain/app_user.dart';
import '../../profile/domain/user_skill.dart';
import '../../community/domain/team.dart';
import 'skill_gap_matcher.dart';
import 'compatibility_scorer.dart';

class RecommendationWeights {
  const RecommendationWeights({
    this.skill = 0.6,
    this.time = 0.2,
    this.commitment = 0.15,
    this.experience = 0.05,
  });

  final double skill;
  final double time;
  final double commitment;
  final double experience;

  /// Sum must equal 1.0.
  double get total => skill + time + commitment + experience;
}

class RecommendationEngine {

  static const defaultWeights = RecommendationWeights();

  static List<Recommendation> recommend({
    required Team team,
    required List<AppUser> teamMembers,
    required List<UserSkill> teamMemberSkills,
    required List<AppUser> candidates,
    required Map<String, List<UserSkill>> candidateSkillsMap,
    RecommendationWeights weights = defaultWeights,
  }) {
    if (candidates.isEmpty) return [];

    final coverage = SkillGapMatcher.teamCoverage(teamMemberSkills);

    final teamAvailability = _mode(
        teamMembers.map((m) => m.availability ?? 'Flexible').toList());
    final teamCommitment =
        _mode(teamMembers.map((m) => m.commitment ?? 'Medium').toList());
    final teamExperience = _mode(
        teamMembers.map((m) => m.experience ?? 'Intermediate').toList());

    final results = <Recommendation>[];

    for (final candidate in candidates) {
      final skills = candidateSkillsMap[candidate.uid] ?? [];

      // Skill gap score
      final skillResult = SkillGapMatcher.score(
        teamCoverage: coverage,
        candidateSkills: skills,
        roleSlots: team.roleSlots.isNotEmpty ? team.roleSlots : null,
      );

      final compatResult = CompatibilityScorer.score(
        teamAvailability: teamAvailability,
        teamCommitment: teamCommitment,
        teamExperience: teamExperience,
        candidateAvailability: candidate.availability ?? 'Flexible',
        candidateCommitment: candidate.commitment ?? 'Medium',
        candidateExperience: candidate.experience ?? 'Intermediate',
      );

      final finalScore = (weights.skill * skillResult.score) +
          (weights.time * compatResult.timeScore) +
          (weights.commitment * compatResult.commitmentScore) +
          (weights.experience * compatResult.experienceScore);

      final explanation = [
        'Skill fit: ${(skillResult.score * 100).round()}% — ${skillResult.explanation}',
        'Compatibility: ${(compatResult.combined * 100).round()}% — ${compatResult.explanation}',
      ].join('\n');

      results.add(Recommendation(
        candidate: candidate,
        score: finalScore.clamp(0.0, 1.0),
        skillScore: skillResult.score,
        compatibilityScore: compatResult.combined,
        explanation: explanation,
      ));
    }

    results.sort((a, b) => b.score.compareTo(a.score));

    return results;
  }

  static String _mode(List<String> values) {
    if (values.isEmpty) return '';
    final freq = <String, int>{};
    for (final v in values) {
      freq[v] = (freq[v] ?? 0) + 1;
    }
    return freq.entries.reduce((a, b) => a.value >= b.value ? a : b).key;
  }
}

class Recommendation {
  const Recommendation({
    required this.candidate,
    required this.score,
    required this.skillScore,
    required this.compatibilityScore,
    required this.explanation,
  });

  final AppUser candidate;

  final double score;

  final double skillScore;

  final double compatibilityScore;

  final String explanation;

  String get percentLabel => '${(score * 100).round()}%';
}