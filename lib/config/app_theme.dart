import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Primary Colors - SkyExplorer Theme
  static const Color primaryBlue = Color(0xFF1E88E5); // Sky Blue
  static const Color deepNavy = Color(0xFF0D47A1); // Deep Navy
  static const Color sunsetOrange = Color(0xFFFF6D00); // Sunset Orange
  static const Color accentOrange = sunsetOrange;
  static const Color lightBlue = Color(0xFF64B5F6);
  static const Color darkBlue = deepNavy;
  
  // Neutral Colors
  static const Color cloudWhite = Color(0xFFFFFFFF);
  static const Color white = cloudWhite;
  static const Color nearBlack = Color(0xFF212121);
  static const Color black = nearBlack;
  static const Color darkGray = Color(0xFF424242);
  static const Color mediumGray = Color(0xFF757575);
  static const Color lightGray = Color(0xFFF5F5F5); // Background
  
  // Status Colors
  static const Color success = Color(0xFF4CAF50); // Emerald Green
  static const Color warning = Color(0xFFFFC107); // Amber Yellow
  static const Color error = Color(0xFFD32F2F);
  
  // Light Theme
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.light(
      primary: primaryBlue,
      secondary: sunsetOrange,
      surface: cloudWhite,
      error: error,
      onPrimary: cloudWhite,
      onSecondary: cloudWhite,
      onSurface: nearBlack,
    ),
    scaffoldBackgroundColor: lightGray,
    
    // App Bar Theme
    appBarTheme: AppBarTheme(
      backgroundColor: deepNavy,
      foregroundColor: cloudWhite,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: cloudWhite,
      ),
    ),
    
    // Text Theme
    textTheme: TextTheme(
      // H1 - Primary Page Titles
      displayLarge: GoogleFonts.poppins(
        fontSize: 28,
        fontWeight: FontWeight.w700,
        color: nearBlack,
      ),
      // H2 - Major Sections
      displayMedium: GoogleFonts.poppins(
        fontSize: 24,
        fontWeight: FontWeight.w600,
        color: nearBlack,
      ),
      // H3 - Content Containers
      displaySmall: GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.w500,
        color: nearBlack,
      ),
      // Headlines
      headlineMedium: GoogleFonts.poppins(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: deepNavy,
      ),
      titleLarge: GoogleFonts.poppins(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: nearBlack,
      ),
      titleMedium: GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: nearBlack,
      ),
      // Body Text
      bodyLarge: GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.normal,
        color: nearBlack,
      ),
      bodyMedium: GoogleFonts.poppins(
        fontSize: 14,
        fontWeight: FontWeight.normal,
        color: nearBlack,
      ),
      bodySmall: GoogleFonts.poppins(
        fontSize: 12,
        fontWeight: FontWeight.normal,
        color: mediumGray,
      ),
      // Button Text
      labelLarge: GoogleFonts.poppins(
        fontSize: 16,
        fontWeight: FontWeight.w600,
        color: cloudWhite,
      ),
    ),
    
    // Card Theme
    cardTheme: const CardThemeData(
      color: cloudWhite,
      elevation: 2,
      shadowColor: Color(0x1A000000),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)), // Softened corners
      ),
      margin: EdgeInsets.only(bottom: 16),
    ),
    
    // Elevated Button Theme
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryBlue,
        foregroundColor: cloudWhite,
        elevation: 2,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: GoogleFonts.poppins(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    
    // Outlined Button Theme
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: primaryBlue,
        side: const BorderSide(color: primaryBlue, width: 2),
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: GoogleFonts.poppins(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    
    // Input Decoration Theme
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: cloudWhite,
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: mediumGray),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: mediumGray),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: primaryBlue, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: error, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: error, width: 2),
      ),
      labelStyle: GoogleFonts.poppins(
        fontSize: 14,
        color: mediumGray,
      ),
      hintStyle: GoogleFonts.poppins(
        fontSize: 14,
        color: mediumGray,
      ),
    ),
  );
  
  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryBlue, deepNavy],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient accentGradient = LinearGradient(
    colors: [sunsetOrange, Color(0xFFFF8C5A)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}

