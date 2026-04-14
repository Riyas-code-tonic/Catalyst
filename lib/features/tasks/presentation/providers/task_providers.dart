import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../data/task_repository.dart';
import '../../domain/task.dart';

final tasksStreamProvider = StreamProvider.family<List<Task>, String>((ref, teamId) {
  final repository = ref.watch(taskRepositoryProvider);
  return repository.watchTasks(teamId);
});
