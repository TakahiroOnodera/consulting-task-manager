import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../domain/entities/dashboard_token.dart';
import '../../../domain/entities/task.dart';
import '../../../domain/repositories/dashboard_repository.dart';
import '../../../infrastructure/firebase/firebase_providers.dart';
import '../../../infrastructure/repositories/dashboard_repository_impl.dart';

final dashboardRepositoryProvider = Provider<DashboardRepository>((ref) {
  return DashboardRepositoryImpl(ref.watch(firestoreProvider));
});

final dashboardTokenProvider =
    FutureProvider.family<DashboardToken?, String>((ref, tokenId) {
  return ref.watch(dashboardRepositoryProvider).getToken(tokenId);
});

final dashboardTasksProvider =
    StreamProvider.family<List<Task>, String>((ref, ownerId) {
  return ref.watch(dashboardRepositoryProvider).watchDashboardTasks(ownerId);
});

class ShareUrlNotifier extends AsyncNotifier<void> {
  @override
  Future<void> build() async {}

  Future<String> generateShareUrl(String ownerId) async {
    final tokenId =
        await ref.read(dashboardRepositoryProvider).generateToken(ownerId);
    final base = Uri.base.toString().split('#').first;
    final url = '${base}#/dashboard/$tokenId';
    await Clipboard.setData(ClipboardData(text: url));
    return url;
  }
}

final shareUrlNotifierProvider =
    AsyncNotifierProvider<ShareUrlNotifier, void>(ShareUrlNotifier.new);
