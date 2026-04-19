import 'package:freezed_annotation/freezed_annotation.dart';

part 'project.freezed.dart';

enum ProjectStatus { active, closed }

@freezed
class Project with _$Project {
  const factory Project({
    required String id,
    required String name,
    required String clientName,
    required String ownerId,
    required List<String> memberIds,
    required ProjectStatus status,
    required DateTime createdAt,
  }) = _Project;
}
