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

  static const _roleKeywords = {
    'frontend': ['react', 'vue', 'angular', 'flutter', 'html', 'css', 'ui', 'ux', 'web', 'javascript', 'typescript', 'dart'],
    'backend': ['node', 'express', 'python', 'django', 'flask', 'go', 'golang', 'java', 'spring', 'sql', 'nosql', 'api', 'firebase', 'postgres', 'mongodb', 'aws', 'docker'],
    'mobile': ['flutter', 'swift', 'kotlin', 'react native', 'android', 'ios', 'mobile', 'dart'],
    'ml engineer': ['python', 'pytorch', 'tensorflow', 'keras', 'scikit', 'nlp', 'vision', 'transformer', 'data', 'analytics', 'ai', 'ml', 'machine learning'],
    'ui/ux designer': ['figma', 'adobe', 'pixel', 'design', 'vector', 'prototype', 'interface', 'experience', 'branding'],
    'devops': ['ci/cd', 'github actions', 'docker', 'kubernetes', 'jenkins', 'aws', 'azure', 'gcp', 'terraform', 'cloud', 'linux'],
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
    required Map<String, int> idealRoles,
    required Map<String, int> currentRoles,
    required List<UserSkill> candidateSkills,
  }) {
    if (candidateSkills.isEmpty) {
      return const SkillGapResult(score: 0, explanation: 'No skills listed');
    }

    double totalContribution = 0;
    double maxPossibleGap = 0;
    final gapsFilled = <String>[];

    // Narrow down specific role-based gaps
    final activeGaps = idealRoles.entries.where((e) => (e.value - (currentRoles[e.key] ?? 0)) > 0);

    if (activeGaps.isEmpty) {
      // If team has specified NO gaps yet, provide a general talent score
      final avgSkill = candidateSkills.map((s) => s.rating).reduce((a, b) => a + b) / (candidateSkills.length * 5.0);
      return SkillGapResult(
        score: avgSkill * 0.3, // "General talent" fallback
        explanation: 'Available to fill any upcoming role',
      );
    }

    String? bestRole;
    double highestContrib = -1.0;

    for (final entry in activeGaps) {
      final role = entry.key.toLowerCase();
      final ideal = entry.value.toDouble();
      final current = (currentRoles[entry.key] ?? 0).toDouble();
      
      final gap = ideal - current;
      maxPossibleGap += gap;

      // Find candidate's skills that match this role
      final relatedSkills = candidateSkills.where((s) {
        final category = s.category.toLowerCase();
        final skillName = s.skill.toLowerCase();
        
        // Direct match
        if (category.contains(role) || role.contains(category) || skillName.contains(role)) {
          return true;
        }
        
        // Keyword match
        final keywords = _roleKeywords[role];
        if (keywords != null) {
          return keywords.any((kw) => skillName.contains(kw) || category.contains(kw));
        }
        
        return false;
      });

      if (relatedSkills.isNotEmpty) {
        // Average top skills instead of just the max for a more balanced score
        final topRatings = relatedSkills.map((s) => s.rating).toList()..sort((a, b) => b.compareTo(a));
        
        // Calculate a Weighted Rating: give more weight to the primary skill
        double userSkillLevel = 0;
        if (topRatings.isNotEmpty) {
          userSkillLevel = topRatings[0] / 5.0; // Primary skill (0.0 - 1.0)
          if (topRatings.length > 1) {
            userSkillLevel += (topRatings[1] / 5.0) * 0.4; // Secondary skill bonus
            userSkillLevel /= 1.4; // Normalize
          }
        }
        
        final contribution = userSkillLevel > gap ? gap : userSkillLevel;
        
        totalContribution += contribution;
        if (contribution > 0.25) {
          gapsFilled.add(entry.key);
          if (contribution > highestContrib) {
            highestContrib = contribution;
            bestRole = entry.key;
          }
        }
      }
    }

    final normalized = maxPossibleGap > 0
        ? (totalContribution / maxPossibleGap).clamp(0.0, 1.0)
        : 0.0;

    final explanationParts = <String>[];
    for (final role in gapsFilled) {
      explanationParts.add('✔ You fill $role gap');
    }
    if (explanationParts.isEmpty && normalized > 0) {
      explanationParts.add('✔ Contributes to team skill depth');
    }
    if (explanationParts.isEmpty) {
      explanationParts.add('No critical gaps filled');
    }

    return SkillGapResult(
      score: normalized,
      explanation: explanationParts.join('. '),
      bestFitRole: bestRole,
      fillsAnyGap: gapsFilled.isNotEmpty,
    );
  }
}


class SkillGapResult {
  const SkillGapResult({
    required this.score, 
    required this.explanation,
    this.bestFitRole,
    this.fillsAnyGap = false,
  });

  final double score;
  final String explanation;
  final String? bestFitRole;
  final bool fillsAnyGap;
}
