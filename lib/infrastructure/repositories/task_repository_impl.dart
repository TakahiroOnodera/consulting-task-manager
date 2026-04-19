import 'package:cloud_firestore/cloud_firestore.dart';
import '../../core/constants/firestore_paths.dart';
import '../../domain/entities/task.dart';
import '../../domain/enums/disclosure_level.dart';
import '../../domain/repositories/task_repository.dart';
import '../dto/task_dto.dart';

class TaskRepositoryImpl implements TaskRepository {
  TaskRepositoryImpl(this._firestore);

  final FirebaseFirestore _firestore;

  CollectionReference get _tasks =>
      _firestore.collection(FirestorePaths.tasks);

  @override
  Stream<List<Task>> watchUserTasks(String userId) {
    return _tasks
        .where('ownerId', isEqualTo: userId)
        .snapshots()
        .map((snap) {
      final tasks = snap.docs.map(TaskDto.fromFirestore).toList();
      tasks.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
      return tasks;
    });
  }

  @override
  Stream<List<Task>> watchManagerVisibleTasks(String userId) {
    return _tasks
        .where('ownerId', isEqualTo: userId)
        .snapshots()
        .map((snap) {
      final tasks = snap.docs
          .map(TaskDto.fromFirestore)
          .where((t) => t.disclosureLevel.firestoreValue != 'private')
          .toList();
      tasks.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
      return tasks;
    });
  }

  @override
  Future<Task?> getTask(String taskId) async {
    final doc = await _tasks.doc(taskId).get();
    if (!doc.exists) return null;
    return TaskDto.fromFirestore(doc);
  }

  @override
  Future<String> createTask(Task task) async {
    final doc = await _tasks.add(TaskDto.toFirestore(task));
    return doc.id;
  }

  @override
  Future<void> updateTask(Task task) async {
    await _tasks.doc(task.id).update(TaskDto.toFirestore(task));
  }

  @override
  Future<void> deleteTask(String taskId) async {
    await _tasks.doc(taskId).delete();
  }

  @override
  Future<void> updateDisclosure(
    String taskId,
    DisclosureLevel level,
    List<String> visibleToManagerIds,
  ) async {
    await _tasks.doc(taskId).update({
      'disclosureLevel': level.firestoreValue,
      'visibleToManagerIds': visibleToManagerIds,
      'updatedAt': Timestamp.now(),
    });
  }
}
