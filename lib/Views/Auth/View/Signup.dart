import 'package:animate_do/animate_do.dart';
import 'package:attendance/Controllers/time_clock.dart';
import 'package:attendance/Views/Auth/View/Auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final TextEditingController _emailController = TextEditingController();

final TextEditingController _fullnameController = TextEditingController();
final TextEditingController _usernameController = TextEditingController();
final TextEditingController _passwordController = TextEditingController();
final TextEditingController _jobtitleController = TextEditingController();
final TextEditingController _bioController = TextEditingController();
final loadingProvider = StateProvider<bool>((ref) => false);

class SignUp extends ConsumerWidget {
  const SignUp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      bottomNavigationBar: Padding(
        padding: EdgeInsetsGeometry.all(20),
        child:
            AbsorbPointer(
              absorbing: ref.watch(loadingProvider),
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    vertical: 20,
                    horizontal: 30,
                  ),
                  backgroundColor: Color.fromRGBO(112, 92, 232, 1.2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                onPressed: () async {
                  ref.read(loadingProvider.notifier).state = true;
                  try {
                    await ref.read(
                      registerProvider(
                        _usernameController.text,
                        _emailController.text,
                        _passwordController.text,
                        DateTime.now().toString(),
                        _fullnameController.text,
                        _jobtitleController.text,
                        _bioController.text,
                        context,
                      ).future,
                    );
                  } finally {
                    _usernameController.clear();
                    _emailController.clear();
                    _passwordController.clear();
                    _fullnameController.clear();
                    _jobtitleController.clear();
                    _bioController.clear();
                    ref.read(loadingProvider.notifier).state = false;
                  }
                },
                child:
                    ref.watch(loadingProvider)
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
                          "Signup",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
              ).fadeInUpBig(),
            ),
      ),
      appBar: AppBar(
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => Auth()),
            );
          },
        ),
        title: Text("Sign Up"),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          spacing: 35,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Stack(
              children: [
                CircleAvatar(radius: 60, backgroundColor: Colors.grey[200]),
                // Upload icon overlay
                Positioned(
                  bottom: 0,
                  right: 0,
                  child: GestureDetector(
                    child: Container(
                      padding: const EdgeInsets.all(6),
                      decoration: const BoxDecoration(
                        color: Colors.blue,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.camera_alt,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ],
            ).fadeInUpBig(from: 140),
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.email),
                labelText: 'Email',
                fillColor: Colors.white30,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ).fadeInUp(from: 130),
            TextField(
              controller: _fullnameController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.face),
                labelText: 'Fullname',
                fillColor: Colors.white30,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ).fadeInUp(from: 120),
            TextField(
              controller: _usernameController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.face_6_outlined),
                labelText: 'Username',
                fillColor: Colors.white30,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ).fadeInUp(from: 110),
            TextField(
              controller: _passwordController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.password_rounded),
                labelText: 'Password',
                fillColor: Colors.white30,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ).fadeInUp(from: 100),
            TextField(
              controller: _jobtitleController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.title),
                labelText: 'Job Title',
                fillColor: Colors.white30,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ).fadeInUp(from: 90),
            TextField(
              maxLines: 5, // multiline
              maxLength: 150, //
              controller: _bioController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.description),
                labelText: 'Bio',
                fillColor: Colors.white30,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ).fadeInUp(from: 80),
          ],
        ),
      ),
    );
  }
}
