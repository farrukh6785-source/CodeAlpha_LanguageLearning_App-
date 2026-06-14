import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Ultra-modern color palette
  static const Color primaryDark = Color(0xFF0F172A); // Deep slate midnight
  static const Color accentCyan = Color(0xFF06B6D4);  // Energetic bright cyan
  static const Color accentPurple = Color(0xFF6366F1); // Velvet purple
  static const Color surfaceCard = Color(0xFF1E293B);  // Clean dark card background
  static const Color textLight = Color(0xFFF8FAFC);    // Off-white crisp text
  static const Color textMuted = Color(0xFF94A3B8);    // Soft grey descriptive text

  static ThemeData get darkTheme {
    return ThemeData.dark().copyWith(
      scaffoldBackgroundColor: primaryDark,
      cardColor: surfaceCard,
      textTheme: GoogleFonts.poppinsTextTheme().copyWith(
        displayLarge: GoogleFonts.poppins(fontSize: 32, fontWeight: FontWeight.bold, color: textLight),
        // Change line 19 to this:
        titleLarge: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.w600, color: textLight),
        bodyMedium: GoogleFonts.poppins(fontSize: 16, color: textMuted),
      ),
    );
  }
}