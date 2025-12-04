import 'package:blur/blur.dart';
import 'package:flutter/material.dart';


class _InvalidDialogContent extends StatelessWidget {
  const _InvalidDialogContent();

  @override
  Widget build(BuildContext context) {
    return  Center(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: Blur(
            blur: 12,
            borderRadius: BorderRadius.circular(30),
            colorOpacity: 0.1,
            overlay: Container(
              width: MediaQuery.of(context).size.width * 0.8,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.2),
                borderRadius: BorderRadius.circular(30),
                border: Border.all(color: Colors.redAccent, width: 2),
                boxShadow: [
                  BoxShadow(
                    color: Colors.redAccent.withOpacity(0.5),
                    blurRadius: 25,
                    spreadRadius: 2,
                  )
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.lock_person_rounded, size: 50, color: Colors.redAccent),
                  const SizedBox(height: 18),
                  const Text(
                    "Invalid Credentials",
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      decoration: TextDecoration.none,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    "Please double-check your email and password.",
                    textAlign: TextAlign.center,
                    
                    style: TextStyle(
                        decoration: TextDecoration.none,
                      color: Colors.white70, fontSize: 14),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.redAccent,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                      padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 12),
                    ),
                    child: const Text("Try Again", style: TextStyle(decoration: TextDecoration.none,fontSize: 16)),
                  )
                ],
              ),
            ), child: Container(),
          ),
        ),
      
    );
  }
}


void showInvalidCredentialsPopup(BuildContext context, String text) {
  showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: text,
    barrierColor: Colors.black.withOpacity(0.5),
    transitionDuration: const Duration(milliseconds: 400),
    pageBuilder: (_, __, ___) => const _InvalidDialogContent(),
    transitionBuilder: (_, animation, __, child) {

      final curved = CurvedAnimation(parent: animation, curve: Curves.easeOutBack);
      return SlideTransition(
        position: Tween(begin: const Offset(0, -0.2), end: Offset.zero).animate(curved),
        child: child,
      );
    },
  );
}