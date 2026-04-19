import 'package:cloud_firestore/cloud_firestore.dart';
import '../../domain/entities/app_user.dart';

class AppUserDto {
  static AppUser fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>;
    return AppUser(
      id: doc.id,
      displayName: data['displayName'] as String,
      email: data['email'] as String,
      role: data['role'] == 'manager' ? UserRole.manager : UserRole.member,
      teamId: data['teamId'] as String? ?? '',
      managerId: data['managerId'] as String?,
    );
  }

  static Map<String, dynamic> toFirestore(AppUser user) {
    return {
      'displayName': user.displayName,
      'email': user.email,
      'role': user.role == UserRole.manager ? 'manager' : 'member',
      'teamId': user.teamId,
      'managerId': user.managerId,
    };
  }
}
