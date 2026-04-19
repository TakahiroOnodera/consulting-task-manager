import '../entities/project.dart';

abstract class ProjectRepository {
  Stream<List<Project>> watchUserProjects(String userId);
  Future<Project?> getProject(String projectId);
  Future<String> createProject(Project project);
  Future<void> updateProject(Project project);
}
