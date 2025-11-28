import 'package:ecommerce/domain/entities/auth_user.dart';
import 'package:ecommerce/domain/repositories/auth_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuth firebaseAuth;

  AuthRepositoryImpl(this.firebaseAuth);

  @override
  Future<AuthUser> signup(String email, String password) async {
    final user = await firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    return AuthUser(uid: user.user!.uid, email: user.user!.email!);
  }

  @override
  Future<AuthUser> login(String email, String password) async {
    final user = await firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    return AuthUser(uid: user.user!.uid, email: user.user!.email!);
  }

  @override
  Future<void> logout() async {
    await firebaseAuth.signOut();
  }

  @override
  Stream<AuthUser?> userChanges() {
    return firebaseAuth.authStateChanges().map(
      (user) {
        if (user == null) return null;
        return AuthUser(uid: user.uid, email: user.email!);
      },
    );
  }
}
