import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../core/providers/firebase_providers.dart';
import '../domain/team.dart';
import '../domain/team_member.dart';

class TeamRepository {
  TeamRepository(this._firestore);

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _teamsRef =>
      _firestore.collection('teams');

  CollectionReference<Map<String, dynamic>> get _membersRef =>
      _firestore.collection('team_members');

  // ── Join Code Generation ────────────────────────────────────────

  /// Generates a 6-character alphanumeric join code.
  String _generateJoinCode() {
    const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789'; // no I/O/0/1 for clarity
    final rng = Random.secure();
    return List.generate(6, (_) => chars[rng.nextInt(chars.length)]).join();
  }

  // ── Team CRUD ───────────────────────────────────────────────────

  /// Create a new team and add the creator as the leader.
  Future<Team> createTeam({
    required String name,
    required String leaderId,
    String? description,
    String? teamIdea,
    String? hackathonId,
    Map<String, int> roleRequirements = const {},
    String commitment = 'moderate',
    String timePreference = 'day',
    String experiencePreference = 'intermediate',
  }) async {
    final teamId = const Uuid().v4();
    final joinCode = _generateJoinCode();

    // Initialize currentComposition with 0 for all required roles
    final currentComposition = <String, int>{};
    for (var role in roleRequirements.keys) {
      currentComposition[role] = 0;
    }

    final team = Team(
      id: teamId,
      name: name,
      description: description,
      teamIdea: teamIdea,
      joinCode: joinCode,
      leaderId: leaderId,
      createdBy: leaderId,
      hackathonId: hackathonId,
      status: 'active',
      roleRequirements: roleRequirements,
      currentComposition: currentComposition,
      commitment: commitment,
      timePreference: timePreference,
      experiencePreference: experiencePreference,
      createdAt: DateTime.now(),
    );

    // Write the team document
    await _teamsRef.doc(teamId).set(team.toJson());

    // Add the leader as first member
    final memberDocId = '${leaderId}_$teamId';
    final leader = TeamMember(
      id: memberDocId,
      teamId: teamId,
      userId: leaderId,
      role: 'leader',
      joinedAt: DateTime.now(),
    );
    await _membersRef.doc(memberDocId).set(leader.toJson());

    return team;
  }

  /// Join a team using a code. Returns the team on success, null if not found.
  Future<Team?> joinTeamByCode({
    required String joinCode,
    required String userId,
    String role = 'Member',
  }) async {
    // Look up the team by join code
    final snapshot = await _teamsRef
        .where('joinCode', isEqualTo: joinCode.toUpperCase().trim())
        .limit(1)
        .get();

    if (snapshot.docs.isEmpty) return null;

    final teamDoc = snapshot.docs.first;
    final team = Team.fromJson(teamDoc.data());

    // Check if user is already a member
    final existingMember = await _membersRef
        .where('teamId', isEqualTo: team.id)
        .where('userId', isEqualTo: userId)
        .limit(1)
        .get();

    if (existingMember.docs.isNotEmpty) return team; // already a member

    // Check team capacity
    final currentMembers = await _membersRef
        .where('teamId', isEqualTo: team.id)
        .get();

    final totalSlots = team.roleRequirements.values.fold(0, (a, b) => a + b) + 1;
    if (currentMembers.size >= totalSlots) {
      throw Exception('Team is full ($totalSlots members max)');
    }

    // Add the new member
    final memberDocId = '${userId}_${team.id}';
    final newMember = TeamMember(
      id: memberDocId,
      teamId: team.id,
      userId: userId,
      role: role,
      joinedAt: DateTime.now(),
    );
    await _membersRef.doc(memberDocId).set(newMember.toJson());

    // Update team composition if the role matches a requirement (case-insensitive)
    final normalizedRole = role.toLowerCase();
    final normalizedRequirements = team.roleRequirements.map((k, v) => MapEntry(k.toLowerCase(), v));
    
    if (normalizedRequirements.containsKey(normalizedRole)) {
      final updatedComposition = Map<String, int>.from(team.currentComposition);
      // Find the original key to preserve the case in currentComposition if we want, 
      // but actually it's better to just normalize everything in the state.
      final actualKey = team.roleRequirements.keys.firstWhere(
        (k) => k.toLowerCase() == normalizedRole,
        orElse: () => role,
      );
      
      updatedComposition[actualKey] = (updatedComposition[actualKey] ?? 0) + 1;
      await _teamsRef.doc(team.id).update({
        'currentComposition': updatedComposition,
      });
    }

    return team;
  }

  /// Fetch all teams for a user (via team_members join table).
  Future<List<Team>> fetchUserTeams(String userId) async {
    final memberDocs = await _membersRef
        .where('userId', isEqualTo: userId)
        .get();

    if (memberDocs.docs.isEmpty) return [];

    final teamIds = memberDocs.docs
        .map((d) => d.data()['teamId'] as String)
        .toSet()
        .toList();

    // Firestore 'whereIn' supports max 30 items — sufficient for hackathon use
    final teamDocs = await _teamsRef
        .where(FieldPath.documentId, whereIn: teamIds)
        .get();

    return teamDocs.docs.map((d) {
      final data = d.data();
      data['id'] = d.id;
      data['name'] ??= 'Unknown Team';
      data['joinCode'] ??= '000000';
      data['leaderId'] ??= 'unknown';
      data['createdBy'] ??= 'unknown';
      data['status'] ??= 'active';
      return Team.fromJson(data);
    }).toList();
  }

  /// Fetch a single team by ID.
  Future<Team?> fetchTeam(String teamId) async {
    final doc = await _teamsRef.doc(teamId).get();
    if (!doc.exists) return null;
    final data = doc.data()!..['id'] = doc.id;
    data['name'] ??= 'Unknown Team';
    data['joinCode'] ??= '000000';
    data['leaderId'] ??= 'unknown';
    data['createdBy'] ??= 'unknown';
    data['status'] ??= 'active';
    return Team.fromJson(data);
  }

  Stream<Team?> streamTeam(String teamId) {
    return _teamsRef.doc(teamId).snapshots().map((doc) {
      if (!doc.exists) return null;
      final data = doc.data()!..['id'] = doc.id;
      data['name'] ??= 'Unknown Team';
      data['joinCode'] ??= '000000';
      data['leaderId'] ??= 'unknown';
      data['createdBy'] ??= 'unknown';
      data['status'] ??= 'active';
      return Team.fromJson(data);
    });
  }

  /// Stream members of a team (real-time).
  Stream<List<TeamMember>> streamTeamMembers(String teamId) {
    return _membersRef
        .where('teamId', isEqualTo: teamId)
        .snapshots()
        .map((snap) =>
            snap.docs.map((d) => TeamMember.fromJson(d.data()..['id'] = d.id)).toList());
  }

  /// Fetch all active teams that have open role slots (for Discover tab).
  Future<List<Team>> fetchDiscoverableTeams() async {
    final snapshot = await _teamsRef
        .where('status', isEqualTo: 'active')
        .get();

    final teams = snapshot.docs.map((d) {
      final data = d.data();
      data['id'] = d.id;
      data['name'] ??= 'Unknown Team';
      data['joinCode'] ??= '000000';
      data['leaderId'] ??= 'unknown';
      data['createdBy'] ??= 'unknown';
      data['status'] ??= 'active';
      return Team.fromJson(data);
    }).toList();
    // Sort in memory to avoid "failed-precondition" index errors during prototype phase
    teams.sort((a, b) => (b.createdAt ?? DateTime.now()).compareTo(a.createdAt ?? DateTime.now()));
    return teams;
  }

  /// Update team details (leader-only at UI layer).
  Future<void> updateTeam({
    required String teamId,
    String? name,
    String? description,
    String? teamIdea,
    String? commitment,
    String? timePreference,
    String? experiencePreference,
    Map<String, int>? roleRequirements,
    Map<String, int>? idealTeamComposition,
    Map<String, int>? rolePriorities,
    Map<String, int>? currentComposition,
    String? status,
  }) async {
    final updates = <String, dynamic>{};
    if (name != null) updates['name'] = name;
    if (description != null) updates['description'] = description;
    if (teamIdea != null) updates['teamIdea'] = teamIdea;
    if (commitment != null) updates['commitment'] = commitment;
    if (timePreference != null) updates['timePreference'] = timePreference;
    if (experiencePreference != null) updates['experiencePreference'] = experiencePreference;
    if (roleRequirements != null) updates['roleRequirements'] = roleRequirements;
    if (idealTeamComposition != null) updates['idealTeamComposition'] = idealTeamComposition;
    if (rolePriorities != null) updates['rolePriorities'] = rolePriorities;
    if (currentComposition != null) updates['currentComposition'] = currentComposition;
    if (status != null) updates['status'] = status;

    if (updates.isNotEmpty) {
      await _teamsRef.doc(teamId).update(updates);
    }
  }

  /// Remove a member from a team (or self-leave).
  Future<void> leaveTeam({
    required String teamId,
    required String userId,
  }) async {
    final snapshot = await _membersRef
        .where('teamId', isEqualTo: teamId)
        .where('userId', isEqualTo: userId)
        .limit(1)
        .get();

    if (snapshot.docs.isNotEmpty) {
      final role = snapshot.docs.first.data()['role'] as String?;
      await snapshot.docs.first.reference.delete();
      
      // Update team composition
      if (role != null) {
        final teamDoc = await _teamsRef.doc(teamId).get();
        if (teamDoc.exists) {
          final team = Team.fromJson(teamDoc.data()!);
          final normalizedRole = role.toLowerCase();
          
          // Find the key in currentComposition that matches (case-insensitive)
          final actualKey = team.currentComposition.keys.firstWhere(
            (k) => k.toLowerCase() == normalizedRole,
            orElse: () => "",
          );

          if (actualKey.isNotEmpty) {
            final updatedComposition = Map<String, int>.from(team.currentComposition);
            updatedComposition[actualKey] = max(0, (updatedComposition[actualKey] ?? 1) - 1);
            await _teamsRef.doc(teamId).update({
              'currentComposition': updatedComposition,
            });
          }
        }
      }
    }
  }

  /// Get the member count for a team.
  Future<int> getMemberCount(String teamId) async {
    final snapshot = await _membersRef
        .where('teamId', isEqualTo: teamId)
        .get();
    return snapshot.size;
  }

  /// Regenerate the team's join code.
  Future<void> regenerateJoinCode(String teamId) async {
    final newCode = _generateJoinCode();
    await _teamsRef.doc(teamId).update({'joinCode': newCode});
  }

  /// Disband the team by setting status to 'disbanded'.
  Future<void> disbandTeam(String teamId) async {
    await _teamsRef.doc(teamId).update({'status': 'disbanded'});
  }
}

// ── Riverpod Providers ────────────────────────────────────────────

final teamRepositoryProvider = Provider<TeamRepository>((ref) {
  return TeamRepository(ref.watch(firestoreProvider));
});
