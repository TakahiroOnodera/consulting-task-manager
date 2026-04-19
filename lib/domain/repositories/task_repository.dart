import '../entities/task.dart';
import '../enums/disclosure_level.dart';

abstract class TaskRepository {
  Stream<List<Task>> watchUserTasks(String userId);
  Stream<List<Task>> watchManagerVisibleTasks(String userId);
  Future<Task?> getTask(String taskId);
  Future<String> createTask(Task task);
  Future<void> updateTask(Task task);
  Future<void> deleteTask(String taskId);
  Future<void> updateDisclosure(
    String taskId,
    DisclosureLevel level,
    List<String> visibleToManagerIds,
  );
}
