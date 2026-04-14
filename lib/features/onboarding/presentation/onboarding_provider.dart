import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../../core/providers/firebase_providers.dart';
import '../../../core/constants/firebase_paths.dart';
import '../../auth/presentation/providers/auth_provider.dart';
import '../domain/onboarding_form.dart';

// Tracks which step we're on (0–3)
class OnboardingStepNotifier extends Notifier<int> {
  @override
  int build() => 0;

  @override
  set state(int value) => super.state = value;
}

final onboardingStepProvider =
    NotifierProvider<OnboardingStepNotifier, int>(OnboardingStepNotifier.new);

// Holds the form data as user fills it out
class OnboardingFormNotifier extends Notifier<OnboardingForm> {
  @override
  OnboardingForm build() => const OnboardingForm();

  void update(OnboardingForm Function(OnboardingForm) cb) =>
      state = cb(state);
}

final onboardingFormProvider =
    NotifierProvider<OnboardingFormNotifier, OnboardingForm>(
        OnboardingFormNotifier.new);

// The submit action
class OnboardingNotifier extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<void> submit() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() => _writeToFirestore());
  }

  Future<void> _writeToFirestore() async {
    final firestore = ref.read(firestoreProvider);
    final authState = ref.read(authStateProvider);
    final firebaseUser = authState.value;

    if (firebaseUser == null) throw Exception('Not authenticated');

    final form = ref.read(onboardingFormProvider);
    final uid = firebaseUser.uid;
    const uuid = Uuid();

    // 1. Update users doc
    await firestore.collection(FirestorePaths.users).doc(uid).update({
      'displayName': form.displayName,
      'bio': form.bio,
      'gender': form.gender,
      'college': form.college,
      'github': form.github,
      'experience': form.experience,
      'availability': form.availability,
      'commitment': form.commitment,
      'isOnboarded': true, // ← this triggers the router redirect
    });

    // 2. Write skills as separate docs in user_skills collection
    final batch = firestore.batch();
    for (final skill in form.skills) {
      // Use deterministic ID to prevent duplicates (userId + skill name)
      final docId = '${uid}_${skill.skill.toLowerCase().replaceAll(' ', '_')}';
      final ref = firestore.collection(FirestorePaths.userSkills).doc(docId);
      
      batch.set(ref, {
        'id': docId,
        'userId': uid,
        'skill': skill.skill,
        'category': skill.category,
        'rating': skill.rating * 2.0,
      }, SetOptions(merge: true));
    }
    await batch.commit();

    // Invalidate currentUserProvider to trigger redirect
    ref.invalidate(currentUserProvider);
  }
}

final onboardingNotifierProvider =
    AsyncNotifierProvider<OnboardingNotifier, void>(OnboardingNotifier.new);