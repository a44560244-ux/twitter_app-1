import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:twitter_app/core/router/app_router.dart';
import 'package:twitter_app/feature/auth/cubit/auth_cubit.dart';
import 'package:twitter_app/feature/auth/cubit/auth_state.dart';

class AuthScreen extends StatelessWidget {
  const AuthScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AuthCubit(),
      child: Scaffold(
        body: BlocConsumer<AuthCubit, AuthState>(listener: (context, state) {
          if (state.status == AuthStatus.error) {
            ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                backgroundColor: Colors.red, content: Text(state.errorText)));
          } else if (state.status == AuthStatus.success) {
            Navigator.pushReplacementNamed(context, AppRouter.home);
          }
        }, builder: (context, state) {
          return Center(
            child: state.status == AuthStatus.loading
                ? CircularProgressIndicator()
                : TextButton(
                    onPressed: () {
                      context.read<AuthCubit>().signUpWithEmail(
                          password: "12345678", email: "Sardor@gmail.com");
                    },
                    child: Text('Sign up with Email link')),
          );
        }),
      ),
    );
  }
}