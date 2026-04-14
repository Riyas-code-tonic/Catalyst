import '../../auth/domain/app_user.dart';
import '../../profile/domain/user_skill.dart';
import '../../community/domain/team.dart';
import 'skill_gap_matcher.dart';
import 'compatibility_scorer.dart';

/// Final weights for combining skill and compatibility scores.
///
/// These are the knobs to tune the balance between:
///   - Finding people who fill skill gaps vs.
///   - Finding people who match the team's work style.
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

/// The recommendation engine combines skill gap analysis with
/// compatibility scoring to produce a ranked list of candidates.
class RecommendationEngine {
  /// Default weights per the spec.
  static const defaultWeights = RecommendationWeights();

  /// Generate ranked recommendations of candidates for a team.
  ///
  /// ## Parameters
  /// - [team]: The team looking for members.
  /// - [teamMembers]: Profiles of existing team members.
  /// - [teamMemberSkills]: Skills of all existing members (flat list).
  /// - [candidates]: All potential candidates (already filtered to exclude
  ///   existing members).
  /// - [candidateSkillsMap]: Map from userId → their skills.
  /// - [weights]: Scoring weights (defaults to 60/20/15/5).
  ///
  /// ## Returns
  /// A list of [Recommendation] sorted by score (highest first).
  static List<Recommendation> recommend({
    required Team team,
    required List<AppUser> teamMembers,
    required List<UserSkill> teamMemberSkills,
    required List<AppUser> candidates,
    required Map<String, List<UserSkill>> candidateSkillsMap,
    RecommendationWeights weights = defaultWeights,
  }) {
    if (candidates.isEmpty) return [];

    // 1. Build team skill coverage
    final coverage = SkillGapMatcher.teamCoverage(teamMemberSkills);

    // 2. Determine team's dominant availability / commitment / experience
    //    (mode — most common value among members)
    final teamAvailability = _mode(
        teamMembers.map((m) => m.availability ?? 'Flexible').toList());
    final teamCommitment =
        _mode(teamMembers.map((m) => m.commitment ?? 'Medium').toList());
    final teamExperience = _mode(
        teamMembers.map((m) => m.experience ?? 'Intermediate').toList());

    // 3. Score each candidate
    final results = <Recommendation>[];

    for (final candidate in candidates) {
      final skills = candidateSkillsMap[candidate.uid] ?? [];

      // Skill gap score
      final skillResult = SkillGapMatcher.score(
        teamCoverage: coverage,
        candidateSkills: skills,
        roleSlots: team.roleSlots.isNotEmpty ? team.roleSlots : null,
      );

      // Compatibility score
      final compatResult = CompatibilityScorer.score(
        teamAvailability: teamAvailability,
        teamCommitment: teamCommitment,
        teamExperience: teamExperience,
        candidateAvailability: candidate.availability ?? 'Flexible',
        candidateCommitment: candidate.commitment ?? 'Medium',
        candidateExperience: candidate.experience ?? 'Intermediate',
      );

      // Weighted final score
      final finalScore = (weights.skill * skillResult.score) +
          (weights.time * compatResult.timeScore) +
          (weights.commitment * compatResult.commitmentScore) +
          (weights.experience * compatResult.experienceScore);

      // Build explanation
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

    // 4. Sort by score (highest first)
    results.sort((a, b) => b.score.compareTo(a.score));

    return results;
  }

  /// Find mode (most frequent value) in a list.
  static String _mode(List<String> values) {
    if (values.isEmpty) return '';
    final freq = <String, int>{};
    for (final v in values) {
      freq[v] = (freq[v] ?? 0) + 1;
    }
    return freq.entries.reduce((a, b) => a.value >= b.value ? a : b).key;
  }
}

/// A scored recommendation for a single candidate.
class Recommendation {
  const Recommendation({
    required this.candidate,
    required this.score,
    required this.skillScore,
    required this.compatibilityScore,
    required this.explanation,
  });

  /// The candidate user.
  final AppUser candidate;

  /// Final weighted score in [0.0, 1.0].
  final double score;

  /// Score for skill gap filling only.
  final double skillScore;

  /// Score for time/commitment/experience compatibility only.
  final double compatibilityScore;

  /// Human-readable summary of why this score was given.
  final String explanation;

  /// Percentage display (e.g. "87%").
  String get percentLabel => '${(score * 100).round()}%';
}
