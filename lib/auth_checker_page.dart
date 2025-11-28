import 'package:ecommerce/presentation/bloc/auth/auth_bloc.dart';
import 'package:ecommerce/presentation/bloc/auth/auth_state.dart';
import 'package:ecommerce/presentation/pages/home_page.dart';
import 'package:ecommerce/presentation/pages/login_pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthCheckerPage extends StatelessWidget {
  const AuthCheckerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        if (state is AuthAuthenticated) {
          return const HomePage();
        } else if (state is AuthLoading) {
          return const Center(child: CircularProgressIndicator());
        } else {
          return LoginPage();
        }
      },
    );
  }
}
