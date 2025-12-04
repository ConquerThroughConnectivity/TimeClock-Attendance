import 'dart:async';
import 'package:animate_do/animate_do.dart';
import 'package:attendance/Controllers/time_clock.dart';
import 'package:attendance/State/auth_controller.dart';
import 'package:attendance/Views/Auth/View/Signup.dart';
import 'package:attendance/widgets/popup.dart';
import 'package:attendance/widgets/socialbuttons.dart';
import 'package:dio/dio.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class PasswordVisibilityNotifier extends StateNotifier<bool> {
  PasswordVisibilityNotifier() : super(true); // default: password is obscured
  void toggle() => state = !state;
}

/// Riverpod provider for password visibility
final passwordVisibilityProvider =
    StateNotifierProvider<PasswordVisibilityNotifier, bool>(
      (ref) => PasswordVisibilityNotifier(),
    );

final loadingProvider = StateProvider<bool>((ref) => false);

class Auth extends ConsumerStatefulWidget {
  const Auth({super.key});
  @override
  ConsumerState<Auth> createState() => _AuthState();
}

class _AuthState extends ConsumerState<Auth> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _emailController;
  late final TextEditingController _passwordController;

  @override
  void initState() {
    super.initState();
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    // Validate the form. If not valid, do nothing.
    if (!_formKey.currentState!.validate()) {
      return;
    }

    ref.read(loadingProvider.notifier).state = true;
    try {
      await ref.read(
        userLoginProvider(
          _emailController.text,
          _passwordController.text,
          context,
        ).future,
      );
    } catch (e) {
      if (mounted) {
        showInvalidCredentialsPopup(context, "Invalid Credentials");
      }
    } finally {
      if (mounted) {
        ref.read(loadingProvider.notifier).state = false;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final isObscured = ref.watch(passwordVisibilityProvider);
    final authState = ref.watch(authControllerProvider);

    // Handle authentication state changes
    ref.listen<AsyncValue<User?>>(authControllerProvider, (_, state) {
      state.whenData((user) {
        if (user != null) {
          // User is signed in, navigate to home
          Navigator.pushReplacementNamed(context, '/home');
        }
      });
    });

    return Scaffold(
      body: Align(
        alignment: Alignment.topCenter,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 30),
              Center(
                child: Text(
                  "Login",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: Colors.blueGrey,
                  ),
                ),
              ).fadeInUp(from: 100),
              const SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Don't have an account?",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(width: 10),
                  InkWell(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => const SignUp()),
                      );
                    },
                    child: const Text(
                      "Sign up",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: Colors.blueAccent,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 50),
              Container(
                width: width < 500 ? width * 0.9 : 400,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  // color: Colors.white,
                  // borderRadius: BorderRadius.circular(24),
                  // boxShadow: const [
                  //   BoxShadow(
                  //     color: Colors.black12,
                  //     blurRadius: 12,
                  //     offset: Offset(0, 6),
                  //   ),
                  // ],
                ),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      TextFormField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your email';
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.email),
                          labelText: 'Email',
                          fillColor: Colors.white30,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                        ),
                      ).fadeInUp(from: 90),
                      const SizedBox(height: 30),
                      TextFormField(
                        controller: _passwordController,
                        obscureText: isObscured,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter your password';
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          prefixIcon: const Icon(Icons.lock),
                          labelText: 'Password',
                          fillColor: Colors.white30,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(16),
                          ),
                          suffixIcon: IconButton(
                            icon: Icon(
                              isObscured
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                            ),
                            onPressed: () {
                              ref
                                  .read(passwordVisibilityProvider.notifier)
                                  .toggle();
                            },
                          ),
                        ),
                      ).fadeInUp(from: 50),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: width < 500 ? width * 0.9 : 400,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: AbsorbPointer(
                    absorbing: ref.watch(loadingProvider),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          vertical: 20,
                          horizontal: 30,
                        ),
                        backgroundColor: const Color.fromRGBO(112, 92, 232, 1),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      onPressed: _login,
                      child:
                          ref.watch(loadingProvider) || authState.isLoading
                              ? const SizedBox(
                                height: 24,
                                width: 24,
                                child: CircularProgressIndicator(
                                  valueColor: AlwaysStoppedAnimation<Color>(
                                    Colors.white,
                                  ),
                                  strokeWidth: 2,
                                ),
                              )
                              : const Text(
                                "Login",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                    ),
                  ),
                ),
              ).fadeInUp(from: 100),
              const SizedBox(height: 30),
              const Divider(
                indent: 30,
                endIndent: 30,
                thickness: 0.5,
                color: Colors.blueGrey,
              ),
              const SizedBox(height: 12),
              const Text(
                // This should probably be "Or sign in with"
                'Or sign in with',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.black),
              ),
              SizedBox(height: 50),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SocialButton(
                    icon: FontAwesomeIcons.google,
                    onPressed: () async {
                      try {
                        ref.read(loadingProvider.notifier).state = true;
                        await ref
                            .read(authControllerProvider.notifier)
                            .signInWithGoogle(context, 'https://timeclock-attendance.onrender.com/registerwithGoogle');
                      } catch (e) {
                        if (mounted) {
                          showInvalidCredentialsPopup(
                            context,
                            "Google Sign-In failed",
                          );
                        }
                      } finally {
                        if (mounted) {
                          ref.read(loadingProvider.notifier).state = false;
                        }
                      }
                    },
                  ),
                  SocialButton(
                    icon: FontAwesomeIcons.facebookF,
                    color: Colors.blue,
                    onPressed: () async {
                      try {
                        ref.read(loadingProvider.notifier).state = true;
                        await ref
                            .read(authControllerProvider.notifier)
                            .signInWithFacebook(context,'https://timeclock-attendance.onrender.com/registerwithFacebook');
                      } catch (e) {
                        if (mounted) {
                          showInvalidCredentialsPopup(
                            context,
                            "Facebook Sign-In failed",
                          );
                        }
                      } finally {
                        if (mounted) {
                          ref.read(loadingProvider.notifier).state = false;
                        }
                      }
                    },
                  ),

                ],
              ),
              const SizedBox(height: 100),
              const Text(
                'By signing in, you agree to the Attendance',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: Colors.black,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    "Terms of use ",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: Colors.blueAccent,
                    ),
                  ),
                  const Text(
                    "and",
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(width: 5),
                  InkWell(
                    onTap: () {},
                    child: const Text(
                      "Privacy Policy",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                        color: Colors.blueAccent,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
