import 'package:attendance/Utilities/SharedPref.dart';
import 'package:attendance/Views/pages.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:crypto/crypto.dart';
import 'dart:convert';
import 'dart:math';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';

final firebaseAuthProvider = Provider<FirebaseAuthService>((ref) {
  return FirebaseAuthService();
});

class FirebaseAuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  // Get current user
  User? get currentUser => _auth.currentUser;

  // Stream of auth state changes
  Stream<User?> get authStateChanges => _auth.authStateChanges();

  // Sign in with Google
  final dio =
      Dio()
        ..options.connectTimeout = const Duration(minutes: 5)
        ..options.receiveTimeout = const Duration(minutes: 5)
        ..options.sendTimeout = const Duration(minutes: 5);

  Future<void> register({
    displayname,
    email,
    photourl,
    context,
    String? url,
  }) async {
    final prefs = await SharedPreferences.getInstance();
    final body = {
      'username': displayname,
      'email': email,
      'photo_url': photourl,
    };

    final dio =
        Dio()
          ..options.connectTimeout = const Duration(minutes: 5)
          ..options.receiveTimeout = const Duration(minutes: 5)
          ..options.sendTimeout = const Duration(minutes: 5);
    final response = await dio.post(
      url!,
      data: body,
      options: Options(
        headers: {'Content-Type': 'application/json'},
        validateStatus: (status) => true, // <-- prevents Dio from throwing
      ),
    );

    prefs.setString("id", response.data['user']['id']);
    prefs.setString("access_token", response.data['tokens']['access']);
    prefs.setBool("isLogin", true);
    Navigator.push(context, MaterialPageRoute(builder: (context) => Pages()));
  }

  Future<UserCredential?> signInWithGoogle(
    BuildContext context,
    String url,
  ) async {
    final GoogleSignIn _googleSignIn = GoogleSignIn(
      scopes: <String>[
        'email', // Request email access
        'profile', // Request profile access
      ],
    );

    try {
      final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
      if (googleUser == null) return null;
      final GoogleSignInAuthentication googleAuth =
          await googleUser.authentication;
      final credentials = GoogleAuthProvider.credential(
        accessToken: googleAuth.accessToken,
        idToken: googleAuth.idToken,
      );

      register(
        displayname: googleUser.displayName,
        email: googleUser.email,
        photourl: googleUser.photoUrl,
        context: context,
        url: url,
      );

      return await _auth.signInWithCredential(credentials);
    } catch (e) {
      print('Error signing in with Google: $e');
      rethrow;
    }
  }

  // Sign in with Facebook
  Future<UserCredential?> signInWithFacebook(
    BuildContext context,
    String url,
  ) async {
    try {
      // Trigger the Facebook sign-in flow
      final LoginResult result = await FacebookAuth.instance.login();

      if (result.status == LoginStatus.success) {
        // Create a credential from the access token
        final OAuthCredential credential = FacebookAuthProvider.credential(
          result.accessToken!.token,
        );
        final userData = await FacebookAuth.instance.getUserData();

        register(
          displayname: userData['name'],
          email: userData['email'],
          photourl: userData['picture']['data']['url'],
          context: context,
          url: url,
        );
        // print('Facebook User Data: $userData');

        // Sign in to Firebase with the Facebook Auth credential
        final userCredential = await _auth.signInWithCredential(credential);
        return userCredential;
      } else {
        print('Facebook login failed: ${result.status}');
        print('Facebook login message: ${result.message}');
        return null;
      }
    } catch (e) {
      print('Error signing in with Facebook: $e');
      rethrow;
    }
  }

  // Generate a random nonce string
  String _generateNonce([int length = 32]) {
    const charset =
        '0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._';
    final random = Random.secure();
    return List.generate(
      length,
      (_) => charset[random.nextInt(charset.length)],
    ).join();
  }

  // Returns the sha256 hash of [input] in hex notation.
  String _sha256ofString(String input) {
    final bytes = utf8.encode(input);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  // Sign in with Apple
  // Future<UserCredential?> signInWithApple() async {
  //   try {
  //     // To prevent replay attacks with the credential returned from Apple, we
  //     // include a nonce in the credential request. When signing in with
  //     // Firebase, the nonce in the id token returned by Apple, is expected to
  //     // match the sha256 hash of `rawNonce`.
  //     final rawNonce = _generateNonce();
  //     final nonce = _sha256ofString(rawNonce);

  //     // Request credential for the currently signed in Apple account.
  //     final appleCredential = await SignInWithApple.getAppleIDCredential(
  //       scopes: [
  //         AppleIDAuthorizationScopes.email,
  //         AppleIDAuthorizationScopes.fullName,
  //       ],
  //       nonce: nonce,
  //       webAuthenticationOptions: WebAuthenticationOptions(
  //         clientId: 'com.attendance.attendance',
  //         redirectUri: Uri.parse(
  //           'https://attendance-app.firebaseapp.com/__/auth/handler',
  //         ),
  //       ),
  //     );

  //     // Create an OAuthCredential from the credential returned by Apple.
  //     final oauthCredential = OAuthProvider(
  //       "apple.com",
  //     ).credential(idToken: appleCredential.identityToken, rawNonce: rawNonce);

  //     // Sign in to Firebase with the Apple OAuth credential.
  //     final userCredential = await _auth.signInWithCredential(oauthCredential);

  //     // Update the user's display name if this is their first sign in and
  //     // they've provided their name
  //     if (userCredential.additionalUserInfo?.isNewUser == true &&
  //         appleCredential.givenName != null) {
  //       await userCredential.user?.updateDisplayName(
  //         "${appleCredential.givenName} ${appleCredential.familyName}",
  //       );
  //     }

  //     return userCredential;
  //   } catch (e) {
  //     print('Error signing in with Apple: $e');
  //     rethrow;
  //   }
  // }

  // Sign out
  Future<void> signOut() async {
    try {
      await Future.wait([
        _auth.signOut(),
        _googleSignIn.signOut(),
        FacebookAuth.instance.logOut(),
      ]);
    } catch (e) {
      print('Error signing out: $e');
      rethrow;
    }
  }
}
