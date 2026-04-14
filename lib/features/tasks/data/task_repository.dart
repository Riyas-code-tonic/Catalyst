import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/providers/firebase_providers.dart';
import '../domain/task.dart';

final taskRepositoryProvider = Provider<TaskRepository>((ref) {
  return TaskRepository(ref.watch(firestoreProvider));
});

class TaskRepository {
  TaskRepository(this._firestore);

  final FirebaseFirestore _firestore;

  Future<void> createTask(Task task) async {
    final docRef = _firestore
        .collection('teams')
        .doc(task.teamId)
        .collection('tasks')
        .doc(task.id);
    await docRef.set(task.toJson());
  }

  Future<void> updateTaskStatus(String teamId, String taskId, String newStatus) async {
    final docRef = _firestore
        .collection('teams')
        .doc(teamId)
        .collection('tasks')
        .doc(taskId);
    await docRef.update({'status': newStatus});
  }

  Future<void> updateTask(Task task) async {
    final docRef = _firestore
        .collection('teams')
        .doc(task.teamId)
        .collection('tasks')
        .doc(task.id);
    await docRef.update(task.toJson());
  }

  Future<void> deleteTask(String teamId, String taskId) async {
    final docRef = _firestore
        .collection('teams')
        .doc(teamId)
        .collection('tasks')
        .doc(taskId);
    await docRef.delete();
  }

  Stream<List<Task>> watchTasks(String teamId) {
    return _firestore
        .collection('teams')
        .doc(teamId)
        .collection('tasks')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
            .map((doc) => Task.fromJson(doc.data()))
            .toList());
  }
}
