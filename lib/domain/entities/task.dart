import 'package:freezed_annotation/freezed_annotation.dart';
import '../enums/task_status.dart';
import '../enums/task_priority.dart';
import '../enums/disclosure_level.dart';

part 'task.freezed.dart';

@freezed
class Task with _$Task {
  const factory Task({
    required String id,
    required String title,
    required String description,
    required String projectId,
    required String ownerId,
    required TaskStatus status,
    required TaskPriority priority,
    required DisclosureLevel disclosureLevel,
    required List<String> visibleToManagerIds,
    required List<String> tags,
    required DateTime createdAt,
    required DateTime updatedAt,
    DateTime? dueDate,
    double? estimatedHours,
    double? actualHours,
    String? sourceMinutesId,
  }) = _Task;
}
