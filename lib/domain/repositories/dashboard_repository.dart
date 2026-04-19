import '../entities/dashboard_token.dart';
import '../entities/task.dart';

abstract class DashboardRepository {
  Future<String> generateToken(String ownerId);
  Future<DashboardToken?> getToken(String tokenId);
  Stream<List<Task>> watchDashboardTasks(String ownerId);
}
