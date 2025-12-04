import 'package:attendance/Controllers/pages.dart';
import 'package:attendance/Views/Chat/Chat.dart';
import 'package:attendance/Views/Attendance/Attendance.dart';
import 'package:attendance/Views/Home/View/Home.dart';
import 'package:attendance/Views/Profile/Profile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class Pages extends ConsumerWidget {
  const Pages({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    
    final index= ref.watch(pagesControllerProvider);
 
    final pageController = ref.watch(pageWidgetControllerProvider);

  

    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        selectedItemColor: Colors.indigo,
        unselectedItemColor: Colors.black,
        currentIndex: index,
        onTap: (ind) {
          ref.read(pagesControllerProvider.notifier).setPage(ind);
          pageController.jumpToPage(ind);
          print(ind);
        },
        items: [
          BottomNavigationBarItem(label: "Home",
           icon: Icon(Icons.home, )),
          BottomNavigationBarItem(
            label: "Attendance",
            icon: Icon(Icons.timelapse,),
          ),
           BottomNavigationBarItem(
            label: "Chat",
            icon: Icon(Icons.chat, ),
          ),
          BottomNavigationBarItem(
            label: "Profile", icon: Icon(Icons.settings),)
        ],
      ),
      body: PageView(
        onPageChanged: (value) {
          ref.read(pagesControllerProvider.notifier).setPage(value);
          pageController.jumpToPage(value);
        },
        controller: pageController,
        children: [
          Home(),
          Attendance(),
          Chat(),
          Profile(),
        ],
      ),
    );
  }
}