class AuthState {
  final AuthStatus status;
  final String errorText;
  const AuthState({this.status = AuthStatus.initial, required this.errorText});

  AuthState copyWith({AuthStatus? status, String? errorText}) {
    return AuthState(
        status: status ?? this.status, errorText: errorText ?? this.errorText);
  }
}

enum AuthStatus { initial, loading, error, success }