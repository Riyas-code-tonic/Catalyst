import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/firebase_providers.dart';
import '../../../auth/data/auth_repository.dart';
import '../../../auth/domain/app_user.dart';
import '../../data/message_repository.dart';
import '../../data/team_repository.dart';
import '../../domain/team.dart';
import '../../domain/team_member.dart';

final userTeamsProvider = FutureProvider<List<Team>>((ref) async {
  final authState = ref.watch(authStateProvider);
  final user = authState.value;
  if (user == null) return [];

  return ref.read(teamRepositoryProvider).fetchUserTeams(user.uid);
});


final userTeamsByUidProvider = FutureProvider.family<List<Team>, String>((ref, userId) {
  return ref.read(teamRepositoryProvider).fetchUserTeams(userId);
});


final discoverTeamsProvider = FutureProvider<List<Team>>((ref) async {
  return ref.read(teamRepositoryProvider).fetchDiscoverableTeams();
});


final teamProvider = StreamProvider.family<Team?, String>((ref, teamId) {
  return ref.read(teamRepositoryProvider).streamTeam(teamId);
});


final teamMembersProvider =
    StreamProvider.family<List<TeamMember>, String>((ref, teamId) {
  return ref.read(teamRepositoryProvider).streamTeamMembers(teamId);
});


final teamMemberCountProvider =
    FutureProvider.family<int, String>((ref, teamId) {
  return ref.read(teamRepositoryProvider).getMemberCount(teamId);
});


class CreateTeamNotifier extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<Team?> createTeam({
    required String name,
    String? description,
    String? teamIdea,
    String? hackathonId,
    Map<String, int> roleRequirements = const {},
    String commitment = 'moderate',
    String timePreference = 'day',
    String experiencePreference = 'intermediate',
  }) async {
    final user = ref.read(authStateProvider).value;
    if (user == null) throw Exception('Not authenticated');

    state = const AsyncLoading();

    Team? team;
    state = await AsyncValue.guard(() async {
      team = await ref.read(teamRepositoryProvider).createTeam(
            name: name,
            leaderId: user.uid,
            description: description,
            teamIdea: teamIdea,
            hackathonId: hackathonId,
            roleRequirements: roleRequirements,
            commitment: commitment,
            timePreference: timePreference,
            experiencePreference: experiencePreference,
          );

      await ref.read(messageRepositoryProvider).sendSystemMessage(
            teamId: team!.id,
            text: '${user.displayName ?? 'Someone'} created the team',
          );

      ref.invalidate(userTeamsProvider);
    });

    return team;
  }
}

final createTeamNotifierProvider =
    AsyncNotifierProvider<CreateTeamNotifier, void>(CreateTeamNotifier.new);

class JoinTeamNotifier extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<Team?> joinWithCode(String code) async {
    final user = ref.read(authStateProvider).value;
    if (user == null) throw Exception('Not authenticated');

    state = const AsyncLoading();

    Team? team;
    state = await AsyncValue.guard(() async {
      team = await ref.read(teamRepositoryProvider).joinTeamByCode(
            joinCode: code,
            userId: user.uid,
          );

      if (team == null) {
        throw Exception('No team found with that code');
      }

      // Send system message
      await ref.read(messageRepositoryProvider).sendSystemMessage(
            teamId: team!.id,
            text: '${user.displayName ?? 'Someone'} joined the team',
          );

      // Invalidate cache
      ref.invalidate(userTeamsProvider);
    });

    return team;
  }
}

final joinTeamNotifierProvider =
    AsyncNotifierProvider<JoinTeamNotifier, void>(JoinTeamNotifier.new);

final userByIdProvider =
    FutureProvider.family<AppUser?, String>((ref, uid) async {
  final repo = ref.read(authRepositoryProvider);
  return repo.fetchCurrentUser(uid);
});