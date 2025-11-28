import 'package:ecommerce/domain/entities/auth_user.dart';

abstract class AuthRepository {
  Future<AuthUser> signup(String email, String password);
  Future<AuthUser> login(String email, String password);
  Future<void> logout();
  Stream<AuthUser?> userChanges();
}
