import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';

final authStateProvider = StateNotifierProvider<AuthStateNotifier, AuthState>((ref) {
  return AuthStateNotifier();
});

class AuthState {
  final bool isAuthenticated;
  final GoogleSignInAccount? user;
  final String? error;

  AuthState({
    this.isAuthenticated = false,
    this.user,
    this.error,
  });

  AuthState copyWith({
    bool? isAuthenticated,
    GoogleSignInAccount? user,
    String? error,
  }) {
    return AuthState(
      isAuthenticated: isAuthenticated ?? this.isAuthenticated,
      user: user ?? this.user,
      error: error ?? this.error,
    );
  }
}

class AuthStateNotifier extends StateNotifier<AuthState> {
  AuthStateNotifier() : super(AuthState());

  void setAuthenticated(GoogleSignInAccount user) {
    state = AuthState(
      isAuthenticated: true,
      user: user,
      error: null,
    );
  }

  void setUnauthenticated([String? error]) {
    state = AuthState(
      isAuthenticated: false,
      user: null,
      error: error,
    );
  }
}