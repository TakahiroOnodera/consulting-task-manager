import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../domain/entities/task.dart';
import '../../../domain/enums/task_status.dart';
import '../../../domain/enums/task_priority.dart';
import '../../../domain/repositories/task_repository.dart';
import '../../../infrastructure/firebase/firebase_providers.dart';
import '../../../infrastructure/repositories/task_repository_impl.dart';
import '../auth/auth_providers.dart';

// --- Repository ---

final taskRepositoryProvider = Provider<TaskRepository>((ref) {
  return TaskRepositoryImpl(ref.watch(firestoreProvider));
});

// --- Filter State ---

class TaskFilter {
  const TaskFilter({
    this.projectId,
    this.status,
    this.priority,
    this.showOnlyDisclosed = false,
  });

  final String? projectId;
  final TaskStatus? status;
  final TaskPriority? priority;
  final bool showOnlyDisclosed;

  TaskFilter copyWith({
    Object? projectId = _sentinel,
    Object? status = _sentinel,
    Object? priority = _sentinel,
    bool? showOnlyDisclosed,
  }) {
    return TaskFilter(
      projectId: projectId == _sentinel ? this.projectId : projectId as String?,
      status: status == _sentinel ? this.status : status as TaskStatus?,
      priority: priority == _sentinel ? this.priority : priority as TaskPriority?,
      showOnlyDisclosed: showOnlyDisclosed ?? this.showOnlyDisclosed,
    );
  }
}

const _sentinel = Object();

class TaskFilterNotifier extends Notifier<TaskFilter> {
  @override
  TaskFilter build() => const TaskFilter();

  void setProject(String? id) => state = state.copyWith(projectId: id);
  void setStatus(TaskStatus? s) => state = state.copyWith(status: s);
  void setPriority(TaskPriority? p) => state = state.copyWith(priority: p);
  void setShowOnlyDisclosed(bool v) =>
      state = state.copyWith(showOnlyDisclosed: v);
  void clearAll() => state = const TaskFilter();
}

final taskFilterProvider =
    NotifierProvider<TaskFilterNotifier, TaskFilter>(TaskFilterNotifier.new);

// --- Data Providers ---

final allTasksProvider = StreamProvider<List<Task>>((ref) {
  final user = ref.watch(currentUserProvider).valueOrNull;
  if (user == null) return const Stream.empty();
  return ref.watch(taskRepositoryProvider).watchUserTasks(user.id);
});

final filteredTasksProvider = Provider<AsyncValue<List<Task>>>((ref) {
  final allTasksAsync = ref.watch(allTasksProvider);
  final filter = ref.watch(taskFilterProvider);

  return allTasksAsync.whenData((tasks) {
    return tasks.where((t) {
      if (filter.projectId != null && t.projectId != filter.projectId) {
        return false;
      }
      if (filter.status != null && t.status != filter.status) return false;
      if (filter.priority != null && t.priority != filter.priority) return false;
      if (filter.showOnlyDisclosed &&
          t.disclosureLevel.firestoreValue == 'private') {
        return false;
      }
      return true;
    }).toList();
  });
});

final overdueTasksProvider = Provider<AsyncValue<List<Task>>>((ref) {
  final allTasksAsync = ref.watch(allTasksProvider);
  final now = DateTime.now();
  return allTasksAsync.whenData((tasks) => tasks
      .where((t) =>
          t.dueDate != null &&
          t.dueDate!.isBefore(now) &&
          t.status != TaskStatus.done)
      .toList());
});

// --- Task Form Notifier ---

class TaskFormNotifier extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<void> createTask(Task task) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(taskRepositoryProvider).createTask(task),
    );
  }

  Future<void> updateTask(Task task) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(taskRepositoryProvider).updateTask(task),
    );
  }

  Future<void> deleteTask(String taskId) async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(
      () => ref.read(taskRepositoryProvider).deleteTask(taskId),
    );
  }
}

final taskFormNotifierProvider =
    AsyncNotifierProvider<TaskFormNotifier, void>(TaskFormNotifier.new);
