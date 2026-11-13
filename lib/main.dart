import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/welcome_screen.dart';

void main() => runApp(const NasihaApp());

class NasihaApp extends StatelessWidget {
  const NasihaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Nasiha',

      theme: buildTheme(),
      home: const WelcomeScreen(),
    );
  }
}
