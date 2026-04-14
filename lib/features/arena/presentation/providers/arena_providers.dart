import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/hackathon_repository.dart';
import '../../domain/hackathon.dart';

final hackathonsByStatusProvider = StreamProvider.family<List<Hackathon>, String>((ref, status) {
  final repository = ref.watch(hackathonRepositoryProvider);
  return repository.watchHackathonsByStatus(status);
});
