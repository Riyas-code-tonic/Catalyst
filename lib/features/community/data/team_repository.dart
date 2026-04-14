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
    String? hackathonId,
    List<String> roleSlots = const [],
    int maxSize = 5,
  }) async {
    final teamId = const Uuid().v4();
    final joinCode = _generateJoinCode();

    final team = Team(
      id: teamId,
      name: name,
      description: description,
      joinCode: joinCode,
      leaderId: leaderId,
      hackathonId: hackathonId,
      status: 'active',
      roleSlots: roleSlots,
      maxSize: maxSize,
      createdAt: DateTime.now(),
    );

    // Write the team document
    await _teamsRef.doc(teamId).set(team.toJson());

    // Add the leader as first member
    final memberId = const Uuid().v4();
    final leader = TeamMember(
      id: memberId,
      teamId: teamId,
      userId: leaderId,
      role: 'Leader',
      joinedAt: DateTime.now(),
    );
    await _membersRef.doc(memberId).set(leader.toJson());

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

    if (currentMembers.size >= team.maxSize) {
      throw Exception('Team is full (${team.maxSize} members max)');
    }

    // Add the new member
    final memberId = const Uuid().v4();
    final newMember = TeamMember(
      id: memberId,
      teamId: team.id,
      userId: userId,
      role: role,
      joinedAt: DateTime.now(),
    );
    await _membersRef.doc(memberId).set(newMember.toJson());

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

    return teamDocs.docs.map((d) => Team.fromJson(d.data())).toList();
  }

  /// Fetch a single team by ID.
  Future<Team?> fetchTeam(String teamId) async {
    final doc = await _teamsRef.doc(teamId).get();
    if (!doc.exists) return null;
    return Team.fromJson(doc.data()!);
  }

  /// Stream members of a team (real-time).
  Stream<List<TeamMember>> streamTeamMembers(String teamId) {
    return _membersRef
        .where('teamId', isEqualTo: teamId)
        .snapshots()
        .map((snap) =>
            snap.docs.map((d) => TeamMember.fromJson(d.data())).toList());
  }

  /// Fetch all active teams that have open role slots (for Discover tab).
  Future<List<Team>> fetchDiscoverableTeams() async {
    final snapshot = await _teamsRef
        .where('status', isEqualTo: 'active')
        .orderBy('createdAt', descending: true)
        .limit(50)
        .get();

    return snapshot.docs.map((d) => Team.fromJson(d.data())).toList();
  }

  /// Update team details (leader-only at UI layer).
  Future<void> updateTeam({
    required String teamId,
    String? name,
    String? description,
    List<String>? roleSlots,
    int? maxSize,
    String? status,
  }) async {
    final updates = <String, dynamic>{};
    if (name != null) updates['name'] = name;
    if (description != null) updates['description'] = description;
    if (roleSlots != null) updates['roleSlots'] = roleSlots;
    if (maxSize != null) updates['maxSize'] = maxSize;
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
      await snapshot.docs.first.reference.delete();
    }
  }

  /// Get the member count for a team.
  Future<int> getMemberCount(String teamId) async {
    final snapshot = await _membersRef
        .where('teamId', isEqualTo: teamId)
        .get();
    return snapshot.size;
  }
}

// ── Riverpod Providers ────────────────────────────────────────────

final teamRepositoryProvider = Provider<TeamRepository>((ref) {
  return TeamRepository(ref.watch(firestoreProvider));
});
