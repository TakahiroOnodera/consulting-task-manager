class FirestorePaths {
  static const users = 'users';
  static const projects = 'projects';
  static const tasks = 'tasks';
  static const weeklyReports = 'weekly_reports';
  static const minutes = 'minutes';
  static const dashboardTokens = 'dashboard_tokens';

  static String userDoc(String userId) => '$users/$userId';
  static String taskDoc(String taskId) => '$tasks/$taskId';
  static String projectDoc(String projectId) => '$projects/$projectId';
  static String reportDoc(String reportId) => '$weeklyReports/$reportId';
  static String tokenDoc(String tokenId) => '$dashboardTokens/$tokenId';
}
