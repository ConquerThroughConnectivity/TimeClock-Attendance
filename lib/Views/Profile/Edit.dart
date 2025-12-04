import 'package:attendance/Controllers/pages.dart';
import 'package:attendance/Controllers/time_clock.dart';
import 'package:attendance/Utilities/SharedPref.dart';
import 'package:attendance/Views/pages.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:simple_neon/simple_neon.dart';


class Edit extends ConsumerStatefulWidget {
  final String name;
  final String bio;
  final String job_title;
  final String email;

  const Edit({
    required this.name,
    required this.bio,
    required this.job_title,
    required this.email,
    super.key,
  });

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _EditState();
}

class _EditState extends ConsumerState<Edit> {
  late final TextEditingController job_title;
  late final TextEditingController bio;
  late final TextEditingController name;
  late final TextEditingController email;
  final loadingProvider = StateProvider<bool>((ref) => false);

  @override
  void initState() {
    super.initState();
    job_title = TextEditingController(text: widget.job_title);
    bio = TextEditingController(text: widget.bio);
    name = TextEditingController(text: widget.name);
    email = TextEditingController(text: widget.email);

    // Set the active page in initState instead of build
  }

  @override
  void dispose() {
    job_title.dispose();
    bio.dispose();
    name.dispose();
    email.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    String? id = SharedPrefService.getString("id");
    final String uid = id ?? "";
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        actionsPadding: EdgeInsets.only(right: 20),
        title: Row(
          children: [
            IconButton(
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (context) => Pages()),
                );
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  ref.read(pagesControllerProvider.notifier).setPage(3);
                  ref.read(pageWidgetControllerProvider).jumpToPage(3);
                });
              },
              icon: Icon(Icons.arrow_back_ios, color: Colors.black),
            ),
            Text("Edit Profile", style: TextStyle(color: Colors.black)),
          ],
        ),
        actions: [
          Container(
            height: 40,
            width: 100,
            decoration: BoxDecoration(
              color: Colors.blueAccent,
              borderRadius: BorderRadius.all(Radius.circular(10)),
            ),
            child: AbsorbPointer(
              absorbing: ref.watch(loadingProvider),
              child: InkWell(
                onTap: () async {
                  try {
                    ref.read(loadingProvider.notifier).state = true;
                    await ref.read(
                      updateUserProfileProvider(
                        name.text,
                        job_title.text,
                        bio.text,
                        email.text,
                        context,
                        uid,
                      ).future,
                    );
                  } catch (e) {
                  } finally {
                    ref.read(loadingProvider.notifier).state = false;
                  }
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  spacing: 15,
                  children: [
                    ref.watch(loadingProvider)
                        ? SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(color: Colors.white),
                        )
                        : Icon(Icons.save, color: Colors.white),
                    Text("Save", style: TextStyle(color: Colors.white)),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.only(left: 20, right: 20, top: 20),
              child: NeonContainer(
                width: double.infinity,
                height: 260.0,
                neonColor: Colors.lightBlueAccent,
                glowRadius: 30.0,
                child: Padding(
                  padding: EdgeInsetsGeometry.only(
                    left: 20,
                    right: 20,
                    top: 20,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Profile Photo",
                        style: TextStyle(color: Colors.black, fontSize: 15),
                      ),
                      SizedBox(height: 10),
                      Center(
                        child: Stack(
                          alignment: Alignment.bottomRight,
                          children: [
                            // Profile Picture
                            CircleAvatar(
                              radius: 60,
                              backgroundColor: Colors.grey.shade800,
                              backgroundImage:
                                  const AssetImage(
                                        "lib/Assets/Image/background.jpeg",
                                      )
                                      as ImageProvider,
                            ),
                            // Upload Button
                            GestureDetector(
                              child: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),
                                child: const Icon(
                                  Icons.camera_alt,
                                  size: 24,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 25),
                      Center(
                        child: Text(
                          "Tap the camera icon to change your profile photo",
                          style: TextStyle(color: Colors.black, fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 20, right: 20, top: 40),
              child: NeonContainer(
                width: double.infinity,
                height: 330.0,
                neonColor: Colors.lightBlueAccent,
                glowRadius: 30.0,
                child: Padding(
                  padding: EdgeInsetsGeometry.only(
                    left: 20,
                    right: 20,
                    top: 20,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Personal Information",
                        style: TextStyle(color: Colors.black, fontSize: 15),
                      ),
                      SizedBox(height: 15),
                      Text(
                        "Full Name",
                        style: TextStyle(color: Colors.black, fontSize: 15),
                      ),
                      TextField(
                        controller: name,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          filled: true,
                        ),
                      ),
                      SizedBox(height: 15),
                      Text(
                        "Job Title",
                        style: TextStyle(color: Colors.white, fontSize: 15),
                      ),
                      TextField(
                        controller: job_title,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          filled: true,
                        ),
                      ),
                      SizedBox(height: 15),
                      Text(
                        "Bio",
                        style: TextStyle(color: Colors.white, fontSize: 15),
                      ),
                      TextField(
                        controller: bio,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          filled: true,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.only(left: 20, right: 20, top: 40),
              child: NeonContainer(
                width: double.infinity,
                height: 330.0,
                neonColor: Colors.lightBlueAccent,
                glowRadius: 30.0,
                child: Padding(
                  padding: EdgeInsetsGeometry.only(
                    left: 20,
                    right: 20,
                    top: 20,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Contact Information",
                        style: TextStyle(color: Colors.black, fontSize: 15),
                      ),
                      SizedBox(height: 15),
                      Text(
                        "Email",
                        style: TextStyle(color: Colors.black, fontSize: 15),
                      ),
                      TextField(
                        controller: email,
                        decoration: InputDecoration(
                          border: InputBorder.none,
                          filled: true,
                        ),
                      ),
                      SizedBox(height: 15),
                      const SizedBox(height: 15),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
