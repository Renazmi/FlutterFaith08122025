import 'package:flutter/material.dart';
import 'screens/welcome_screen.dart';

void main() {
  runApp(const FaithLoginApp());
}

class FaithLoginApp extends StatelessWidget {
  const FaithLoginApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Faith Login',
      home: const WelcomeScreen(),
    );
  }
}
