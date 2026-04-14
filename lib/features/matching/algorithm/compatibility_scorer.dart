class CompatibilityScorer {
  static const _timeMatrix = {
    'morning': {
      'morning': 1.0,
      'day': 0.7,
      'night': 0.4,
    },
    'day': {
      'morning': 0.7,
      'day': 1.0,
      'night': 0.7,
    },
    'night': {
      'morning': 0.4,
      'day': 0.7,
      'night': 1.0,
    },
  };

  static const _commitmentMatrix = {
    'low': {
      'low': 1.0,
      'moderate': 0.6,
      'hardcore': 0.3,
    },
    'moderate': {
      'low': 0.6,
      'moderate': 1.0,
      'hardcore': 0.8,
    },
    'hardcore': {
      'low': 0.3,
      'moderate': 0.8,
      'hardcore': 1.0,
    },
  };

  static const _experienceMatrix = {
    'beginner': {
      'beginner': 1.0,
      'intermediate': 0.7,
      'advanced': 0.3,
    },
    'intermediate': {
      'beginner': 0.7,
      'intermediate': 1.0,
      'advanced': 0.8,
    },
    'advanced': {
      'beginner': 0.3,
      'intermediate': 0.8,
      'advanced': 1.0,
    },
  };

  static CompatibilityResult score({
    required String teamAvailability,
    required String teamCommitment,
    required String teamExperience,
    required String candidateAvailability,
    required String candidateCommitment,
    required String candidateExperience,
  }) {
    final timeScore =
        _timeMatrix[teamAvailability]?[candidateAvailability] ?? 0.5;
    final commitmentScore =
        _commitmentMatrix[teamCommitment]?[candidateCommitment] ?? 0.5;
    final experienceScore =
        _experienceMatrix[teamExperience]?[candidateExperience] ?? 0.5;

    final explanations = <String>[];

    if (timeScore >= 0.9) {
      explanations.add('Great time match');
    } else if (timeScore < 0.5) {
      explanations.add('Schedule conflict');
    }

    if (commitmentScore >= 0.9) {
      explanations.add('Same commitment level');
    } else if (commitmentScore < 0.5) {
      explanations.add('Commitment mismatch');
    }

    if (experienceScore >= 0.9) {
      explanations.add('Experience aligns well');
    } else if (experienceScore < 0.7) {
      explanations.add('Experience gap (mentoring opportunity)');
    }

    return CompatibilityResult(
      timeScore: timeScore,
      commitmentScore: commitmentScore,
      experienceScore: experienceScore,
      explanation: explanations.isEmpty
          ? 'Reasonable compatibility'
          : explanations.join('. '),
    );
  }
}

class CompatibilityResult {
  const CompatibilityResult({
    required this.timeScore,
    required this.commitmentScore,
    required this.experienceScore,
    required this.explanation,
  });

  final double timeScore;
  final double commitmentScore;
  final double experienceScore;
  final String explanation;

  double get combined =>
      timeScore * 0.5 + commitmentScore * 0.35 + experienceScore * 0.15;
}
