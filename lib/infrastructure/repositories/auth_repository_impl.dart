import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../../core/constants/firestore_paths.dart';
import '../../core/errors/app_exception.dart';
import '../../domain/entities/app_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../dto/app_user_dto.dart';

class AuthRepositoryImpl implements AuthRepository {
  AuthRepositoryImpl(this._auth, this._firestore);

  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  @override
  Stream<AppUser?> watchCurrentUser() {
    return _auth.authStateChanges().asyncMap((user) async {
      if (user == null) return null;
      return _getOrCreateUserDoc(user);
    });
  }

  Future<AppUser> _getOrCreateUserDoc(User firebaseUser) async {
    final ref = _firestore.doc(FirestorePaths.userDoc(firebaseUser.uid));
    final doc = await ref.get();
    if (doc.exists) return AppUserDto.fromFirestore(doc);

    final user = AppUser(
      id: firebaseUser.uid,
      displayName: firebaseUser.displayName ??
          firebaseUser.email?.split('@').first ??
          'ユーザー',
      email: firebaseUser.email ?? '',
      role: UserRole.member,
      teamId: 'default',
    );
    await ref.set(AppUserDto.toFirestore(user));
    return user;
  }

  @override
  Future<AppUser> signInWithEmail(String email, String password) async {
    try {
      final credential = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      return _getOrCreateUserDoc(credential.user!);
    } on FirebaseAuthException catch (e) {
      throw AuthException(_mapAuthError(e.code));
    }
  }

  @override
  Future<void> signOut() async {
    await _auth.signOut();
  }

  @override
  Future<AppUser> createUserWithEmail({
    required String email,
    required String password,
    required String displayName,
    required String teamId,
  }) async {
    try {
      final credential = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      final uid = credential.user!.uid;
      final user = AppUser(
        id: uid,
        displayName: displayName,
        email: email,
        role: UserRole.member,
        teamId: teamId,
      );
      await _firestore
          .doc(FirestorePaths.userDoc(uid))
          .set(AppUserDto.toFirestore(user));
      return user;
    } on FirebaseAuthException catch (e) {
      throw AuthException(_mapAuthError(e.code));
    }
  }

  @override
  Future<void> updateDisplayName(String displayName) async {
    final user = _auth.currentUser;
    if (user == null) throw AuthException('ログインが必要です');
    await _firestore.doc(FirestorePaths.userDoc(user.uid)).update({
      'displayName': displayName,
    });
  }

  String _mapAuthError(String code) {
    switch (code) {
      case 'user-not-found':
      case 'wrong-password':
      case 'invalid-credential':
        return 'メールアドレスまたはパスワードが正しくありません';
      case 'email-already-in-use':
        return 'このメールアドレスはすでに使用されています';
      case 'weak-password':
        return 'パスワードは6文字以上で設定してください';
      case 'network-request-failed':
        return 'ネットワークエラーが発生しました';
      default:
        return '認証エラーが発生しました ($code)';
    }
  }
}
