import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/firebase_providers.dart';

class AdminRepository {
  AdminRepository(this._firestore);
  final FirebaseFirestore _firestore;

  // ── Overview Statistics ──

  Future<int> getTotalUsers() async {
    // Exclude the admin account itself from the user count
    final snapshot = await _firestore
        .collection('users')
        .where('isAdmin', isNotEqualTo: true)
        .count()
        .get();
    return snapshot.count ?? 0;
  }

  Future<int> getTotalTeams() async {
    final snapshot = await _firestore.collection('teams').count().get();
    return snapshot.count ?? 0;
  }

  Future<int> getActiveHackathons() async {
    final snapshot = await _firestore.collection('hackathons')
        .where('status', isEqualTo: 'active')
        .count().get();
    return snapshot.count ?? 0;
  }

  Future<int> getOngoingTasks() async {
    final snapshot = await _firestore.collection('tasks')
        .where('status', isEqualTo: 'in-progress')
        .count().get();
    return snapshot.count ?? 0;
  }

  // ── Data Streams ──

  Stream<List<Map<String, dynamic>>> streamAllUsers() {
    return _firestore.collection('users')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snap) => snap.docs.map((doc) => doc.data()).toList());
  }

  Stream<List<Map<String, dynamic>>> streamAllTeams() {
    return _firestore.collection('teams')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snap) => snap.docs.map((doc) => doc.data()).toList());
  }
  Stream<List<Map<String, dynamic>>> streamAllHackathons() {
    return _firestore.collection('hackathons')
        .orderBy('startDate', descending: true)
        .snapshots()
        .map((snap) => snap.docs.map((doc) => doc.data()..['id'] = doc.id).toList());
  }

  Future<void> createHackathon({
    required String createdBy,
    required String title,
    required String description,
    required String status,
    String? organizerName,
    String mode = 'Online',
    DateTime? registrationStartDate,
    DateTime? registrationEndDate,
    DateTime? startDate,
    DateTime? endDate,
    int minTeamSize = 1,
    int maxTeamSize = 5,
    List<String> allowedRoles = const [],
    String? location,
    String? prizePool,
    String? difficulty,
    List<String> tags = const [],
    String? registrationLink,
    String? websiteLink,
    String? discordLink,
    String? bannerUrl,
    String? logoUrl,
  }) async {
    final docRef = _firestore.collection('hackathons').doc();
    await docRef.set({
      'id': docRef.id,
      'createdBy': createdBy,
      'title': title,
      'description': description,
      'status': status,
      'organizerName': organizerName,
      'mode': mode,
      'registrationStartDate': registrationStartDate?.toIso8601String(),
      'registrationEndDate': registrationEndDate?.toIso8601String(),
      'startDate': startDate?.toIso8601String(),
      'endDate': endDate?.toIso8601String(),
      'minTeamSize': minTeamSize,
      'maxTeamSize': maxTeamSize,
      'allowedRoles': allowedRoles,
      'location': location,
      'prizePool': prizePool,
      'difficulty': difficulty,
      'tags': tags,
      'registrationLink': registrationLink,
      'websiteLink': websiteLink,
      'discordLink': discordLink,
      'bannerUrl': bannerUrl,
      'logoUrl': logoUrl,
      'registeredTeamIds': [],
      'bounties': [],
      'rules': [],
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Future<void> updateHackathonStatus(String id, String status) async {
    await _firestore.collection('hackathons').doc(id).update({'status': status});
  }

  Future<void> deleteHackathon(String id) async {
    await _firestore.collection('hackathons').doc(id).delete();
  }
}

// ── Providers ──

final adminRepositoryProvider = Provider<AdminRepository>((ref) {
  return AdminRepository(ref.watch(firestoreProvider));
});

final totalUsersCountProvider = FutureProvider.autoDispose<int>((ref) {
  return ref.watch(adminRepositoryProvider).getTotalUsers();
});

final totalTeamsCountProvider = FutureProvider.autoDispose<int>((ref) {
  return ref.watch(adminRepositoryProvider).getTotalTeams();
});

final activeHackathonsCountProvider = FutureProvider.autoDispose<int>((ref) {
  return ref.watch(adminRepositoryProvider).getActiveHackathons();
});

final ongoingTasksCountProvider = FutureProvider.autoDispose<int>((ref) {
  return ref.watch(adminRepositoryProvider).getOngoingTasks();
});

final adminAllUsersProvider = StreamProvider.autoDispose<List<Map<String, dynamic>>>((ref) {
  return ref.watch(adminRepositoryProvider).streamAllUsers();
});

final adminAllTeamsProvider = StreamProvider.autoDispose<List<Map<String, dynamic>>>((ref) {
  return ref.watch(adminRepositoryProvider).streamAllTeams();
});

final adminAllHackathonsProvider = StreamProvider.autoDispose<List<Map<String, dynamic>>>((ref) {
  return ref.watch(adminRepositoryProvider).streamAllHackathons();
});
