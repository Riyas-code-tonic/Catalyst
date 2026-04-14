import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/firebase_providers.dart';
import '../../auth/domain/app_user.dart';
import '../domain/user_skill.dart';

class ProfileRepository {
  ProfileRepository(this._firestore);

  final FirebaseFirestore _firestore;

  /// Fetch a user profile by UID.
  Future<AppUser?> fetchUser(String uid) async {
    final doc = await _firestore.collection('users').doc(uid).get();
    if (!doc.exists) return null;
    return AppUser.fromJson(doc.data()!);
  }

  /// Fetch all skills for a given user.
  Future<List<UserSkill>> fetchUserSkills(String userId) async {
    final snapshot = await _firestore
        .collection('user_skills')
        .where('userId', isEqualTo: userId)
        .get();

    return snapshot.docs
        .map((doc) => UserSkill.fromJson(doc.data()..['id'] = doc.id))
        .toList();
  }

  /// Add a new user skill
  Future<void> addUserSkill(UserSkill skill) async {
    final docRef = _firestore.collection('user_skills').doc();
    final data = skill.toJson();
    data['id'] = docRef.id;
    await docRef.set(data);
  }

  /// Delete a user skill
  Future<void> deleteUserSkill(String skillId) async {
    await _firestore.collection('user_skills').doc(skillId).delete();
  }

  /// Update editable profile fields.
  Future<void> updateProfile({
    required String uid,
    String? displayName,
    String? bio,
    String? college,
    String? github,
    String? experience,
    String? availability,
    String? commitment,
    List<String>? activeQuests,
  }) async {
    final updates = <String, dynamic>{};
    if (displayName != null) updates['displayName'] = displayName;
    if (bio != null) updates['bio'] = bio;
    if (college != null) updates['college'] = college;
    if (github != null) updates['github'] = github;
    if (experience != null) updates['experience'] = experience;
    if (availability != null) updates['availability'] = availability;
    if (commitment != null) updates['commitment'] = commitment;
    if (activeQuests != null) updates['activeQuests'] = activeQuests;

    if (updates.isNotEmpty) {
      await _firestore.collection('users').doc(uid).update(updates);
    }
  }

  /// Count how many teams a user is part of.
  Future<int> countUserTeams(String userId) async {
    final snapshot = await _firestore
        .collection('team_members')
        .where('userId', isEqualTo: userId)
        .get();
    return snapshot.size;
  }

  /// Count how many hackathon registrations a user has.
  Future<int> countUserHackathons(String userId) async {
    final snapshot = await _firestore
        .collection('hackathon_registrations')
        .where('userId', isEqualTo: userId)
        .get();
    return snapshot.size;
  }
}

// ── Riverpod Providers ────────────────────────────────────────────

final profileRepositoryProvider = Provider<ProfileRepository>((ref) {
  return ProfileRepository(ref.watch(firestoreProvider));
});

/// Fetch a user's profile by UID. Use as a family provider.
final profileProvider = FutureProvider.family<AppUser?, String>((ref, uid) {
  return ref.read(profileRepositoryProvider).fetchUser(uid);
});

/// Fetch a user's skills. Use as a family provider.
final userSkillsProvider =
    FutureProvider.family<List<UserSkill>, String>((ref, userId) {
  return ref.read(profileRepositoryProvider).fetchUserSkills(userId);
});

/// Fetch team count for a user.
final userTeamCountProvider =
    FutureProvider.family<int, String>((ref, userId) {
  return ref.read(profileRepositoryProvider).countUserTeams(userId);
});

/// Fetch hackathon count for a user.
final userHackathonCountProvider =
    FutureProvider.family<int, String>((ref, userId) {
  return ref.read(profileRepositoryProvider).countUserHackathons(userId);
});
