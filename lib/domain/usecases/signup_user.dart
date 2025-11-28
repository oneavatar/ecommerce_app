import 'package:ecommerce/domain/entities/auth_user.dart';
import 'package:ecommerce/domain/repositories/auth_repository.dart';

class SignupUser {
  final AuthRepository repository;

  SignupUser(this.repository);

  Future<AuthUser> call(String email, String password) {
    return repository.signup(email, password);
  }
}
