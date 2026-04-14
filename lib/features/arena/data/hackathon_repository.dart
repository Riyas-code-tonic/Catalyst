import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/providers/firebase_providers.dart';
import '../domain/hackathon.dart';
import '../domain/hackathon_registration.dart';

final hackathonRepositoryProvider = Provider<HackathonRepository>((ref) {
  return HackathonRepository(ref.watch(firestoreProvider));
});

class HackathonRepository {
  HackathonRepository(this._firestore);

  final FirebaseFirestore _firestore;

  Future<void> createHackathon(Hackathon hackathon) async {
    final docRef = _firestore.collection('hackathons').doc(hackathon.id);
    await docRef.set(hackathon.toJson());
  }

  Stream<List<Hackathon>> watchHackathonsByStatus(String status) {
    return _firestore
        .collection('hackathons')
        .where('status', isEqualTo: status)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Hackathon.fromJson(doc.data()..['id'] = doc.id))
            .toList());
  }

  Future<void> updateHackathonStatus(String id, String status) async {
    await _firestore.collection('hackathons').doc(id).update({'status': status});
  }

  Future<void> deleteHackathon(String id) async {
    await _firestore.collection('hackathons').doc(id).delete();
  }

  Future<void> registerTeam({
    required String hackathonId,
    required String teamId,
    required String userId,
  }) async {
    final regId = const Uuid().v4();
    final registration = HackathonRegistration(
      id: regId,
      hackathonId: hackathonId,
      teamId: teamId,
      userId: userId,
      registeredAt: DateTime.now(),
    );
    await _firestore
        .collection('hackathon_registrations')
        .doc('${hackathonId}_$teamId')
        .set(registration.toJson());

    // Update hackathon doc with team ID
    await _firestore.collection('hackathons').doc(hackathonId).update({
      'registeredTeamIds': FieldValue.arrayUnion([teamId]),
    });
  }

  /// Check if a team is already registered for a hackathon.
  Future<bool> isTeamRegistered({
    required String hackathonId,
    required String teamId,
  }) async {
    final doc = await _firestore
        .collection('hackathon_registrations')
        .doc('${hackathonId}_$teamId')
        .get();
    return doc.exists;
  }
}
