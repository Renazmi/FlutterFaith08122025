import 'package:flutter/material.dart';
import 'welcome_screen.dart';

class CreateAccountScreen extends StatefulWidget {
  const CreateAccountScreen({super.key});

  @override
  State<CreateAccountScreen> createState() => _CreateAccountScreenState();
}

class _CreateAccountScreenState extends State<CreateAccountScreen> {
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // Top section - Light blue-grey background
          Container(
            height: MediaQuery.of(context).size.height * 0.4,
            decoration: const BoxDecoration(
              color: Color(0xFFE6ECF3), // Light blue-grey
            ),
            child: SafeArea(
              child: Column(
                children: [
                  // Back button
                  Padding(
                    padding: const EdgeInsets.only(left: 16, top: 8),
                    child: Align(
                      alignment: Alignment.topLeft,
                      child: GestureDetector(
                        onTap: () {
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => const WelcomeScreen()),
                          );
                        },
                        child: const Text(
                          '< Back',
                          style: TextStyle(
                            fontSize: 16,
                            color: Color(0xFF2B2B34),
                            fontFamily: 'SpecialElite',
                          ),
                        ),
                      ),
                    ),
                  ),
                  const Spacer(),
                  // Title
                  const Text(
                    'Create an',
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2B2B34), // Dark grey
                      fontFamily: 'SpecialElite',
                    ),
                  ),
                  const Text(
                    'account',
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF2B2B34), // Dark grey
                      fontFamily: 'SpecialElite',
                    ),
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
          // Bottom section - Dark blue-grey background
          Expanded(
            child: Container(
              decoration: const BoxDecoration(
                color: Color(0xFF2B2B34), // Dark blue-grey
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    // Username/Email/Phone field
                    const Text(
                      'Username, Email or Phone Number',
                      style: TextStyle(
                        fontFamily: 'SpecialElite',
                        fontSize: 16,
                        color: Color(0xFFB6A6A6), // Light grey
                      ),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      style: const TextStyle(
                        fontFamily: 'SpecialElite',
                        color: Colors.white,
                      ),
                      decoration: InputDecoration(
                        filled: true,
                        fillColor: Colors.transparent,
                        contentPadding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                        enabledBorder: const UnderlineInputBorder(
                          borderSide: BorderSide(color: Color(0xFFB6A6A6), width: 2),
                        ),
                        focusedBorder: const UnderlineInputBorder(
                          borderSide: BorderSide(color: Color(0xFFB6A6A6), width: 2),
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),
                    // Password field
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Password',
                          style: TextStyle(
                            fontFamily: 'SpecialElite',
                            fontSize: 16,
                            color: Color(0xFFB6A6A6), // Light grey
                          ),
                        ),
                        IconButton(
                          icon: Icon(
                            _obscurePassword ? Icons.visibility_off : Icons.visibility,
                            color: const Color(0xFFB6A6A6),
                          ),
                          onPressed: () {
                            setState(() {
                              _obscurePassword = !_obscurePassword;
                            });
                          },
                        ),
                      ],
                    ),
                    TextField(
                      obscureText: _obscurePassword,
                      style: const TextStyle(
                        fontFamily: 'SpecialElite',
                        color: Colors.white,
                      ),
                      decoration: const InputDecoration(
                        filled: true,
                        fillColor: Colors.transparent,
                        contentPadding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Color(0xFFB6A6A6), width: 2),
                        ),
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Color(0xFFB6A6A6), width: 2),
                        ),
                      ),
                    ),
                    const SizedBox(height: 48),
                    // Sign up button
                    Center(
                      child: SizedBox(
                        width: 280,
                        height: 56,
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFFE6ECF3), // Light blue-grey
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                          onPressed: () {},
                          child: const Text(
                            'Sign up',
                            style: TextStyle(
                              fontSize: 18,
                              color: Color(0xFF2B2B34), // Dark grey
                              fontFamily: 'SpecialElite',
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
} 