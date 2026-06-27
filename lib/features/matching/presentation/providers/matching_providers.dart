import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../auth/data/auth_repository.dart';
import '../../../profile/data/profile_repository.dart';
import '../../../community/presentation/providers/community_providers.dart';
import '../../algorithm/recommendation_engine.dart';
import '../../../auth/domain/app_user.dart';
import '../../../profile/domain/user_skill.dart';

// Assuming we fetch all users for the MVP matching
// In production, this would be a Cloud Function.
final allCandidatesProvider = FutureProvider.family<List<Recommendation>, String>((ref, teamId) async {
  final teamAsync = ref.watch(teamProvider(teamId));
  final team = teamAsync.value;
  if (team == null) return [];

  // 1. Fetch team members
  final membersDoc = await ref.read(teamMembersProvider(teamId).future);
  final memberUids = membersDoc.map((m) => m.userId).toList();

  final teamMembers = <AppUser>[];
  final teamMemberSkills = <UserSkill>[];

  for (final uid in memberUids) {
    final user = await ref.read(profileProvider(uid).future);
    if (user != null) teamMembers.add(user);

    final skills = await ref.read(userSkillsProvider(uid).future);
    teamMemberSkills.addAll(skills);
  }

  // 2. Fetch all other users to act as candidates (MVP approach)
  // We need an auth repository method to fetch all users, or use a workaround.
  // For the sake of the hackathon prototype, we can fetch all users from the user repository.
  final repository = ref.read(authRepositoryProvider);
  final allAppUsers = await repository.fetchAllUsers();

  // Filter out: already-members AND admin accounts (defence-in-depth on top of query-level filter)
  final candidates = allAppUsers
      .where((u) => !memberUids.contains(u.uid) && !u.isAdmin)
      .toList();
  final candidateSkillsMap = <String, List<UserSkill>>{};

  for (final candidate in candidates) {
    final skills = await ref.read(userSkillsProvider(candidate.uid).future);
    candidateSkillsMap[candidate.uid] = skills;
  }

  // 3. Run recommendation engine
  final recommendations = RecommendationEngine.recommend(
    team: team,
    teamMembers: teamMembers,
    teamMemberSkills: teamMemberSkills,
    candidates: candidates,
    candidateSkillsMap: candidateSkillsMap,
  );

  // 4. Filter for only "recommended" candidates
  // Stricter filtering: must fill a gap AND have a decent score (> 30%)
  return recommendations.where((r) => r.fillsAnyGap && r.score > 0.3).toList();
});
