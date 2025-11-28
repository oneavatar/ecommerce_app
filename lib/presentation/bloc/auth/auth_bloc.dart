import 'package:ecommerce/core/service_locator.dart';
import 'package:ecommerce/domain/usecases/login_user.dart';
import 'package:ecommerce/domain/usecases/logout_user.dart';
import 'package:ecommerce/domain/usecases/signup_user.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'auth_event.dart';
import 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final SignupUser signupUser = getIt<SignupUser>();
  final LoginUser loginUser = getIt<LoginUser>();
  final LogoutUser logoutUser = getIt<LogoutUser>();

  AuthBloc() : super(AuthInitial()) {
    // Signup
    on<SignupEvent>((event, emit) async {
      emit(AuthLoading());
      try {
        final user = await signupUser(event.email, event.password);
        emit(AuthAuthenticated(user));
      } catch (e) {
        emit(AuthError(e.toString()));
      }
    });

    // Login
    on<LoginEvent>((event, emit) async {
      emit(AuthLoading());
      try {
        final user = await loginUser(event.email, event.password);
        emit(AuthAuthenticated(user));
      } catch (e) {
        emit(AuthError(e.toString()));
      }
    });

    // Logout
    on<LogoutEvent>((event, emit) async {
      emit(AuthLoading());
      await logoutUser();
      emit(AuthLoggedOut());
    });
  }
}
