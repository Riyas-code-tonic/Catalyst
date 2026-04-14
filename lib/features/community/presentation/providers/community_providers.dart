import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/firebase_providers.dart';
import '../../data/message_repository.dart';
import '../../data/team_repository.dart';
import '../../domain/team.dart';
import '../../domain/team_member.dart';

/// Current user's teams (active + past).
final userTeamsProvider = FutureProvider<List<Team>>((ref) async {
  final authState = ref.watch(authStateProvider);
  final user = authState.value;
  if (user == null) return [];

  return ref.read(teamRepositoryProvider).fetchUserTeams(user.uid);
});

/// Discoverable teams (active, with open slots).
final discoverTeamsProvider = FutureProvider<List<Team>>((ref) async {
  return ref.read(teamRepositoryProvider).fetchDiscoverableTeams();
});

/// Single team by ID.
final teamProvider = FutureProvider.family<Team?, String>((ref, teamId) {
  return ref.read(teamRepositoryProvider).fetchTeam(teamId);
});

/// Real-time members of a team.
final teamMembersProvider =
    StreamProvider.family<List<TeamMember>, String>((ref, teamId) {
  return ref.read(teamRepositoryProvider).streamTeamMembers(teamId);
});

/// Member count for a team.
final teamMemberCountProvider =
    FutureProvider.family<int, String>((ref, teamId) {
  return ref.read(teamRepositoryProvider).getMemberCount(teamId);
});

/// Create team action notifier.
class CreateTeamNotifier extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<Team?> createTeam({
    required String name,
    String? description,
    List<String> roleSlots = const [],
    int maxSize = 5,
    String? hackathonId,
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
            roleSlots: roleSlots,
            maxSize: maxSize,
            hackathonId: hackathonId,
          );

      // Send system message
      await ref.read(messageRepositoryProvider).sendSystemMessage(
            teamId: team!.id,
            text: '${user.displayName ?? 'Someone'} created the team',
          );

      // Invalidate the user's teams list so it re-fetches
      ref.invalidate(userTeamsProvider);
    });

    return team;
  }
}

final createTeamNotifierProvider =
    AsyncNotifierProvider<CreateTeamNotifier, void>(CreateTeamNotifier.new);

/// Join team by code action notifier.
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
