import 'package:flutter/material.dart';
import 'login_screen.dart';
import 'create_account_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE6ECF3), // Light blue background
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Greeting text
              const Text(
                'Hi There!',
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF2B2B34), // Dark gray
                  fontFamily: 'SpecialElite',
                ),
              ),
              const SizedBox(height: 16),
              // Tagline
              const Text(
                'The best part is yet to come.',
                style: TextStyle(
                  fontSize: 18,
                  color: Color(0xFF666666), // Lighter gray
                  fontFamily: 'SpecialElite',
                ),
              ),
              const SizedBox(height: 80),
              // I have an account button
              SizedBox(
                width: 280,
                height: 56,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2B2B34), // Dark gray
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const LoginScreen()),
                    );
                  },
                  child: const Text(
                    'I have an account',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontFamily: 'SpecialElite',
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // Create an account button
              SizedBox(
                width: 280,
                height: 56,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2B2B34), // Dark gray
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const CreateAccountScreen()),
                    );
                  },
                  child: const Text(
                    'Create an account',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontFamily: 'SpecialElite',
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
} 