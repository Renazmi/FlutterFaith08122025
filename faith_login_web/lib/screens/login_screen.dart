import 'package:flutter/material.dart';
import 'welcome_screen.dart';
import 'forgot_password_screen.dart';
import 'main_navigation_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool _obscurePassword = true;
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  String _errorMessage = '';

  void _handleLogin() {
    final username = _usernameController.text.trim();
    final password = _passwordController.text.trim();

    if (username == 'Faith' && password == 'Faith15') {
      // Successful login
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const MainNavigationScreen()),
      );
    } else {
      // Failed login
      setState(() {
        _errorMessage = 'Invalid username or password';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFE6ECF3), // Light blue-grey background
      body: SafeArea(
        child: Stack(
          children: [
            // Back button
            Padding(
              padding: const EdgeInsets.only(left: 16, top: 8),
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
            // Main content
            Center(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 32),
                    // Welcome Back title
                    const Text(
                      'Welcome',
                      style: TextStyle(
                        fontFamily: 'SpecialElite',
                        fontSize: 48,
                        color: Color(0xFF2B2B34),
                        letterSpacing: 2,
                      ),
                    ),
                    const Text(
                      'Back!',
                      style: TextStyle(
                        fontFamily: 'SpecialElite',
                        fontSize: 48,
                        color: Color(0xFF2B2B34),
                        letterSpacing: 2,
                      ),
                    ),
                    const SizedBox(height: 32),
                    // Dark container with input fields
                    Container(
                      width: 340,
                      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
                      decoration: BoxDecoration(
                        color: const Color(0xFF2B2B34), // Dark grey
                        borderRadius: BorderRadius.circular(40),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Username/Email/Phone field
                          const Text(
                            'Username, Email or Phone Number',
                            style: TextStyle(
                              fontFamily: 'SpecialElite',
                              fontSize: 16,
                              color: Color(0xFFB6A6A6), // Light grey
                            ),
                          ),
                          const SizedBox(height: 4),
                          TextField(
                            controller: _usernameController,
                            style: const TextStyle(
                              fontFamily: 'SpecialElite',
                              color: Colors.white,
                            ),
                            decoration: const InputDecoration(
                              filled: true,
                              fillColor: Colors.transparent,
                              contentPadding: EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                              enabledBorder: UnderlineInputBorder(
                                borderSide: BorderSide(color: Color(0xFFB6A6A6), width: 4),
                              ),
                              focusedBorder: UnderlineInputBorder(
                                borderSide: BorderSide(color: Color(0xFFB6A6A6), width: 4),
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),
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
                            controller: _passwordController,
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
                                borderSide: BorderSide(color: Color(0xFFB6A6A6), width: 4),
                              ),
                              focusedBorder: UnderlineInputBorder(
                                borderSide: BorderSide(color: Color(0xFFB6A6A6), width: 4),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Error message
                    if (_errorMessage.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                        child: Text(
                          _errorMessage,
                          style: const TextStyle(
                            color: Colors.red,
                            fontSize: 14,
                            fontFamily: 'SpecialElite',
                          ),
                          textAlign: TextAlign.center,
                        ),
                      ),
                    const SizedBox(height: 16),
                    // Log In button
                    SizedBox(
                      width: 320,
                      height: 48,
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF2B2B34), // Dark grey
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(4),
                          ),
                        ),
                        onPressed: _handleLogin,
                        child: const Text(
                          'Log In',
                          style: TextStyle(
                            fontFamily: 'SpecialElite',
                            fontSize: 24,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),
                    // Forgot Password link
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const ForgotPasswordScreen()),
                        );
                      },
                      child: const Text(
                        'Forgot Password?',
                        style: TextStyle(
                          fontFamily: 'SpecialElite',
                          fontSize: 16,
                          color: Color(0xFFB6A6A6), // Light grey
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
} 