import '../../auth/domain/app_user.dart';
import '../../profile/domain/user_skill.dart';
import '../../community/domain/team.dart';
import 'skill_gap_matcher.dart';
import 'compatibility_scorer.dart';

class RecommendationWeights {
  const RecommendationWeights({
    this.skill = 0.5,
    this.time = 0.2,
    this.commitment = 0.2,
    this.experience = 0.1,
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

    // ignore: unused_local_variable — scaffolding for future skill-coverage scoring
    final coverage = SkillGapMatcher.teamCoverage(teamMemberSkills);

    final teamAvailability = _mode(
        teamMembers.map((m) => m.availability ?? 'day').toList());
    final teamCommitment =
        _mode(teamMembers.map((m) => m.commitment ?? 'moderate').toList());
    final teamExperience = _mode(
        teamMembers.map((m) => m.experience ?? 'intermediate').toList());

    final results = <Recommendation>[];

    for (final candidate in candidates) {
      // Guard: skip admin accounts at the algorithm level (triple defence)
      if (candidate.isAdmin) continue;

      final skills = candidateSkillsMap[candidate.uid] ?? [];

      // 1. Onboarding check — no skills or not onboarded = 0% score
      if (!candidate.isOnboarded || skills.isEmpty) {
        results.add(Recommendation(
          candidate: candidate,
          score: 0.0,
          skillScore: 0.0,
          compatibilityScore: 0.0,
          explanation: 'User has not completed onboarding or listed any skills.',
        ));
        continue;
      }

      // 2. Skill gap score
      final skillResult = SkillGapMatcher.score(
        idealRoles: team.roleRequirements,
        currentRoles: team.currentComposition,
        candidateSkills: skills,
      );

      // 3. Compatibility score
      final compatResult = CompatibilityScorer.score(
        teamAvailability: teamAvailability.isEmpty ? 'day' : teamAvailability,
        teamCommitment: teamCommitment.isEmpty ? 'moderate' : teamCommitment,
        teamExperience: teamExperience.isEmpty ? 'intermediate' : teamExperience,
        candidateAvailability: candidate.availability ?? 'day',
        candidateCommitment: candidate.commitment ?? 'moderate',
        candidateExperience: candidate.experience ?? 'intermediate',
      );

      final finalScore = (weights.skill * skillResult.score) +
          (weights.time * compatResult.timeScore) +
          (weights.commitment * compatResult.commitmentScore) +
          (weights.experience * compatResult.experienceScore);

      final explanation = [
        skillResult.explanation,
        '✔ Time compatibility: ${compatResult.timeScore.toStringAsFixed(1)}',
        '✔ Commitment compatibility: ${compatResult.commitmentScore.toStringAsFixed(1)}',
        '✔ Experience compatibility: ${compatResult.experienceScore.toStringAsFixed(1)}',
      ].join('\n');

      results.add(Recommendation(
        candidate: candidate,
        score: finalScore.clamp(0.0, 1.0),
        skillScore: skillResult.score,
        compatibilityScore: compatResult.combined,
        explanation: explanation,
        bestRole: skillResult.bestFitRole,
        fillsAnyGap: skillResult.fillsAnyGap,
      ));
    }

    results.sort((a, b) => b.score.compareTo(a.score));

    return results;
  }

  static Recommendation scoreSingle({
    required Team team,
    required AppUser candidate,
    required List<UserSkill> candidateSkills,
    List<AppUser>? teamMembers,
    List<UserSkill>? teamMemberSkills,
    RecommendationWeights weights = defaultWeights,
  }) {
    // Determine context preferences: 
    // Either from actual member modes OR from team-stored targets
    String teamAvailability = team.timePreference; 
    String teamCommitment = team.commitment;
    String teamExperience = team.experiencePreference;

    if (teamMembers != null && teamMembers.isNotEmpty) {
      teamAvailability = _mode(teamMembers.map((m) => m.availability ?? 'day').toList());
      teamCommitment = _mode(teamMembers.map((m) => m.commitment ?? 'moderate').toList());
      teamExperience = _mode(teamMembers.map((m) => m.experience ?? 'intermediate').toList());
    }

    if (!candidate.isOnboarded || candidateSkills.isEmpty) {
      return Recommendation(
        candidate: candidate,
        score: 0.0,
        skillScore: 0.0,
        compatibilityScore: 0.0,
        explanation: 'User has not completed onboarding or listed any skills.',
      );
    }

    // 2. Skill gap score
    final skillResult = SkillGapMatcher.score(
      idealRoles: team.roleRequirements,
      currentRoles: team.currentComposition,
      candidateSkills: candidateSkills,
    );

    // 3. Compatibility score
    final compatResult = CompatibilityScorer.score(
      teamAvailability: teamAvailability,
      teamCommitment: teamCommitment,
      teamExperience: teamExperience,
      candidateAvailability: candidate.availability ?? 'day',
      candidateCommitment: candidate.commitment ?? 'moderate',
      candidateExperience: candidate.experience ?? 'intermediate',
    );

    final finalScore = (weights.skill * skillResult.score) +
        (weights.time * compatResult.timeScore) +
        (weights.commitment * compatResult.commitmentScore) +
        (weights.experience * compatResult.experienceScore);

    final explanation = [
      skillResult.explanation,
      '✔ Time compatibility: ${compatResult.timeScore.toStringAsFixed(1)}',
      '✔ Commitment compatibility: ${compatResult.commitmentScore.toStringAsFixed(1)}',
      '✔ Experience compatibility: ${compatResult.experienceScore.toStringAsFixed(1)}',
    ].join('\n');

    return Recommendation(
      candidate: candidate,
      score: finalScore.clamp(0.0, 1.0),
      skillScore: skillResult.score,
      compatibilityScore: compatResult.combined,
      explanation: explanation,
      bestRole: skillResult.bestFitRole,
      fillsAnyGap: skillResult.fillsAnyGap,
    );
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
    this.bestRole,
    this.fillsAnyGap = false,
  });

  final AppUser candidate;
  final double score;
  final double skillScore;
  final double compatibilityScore;
  final String explanation;
  final String? bestRole;
  final bool fillsAnyGap;

  String get percentLabel => '${(score * 100).round()}%';
}