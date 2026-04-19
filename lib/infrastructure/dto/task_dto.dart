import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/task.dart';
import '../../domain/enums/task_status.dart';
import '../../domain/enums/task_priority.dart';
import '../../domain/enums/disclosure_level.dart';

class TaskDto {
  static Task fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return Task(
      id: doc.id,
      title: data['title'] as String,
      description: data['description'] as String? ?? '',
      projectId: data['projectId'] as String,
      ownerId: data['ownerId'] as String,
      status: TaskStatus.fromFirestore(data['status'] as String),
      priority: TaskPriority.fromFirestore(data['priority'] as String),
      disclosureLevel: DisclosureLevel.fromFirestore(
        data['disclosureLevel'] as String? ?? 'private',
      ),
      visibleToManagerIds: List<String>.from(
        data['visibleToManagerIds'] as List? ?? [],
      ),
      tags: List<String>.from(data['tags'] as List? ?? []),
      createdAt: (data['createdAt'] as Timestamp).toDate(),
      updatedAt: (data['updatedAt'] as Timestamp).toDate(),
      dueDate: data['dueDate'] != null
          ? (data['dueDate'] as Timestamp).toDate()
          : null,
      estimatedHours: (data['estimatedHours'] as num?)?.toDouble(),
      actualHours: (data['actualHours'] as num?)?.toDouble(),
      sourceMinutesId: data['sourceMinutesId'] as String?,
    );
  }

  static Map<String, dynamic> toFirestore(Task task) {
    return {
      'title': task.title,
      'description': task.description,
      'projectId': task.projectId,
      'ownerId': task.ownerId,
      'status': task.status.firestoreValue,
      'priority': task.priority.firestoreValue,
      'disclosureLevel': task.disclosureLevel.firestoreValue,
      'visibleToManagerIds': task.visibleToManagerIds,
      'tags': task.tags,
      'createdAt': Timestamp.fromDate(task.createdAt),
      'updatedAt': Timestamp.fromDate(task.updatedAt),
      'dueDate':
          task.dueDate != null ? Timestamp.fromDate(task.dueDate!) : null,
      'estimatedHours': task.estimatedHours,
      'actualHours': task.actualHours,
      'sourceMinutesId': task.sourceMinutesId,
    };
  }
}
