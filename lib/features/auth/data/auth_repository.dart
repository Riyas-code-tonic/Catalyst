import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';

import '../../../core/providers/firebase_providers.dart';
import '../domain/app_user.dart';

class AuthRepository {
  AuthRepository(this._auth, this._firestore);

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  Future<void> signInWithGoogle() async {
    if (kIsWeb) {
      // Web: use Firebase Auth popup flow directly
      final provider = GoogleAuthProvider();
      provider.setCustomParameters({'prompt': 'select_account'});
      await _auth.signInWithPopup(provider);
      await _createUserDocIfAbsent(_auth.currentUser!);
    } else {
      // Mobile: use google_sign_in package
      final googleUser = await GoogleSignIn().signIn();
      if (googleUser == null) return; // user cancelled

      final googleAuth = await googleUser.authentication;
      final credential = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      final userCredential = await _auth.signInWithCredential(credential);
      await _createUserDocIfAbsent(userCredential.user!);
    }
  }

  Future<void> signInWithEmail(String email, String password) async {
    final credential = await _auth.signInWithEmailAndPassword(email: email, password: password);
    await _createUserDocIfAbsent(credential.user!);
  }

  Future<void> signUpWithEmail(String email, String password, String name) async {
    final credential = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
    await credential.user!.updateDisplayName(name);
    await _createUserDocIfAbsent(credential.user!);
  }

  Future<void> signOut() async {
    debugPrint('AuthRepository: Starting signOut sequence');
    // 1. Sign out from Firebase first to trigger UI changes immediately
    try {
      await _auth.signOut();
      debugPrint('AuthRepository: Firebase signOut successful');
    } catch (e) {
      debugPrint('AuthRepository: Firebase signOut failed: $e');
    }
    
    // 2. Clear Google session in the background
    try {
      debugPrint('AuthRepository: Clearing Google session');
      if (kIsWeb) {
        await GoogleSignIn().signOut().timeout(
          const Duration(seconds: 2),
          onTimeout: () {
            debugPrint('AuthRepository: Google signOut timed out (normal on some browsers)');
            return null;
          },
        );
      } else {
        await GoogleSignIn().signOut();
      }
      debugPrint('AuthRepository: Google session cleared');
    } catch (e) {
      debugPrint('AuthRepository: Google sign-out error: $e');
    }
    debugPrint('AuthRepository: signOut sequence completed');
  }

  Future<void> _createUserDocIfAbsent(User user) async {
    final doc = _firestore.collection('users').doc(user.uid);
    final snapshot = await doc.get();

    if (!snapshot.exists) {
      final appUser = AppUser(
        uid: user.uid,
        email: user.email ?? '',
        displayName: user.displayName,
        photoUrl: user.photoURL,
        isOnboarded: false,
        createdAt: DateTime.now(),
      );
      await doc.set(appUser.toJson());
    }
  }

  Future<AppUser?> fetchCurrentUser(String uid) async {
    final doc = await _firestore.collection('users').doc(uid).get();
    if (!doc.exists) return null;
    return AppUser.fromJson(doc.data()!);
  }

  /// Fetches all regular (non-admin) users.
  /// Admin accounts are filtered at the query level so they never appear
  /// in team suggestions, member lists, or any user-facing feature.
  Future<List<AppUser>> fetchAllUsers() async {
    final snapshot = await _firestore
        .collection('users')
        .where('isAdmin', isNotEqualTo: true)
        .get();
    return snapshot.docs.map((doc) => AppUser.fromJson(doc.data())).toList();
  }
}

// Riverpod provider
final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(
    ref.watch(firebaseAuthProvider),
    ref.watch(firestoreProvider),
  );
});