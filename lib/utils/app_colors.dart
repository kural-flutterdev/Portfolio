import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // Premium Modern Creative Blue Theme Accents (Royal Blue & Cyan)
  static const Color primary = Color(0xFF2563EB); // Vibrant Royal / Sapphire Blue
  static const Color secondary = Color(0xFF38BDF8); // Sky Cyan Accent
  static const Color accent = Color(0xFF0284C7); // Rich Electric Blue / Azure
  
  // Dark Theme Colors (Deep Midnight Obsidian Navy)
  static const Color darkBg = Color(0xFF0B1120); // Deep Midnight Navy
  static const Color darkSurface = Color(0xFF0F172A); // Slate Dark Navy Surface
  static const Color darkCard = Color(0xFF1E293B); // Dark Navy Card
  static const Color darkText = Color(0xFFF8FAFC); // Ice White text
  static const Color darkTextDim = Color(0xFF94A3B8); // Soft Slate text
  
  // Light Theme Colors (Clean Soft Blue Shade & Navy Slate)
  static const Color lightBg = Color(0xFFEEF4FC); // Soft Light Blue Tint Canvas
  static const Color lightSurface = Color(0xFFF8FAFC); // Ice White Surface with Blue Tint
  static const Color lightCard = Color(0xFFE2EBF6); // Soft Light Blue Card Shade
  static const Color lightText = Color(0xFF0F172A); // Deep Navy Slate Text
  static const Color lightTextDim = Color(0xFF475569); // Muted Slate Blue Text

  // Reusable Glassmorphism Decoration
  static BoxDecoration glassDecoration({bool isDark = true}) {
    return BoxDecoration(
      color: isDark 
        ? const Color(0xFF0F172A).withOpacity(0.5) 
        : const Color(0xFFFFFFFF).withOpacity(0.65),
      borderRadius: BorderRadius.circular(24),
      border: Border.all(
        color: isDark 
        ? AppColors.primary.withOpacity(0.18) 
        : AppColors.primary.withOpacity(0.3),
      ),
    );
  }
}

final ThemeData lightTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.light,
  scaffoldBackgroundColor: AppColors.lightBg,
  colorScheme: ColorScheme.fromSeed(
    seedColor: AppColors.primary,
    brightness: Brightness.light,
    surface: AppColors.lightSurface,
  ),
  textTheme: TextTheme(
    displayLarge: GoogleFonts.playfairDisplay(color: AppColors.lightText, fontWeight: FontWeight.bold),
    displayMedium: GoogleFonts.playfairDisplay(color: AppColors.lightText, fontWeight: FontWeight.bold),
    titleLarge: GoogleFonts.playfairDisplay(color: AppColors.lightText, fontWeight: FontWeight.bold),
    bodyLarge: GoogleFonts.inter(color: AppColors.lightText, fontWeight: FontWeight.w500),
    bodyMedium: GoogleFonts.inter(color: AppColors.lightTextDim, fontWeight: FontWeight.w500),
  ),
  cardTheme: CardThemeData(
    color: AppColors.lightCard,
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(24),
      side: BorderSide(color: AppColors.primary.withOpacity(0.1)),
    ),
  ),
);

final ThemeData darkTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  scaffoldBackgroundColor: AppColors.darkBg,
  colorScheme: ColorScheme.fromSeed(
    seedColor: AppColors.primary,
    brightness: Brightness.dark,
    surface: AppColors.darkSurface,
  ),
  textTheme: TextTheme(
    displayLarge: GoogleFonts.playfairDisplay(color: AppColors.darkText, fontWeight: FontWeight.bold),
    displayMedium: GoogleFonts.playfairDisplay(color: AppColors.darkText, fontWeight: FontWeight.bold),
    titleLarge: GoogleFonts.playfairDisplay(color: AppColors.darkText, fontWeight: FontWeight.bold),
    bodyLarge: GoogleFonts.inter(color: AppColors.darkText, fontWeight: FontWeight.w500),
    bodyMedium: GoogleFonts.inter(color: AppColors.darkTextDim, fontWeight: FontWeight.w500),
  ),
  cardTheme: CardThemeData(
    color: AppColors.darkCard,
    elevation: 0,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(24),
      side: BorderSide(color: Colors.white.withOpacity(0.05)),
    ),
  ),
);
