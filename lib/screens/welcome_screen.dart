// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import 'login_screen.dart';
import 'signup_screen.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return NasihaPage(
      dark: true,
      body: Stack(
        children: [
          Positioned(
            bottom: 90,
            left: 0,
            right: 0,
            child: Icon(
              Icons.mosque,
              size: 220,
              color: C.gold.withOpacity(0.22),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 28),
            child: Column(
              children: [
                const SizedBox(height: 70),
                const Icon(Icons.nightlight_round, size: 56, color: C.tan),
                const SizedBox(height: 16),
                Text('Nasiha', style: serif(56, color: Colors.white)),
                const SizedBox(height: 12),
                Text(
                  'Your daily companion\nfor faith, growth &\ninner peace.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white.withOpacity(0.85),
                    fontSize: 16,
                    height: 1.5,
                  ),
                ),
                const Spacer(),
                GoldButton(
                  label: 'Get Started',
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const SignupScreen()),
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      'Already have an account? ',
                      style: TextStyle(color: Colors.white70),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const LoginScreen()),
                      ),
                      child: const Text(
                        'Sign in',
                        style: TextStyle(
                          color: C.tan,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
