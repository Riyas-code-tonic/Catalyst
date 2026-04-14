class CompatibilityScorer {
  static const _timeMatrix = {
    'Weekends only': {
      'Weekends only': 1.0,
      'Evenings': 0.4,
      'Full-time': 0.7,
      'Flexible': 0.9,
    },
    'Evenings': {
      'Weekends only': 0.4,
      'Evenings': 1.0,
      'Full-time': 0.6,
      'Flexible': 0.9,
    },
    'Full-time': {
      'Weekends only': 0.7,
      'Evenings': 0.6,
      'Full-time': 1.0,
      'Flexible': 0.95,
    },
    'Flexible': {
      'Weekends only': 0.9,
      'Evenings': 0.9,
      'Full-time': 0.95,
      'Flexible': 1.0,
    },
  };

  static const _commitmentMatrix = {
    'Low': {
      'Low': 1.0,
      'Medium': 0.5,
      'High': 0.2,
    },
    'Medium': {
      'Low': 0.5,
      'Medium': 1.0,
      'High': 0.7,
    },
    'High': {
      'Low': 0.2,
      'Medium': 0.7,
      'High': 1.0,
    },
  };

  static const _experienceMatrix = {
    'Beginner': {
      'Beginner': 0.8,
      'Intermediate': 0.9,
      'Expert': 0.6,
    },
    'Intermediate': {
      'Beginner': 0.9,
      'Intermediate': 1.0,
      'Expert': 0.85,
    },
    'Expert': {
      'Beginner': 0.6,
      'Intermediate': 0.85,
      'Expert': 1.0,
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
