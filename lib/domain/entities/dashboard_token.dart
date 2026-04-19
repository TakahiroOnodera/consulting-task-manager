class DashboardToken {
  const DashboardToken({
    required this.id,
    required this.ownerId,
    required this.createdAt,
  });

  final String id;
  final String ownerId;
  final DateTime createdAt;
}
