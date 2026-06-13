import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:twitter_app/core/utils/color_print.dart';
import 'package:twitter_app/feature/auth/cubit/auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthState(errorText: ""));

  Future<void> signUpWithEmail(
      {required String email, required String password}) async {
    emit(state.copyWith(status: AuthStatus.loading));
    try {
      await FirebaseAuth.instance
          .createUserWithEmailAndPassword(email: email, password: password);
      "Email keldi auth da sign up".printSuccess();
      emit(state.copyWith(status: AuthStatus.success));
    } on FirebaseAuthException catch (e, stack) {
      "Error keldi auth da sign up ${e.message} $stack".printError();
      emit(state.copyWith(
          status: AuthStatus.error,
          errorText: e.message ?? 'Error keldi auth da sign up'));
    }
  }

  Future<void> signUpPasswordLess({required String email}) async {
    emit(state.copyWith(status: AuthStatus.loading));
    try {
      await FirebaseAuth.instance.sendSignInLinkToEmail(
        email: email,
        actionCodeSettings: ActionCodeSettings(
          url: 'https://twitter-app-7461d.firebaseapp.com',
          handleCodeInApp: true,
          androidPackageName: 'com.example.twitterApp',
          androidInstallApp: true,
        ),
      );
      "Email keldi auth da sign up".printSuccess();
      emit(state.copyWith(status: AuthStatus.success));
    } on FirebaseAuthException catch (e, stack) {
      "Error keldi auth da sign up ${e.message} $stack".printError();
      emit(state.copyWith(
          status: AuthStatus.error,
          errorText: e.message ?? 'Error keldi auth da sign up'));
    }
  }
}