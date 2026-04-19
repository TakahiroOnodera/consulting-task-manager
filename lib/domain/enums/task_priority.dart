enum TaskPriority {
  low,
  medium,
  high,
  critical;

  String get label {
    switch (this) {
      case TaskPriority.low:
        return '低';
      case TaskPriority.medium:
        return '中';
      case TaskPriority.high:
        return '高';
      case TaskPriority.critical:
        return '緊急';
    }
  }

  String get firestoreValue => name;

  static TaskPriority fromFirestore(String value) {
    return TaskPriority.values.firstWhere(
      (e) => e.name == value,
      orElse: () => TaskPriority.medium,
    );
  }
}
