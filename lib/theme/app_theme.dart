// ignore_for_file: depend_on_referenced_packages

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// All app colors in one place. Change them here and every screen updates.
class C {
  static const cream = Color(0xFFF8F1E7);
  static const sand = Color(0xFFEFE0CB);
  static const card = Color(0xFFFFFBF6);
  static const tan = Color(0xFFEBC9A0);
  static const gold = Color(0xFFC9A06B);
  static const brown = Color(0xFF3B2F2A);
  static const muted = Color(0xFF8A7C72);
  static const night = Color(0xFF1F1B33);
  static const night2 = Color(0xFF3A2E45);
  static const nightCard = Color(0xFF2B2640);
}

/// Serif style used for titles ("Nasiha", "Journal", ...).
TextStyle serif(
  double size, {
  Color color = C.brown,
  FontWeight weight = FontWeight.w500,
}) => GoogleFonts.playfairDisplay(
  fontSize: size,
  color: color,
  fontWeight: weight,
);

/// Arabic text style.
TextStyle arabic(double size, {Color color = C.brown}) =>
    GoogleFonts.amiri(fontSize: size, color: color, height: 1.6);

ThemeData buildTheme() => ThemeData(
  useMaterial3: true,
  scaffoldBackgroundColor: C.cream,
  colorScheme: ColorScheme.fromSeed(seedColor: C.gold, surface: C.cream),
  textTheme: GoogleFonts.interTextTheme().apply(
    bodyColor: C.brown,
    displayColor: C.brown,
  ),
);
