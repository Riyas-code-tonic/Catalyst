import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/providers/firebase_providers.dart';
import '../../auth/domain/app_user.dart';
import '../domain/user_skill.dart';

class ProfileRepository {
  ProfileRepository(this._firestore);

  final FirebaseFirestore _firestore;

  /// Fetch a user profile by UID.
  /// Returns null for admin accounts so they never surface in profile cards or member lists.
  Future<AppUser?> fetchUser(String uid) async {
    final doc = await _firestore.collection('users').doc(uid).get();
    if (!doc.exists) return null;
    final data = doc.data()!..['uid'] = doc.id;
    data['email'] ??= 'unknown@catalyst.com';
    final user = AppUser.fromJson(data);
    // Admin accounts must never be rendered in user-facing screens
    if (user.isAdmin) return null;
    return user;
  }

  /// Fetch all skills for a given user.
  Future<List<UserSkill>> fetchUserSkills(String userId) async {
    final snapshot = await _firestore
        .collection('user_skills')
        .where('userId', isEqualTo: userId)
        .get();

    return snapshot.docs.map((doc) {
      final data = doc.data();
      data['id'] = doc.id;
      data['userId'] ??= userId;
      data['skill'] ??= 'Unknown';
      data['category'] ??= 'Other';
      data['rating'] ??= 3;
      return UserSkill.fromJson(data);
    }).toList();
  }

  /// Add a new user skill
  Future<void> addUserSkill(UserSkill skill) async {
    // Use deterministic ID to prevent duplicates (userId + skill name)
    final docId = '${skill.userId}_${skill.skill.toLowerCase().replaceAll(' ', '_')}';
    final docRef = _firestore.collection('user_skills').doc(docId);
    
    final data = skill.toJson();
    data['id'] = docId;
    await docRef.set(data, SetOptions(merge: true));
  }

  /// Delete a user skill
  Future<void> deleteUserSkill(String skillId) async {
    await _firestore.collection('user_skills').doc(skillId).delete();
  }

  /// Update an existing user skill
  Future<void> updateUserSkill(String skillId, int rating) async {
    await _firestore.collection('user_skills').doc(skillId).update({
      'rating': rating,
    });
  }

  /// Update editable profile fields.
  Future<void> updateProfile({
    required String uid,
    String? displayName,
    String? photoUrl,
    String? bio,
    String? college,
    String? github,
    String? gender,
    String? rolePrimary,
    List<String>? tags,
    String? status,
    String? experience,
    String? availability,
    String? commitment,
    List<String>? activeQuests,
  }) async {
    final updates = <String, dynamic>{};
    if (displayName != null) updates['displayName'] = displayName;
    if (photoUrl != null) updates['photoUrl'] = photoUrl;
    if (bio != null) updates['bio'] = bio;
    if (college != null) updates['college'] = college;
    if (github != null) updates['github'] = github;
    if (gender != null) updates['gender'] = gender;
    if (rolePrimary != null) updates['rolePrimary'] = rolePrimary;
    if (tags != null) updates['tags'] = tags;
    if (status != null) updates['status'] = status;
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
