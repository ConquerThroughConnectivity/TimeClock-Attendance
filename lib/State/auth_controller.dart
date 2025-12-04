import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:attendance/Services/firebase_auth_service.dart';

final authStateChangesProvider = StreamProvider<User?>((ref) {
  return ref.watch(firebaseAuthProvider).authStateChanges;
});

final authControllerProvider = StateNotifierProvider<AuthController, AsyncValue<User?>>((ref) {
  return AuthController(ref);
});

class AuthController extends StateNotifier<AsyncValue<User?>> {
  final Ref _ref;

  AuthController(this._ref) : super(const AsyncValue.loading()) {
    _ref.listen(authStateChangesProvider, (_, next) {
      state = next;
    });
  }


  Future<void> signInWithGoogle(BuildContext context, String url) async {
    try {
      state = const AsyncValue.loading();
      await _ref.read(firebaseAuthProvider).signInWithGoogle(context, url);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> signInWithFacebook(BuildContext context, String url) async {
    try {
      state = const AsyncValue.loading();
      await _ref.read(firebaseAuthProvider).signInWithFacebook(context, url);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> register({displayname, email, photourl, context}) async {
    try {
      state = const AsyncValue.loading();
      await _ref.read(firebaseAuthProvider).register(displayname:displayname , email: email, photourl: photourl, context: context,);
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }

  Future<void> signOut() async {
    try {
      state = const AsyncValue.loading();
      await _ref.read(firebaseAuthProvider).signOut();
    } catch (e, stack) {
      state = AsyncValue.error(e, stack);
    }
  }
}