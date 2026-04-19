import '../entities/app_user.dart';

abstract class AuthRepository {
  Stream<AppUser?> watchCurrentUser();
  Future<AppUser> signInWithEmail(String email, String password);
  Future<void> signOut();
  Future<AppUser> createUserWithEmail({
    required String email,
    required String password,
    required String displayName,
    required String teamId,
  });
  Future<void> updateDisplayName(String displayName);
}
