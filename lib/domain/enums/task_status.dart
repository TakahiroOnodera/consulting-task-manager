enum TaskStatus {
  todo,
  inProgress,
  done,
  blocked;

  String get label {
    switch (this) {
      case TaskStatus.todo:
        return '未着手';
      case TaskStatus.inProgress:
        return '進行中';
      case TaskStatus.done:
        return '完了';
      case TaskStatus.blocked:
        return 'ブロック中';
    }
  }

  String get firestoreValue {
    switch (this) {
      case TaskStatus.todo:
        return 'todo';
      case TaskStatus.inProgress:
        return 'in_progress';
      case TaskStatus.done:
        return 'done';
      case TaskStatus.blocked:
        return 'blocked';
    }
  }

  static TaskStatus fromFirestore(String value) {
    switch (value) {
      case 'todo':
        return TaskStatus.todo;
      case 'in_progress':
        return TaskStatus.inProgress;
      case 'done':
        return TaskStatus.done;
      case 'blocked':
        return TaskStatus.blocked;
      default:
        return TaskStatus.todo;
    }
  }
}
