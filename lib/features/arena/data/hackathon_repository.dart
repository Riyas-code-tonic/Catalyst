import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/firebase_providers.dart';
import '../domain/hackathon.dart';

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
            .map((doc) => Hackathon.fromJson(doc.data()))
            .toList());
  }

  Future<void> updateHackathonStatus(String id, String status) async {
    await _firestore.collection('hackathons').doc(id).update({'status': status});
  }

  Future<void> deleteHackathon(String id) async {
    await _firestore.collection('hackathons').doc(id).delete();
  }
}
