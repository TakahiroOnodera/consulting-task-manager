import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:uuid/uuid.dart';
import '../../core/constants/firestore_paths.dart';
import '../../domain/entities/dashboard_token.dart';
import '../../domain/entities/task.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../dto/task_dto.dart';

class DashboardRepositoryImpl implements DashboardRepository {
  DashboardRepositoryImpl(this._firestore);

  final FirebaseFirestore _firestore;

  @override
  Future<String> generateToken(String ownerId) async {
    final tokenId = const Uuid().v4();
    await _firestore.doc(FirestorePaths.tokenDoc(tokenId)).set({
      'ownerId': ownerId,
      'createdAt': Timestamp.now(),
    });
    return tokenId;
  }

  @override
  Future<DashboardToken?> getToken(String tokenId) async {
    final doc =
        await _firestore.doc(FirestorePaths.tokenDoc(tokenId)).get();
    if (!doc.exists) return null;
    final data = doc.data() as Map<String, dynamic>;
    return DashboardToken(
      id: doc.id,
      ownerId: data['ownerId'] as String,
      createdAt: (data['createdAt'] as Timestamp).toDate(),
    );
  }

  @override
  Stream<List<Task>> watchDashboardTasks(String ownerId) {
    return _firestore
        .collection(FirestorePaths.tasks)
        .where('ownerId', isEqualTo: ownerId)
        .where('disclosureLevel', whereIn: ['manager_visible', 'public'])
        .snapshots()
        .map((snap) {
      final tasks = snap.docs.map(TaskDto.fromFirestore).toList();
      tasks.sort((a, b) => b.updatedAt.compareTo(a.updatedAt));
      return tasks;
    });
  }
}
