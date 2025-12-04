
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

// ignore: unused_element
class SocialButton extends StatelessWidget {
  final IconData icon;
  final Color? color;
  final VoidCallback onPressed;

  const SocialButton({super.key, 
    required this.icon,
    required this.onPressed, 
    // ignore: unused_element_parameter
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      style: OutlinedButton.styleFrom(
        shape: const CircleBorder(),
        padding: const EdgeInsets.all(20),
        side: BorderSide(color: color ?? Colors.grey.shade400),
      ),
      onPressed: onPressed,
      child: FaIcon(icon, color: color ?? Colors.black),
    );
  }
}