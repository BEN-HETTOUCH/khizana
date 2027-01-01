import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Khizana luxury 5-star boutique color palette.
class AppColors {
  AppColors._();

  static const Color emerald = Color(0xFF1B4332);
  static const Color emeraldDark = Color(0xFF112A1F);
  static const Color plum = Color(0xFF6B2143);
  static const Color plumDark = Color(0xFF4A152E);
  static const Color gold = Color(0xFFD4AF37);
  static const Color goldMuted = Color(0xFFC8A24A);
  static const Color ivory = Color(0xFFFAF7F0);
  static const Color cream = Color(0xFFFBF7F2);
  static const Color inkDark = Color(0xFF1E1B18);
  static const Color inkMuted = Color(0xFF5C554E);
  static const Color error = Color(0xFF9B1C1C);
}

/// Material 3 royal luxury theme for KHIZANA.
class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    final baseTextTheme = GoogleFonts.poppinsTextTheme();
    final displayFont = GoogleFonts.playfairDisplayTextTheme();

    final colorScheme = ColorScheme.fromSeed(
      seedColor: AppColors.emerald,
      brightness: Brightness.light,
      primary: AppColors.emerald,
      onPrimary: AppColors.ivory,
      secondary: AppColors.plum,
      onSecondary: AppColors.ivory,
      tertiary: AppColors.gold,
      onTertiary: AppColors.inkDark,
      surface: AppColors.ivory,
      onSurface: AppColors.inkDark,
      error: AppColors.error,
      onError: Colors.white,
    );

    return ThemeData(
      useMaterial3: true,
      colorScheme: colorScheme,
      scaffoldBackgroundColor: AppColors.ivory,
      textTheme: baseTextTheme.copyWith(
        displayLarge: displayFont.displayLarge?.copyWith(
          color: AppColors.inkDark,
          fontWeight: FontWeight.w700,
        ),
        displayMedium: displayFont.displayMedium?.copyWith(
          color: AppColors.inkDark,
          fontWeight: FontWeight.w700,
        ),
        headlineLarge: displayFont.headlineLarge?.copyWith(
          color: AppColors.inkDark,
          fontWeight: FontWeight.w700,
        ),
        headlineMedium: displayFont.headlineMedium?.copyWith(
          color: AppColors.inkDark,
          fontWeight: FontWeight.w600,
        ),
        headlineSmall: displayFont.headlineSmall?.copyWith(
          color: AppColors.inkDark,
          fontWeight: FontWeight.w600,
        ),
        titleLarge: displayFont.titleLarge?.copyWith(
          color: AppColors.inkDark,
          fontWeight: FontWeight.w600,
        ),
        titleMedium: baseTextTheme.titleMedium?.copyWith(
          color: AppColors.inkDark,
          fontWeight: FontWeight.w600,
        ),
        bodyLarge: baseTextTheme.bodyLarge?.copyWith(
          color: AppColors.inkDark,
        ),
        bodyMedium: baseTextTheme.bodyMedium?.copyWith(
          color: AppColors.inkMuted,
        ),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: AppColors.emerald,
        foregroundColor: AppColors.gold,
        elevation: 0,
        centerTitle: true,
        titleTextStyle: GoogleFonts.playfairDisplay(
          fontSize: 22,
          fontWeight: FontWeight.w700,
          color: AppColors.gold,
          letterSpacing: 2.0,
        ),
        iconTheme: const IconThemeData(color: AppColors.gold),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.gold,
          foregroundColor: AppColors.emeraldDark,
          elevation: 3,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: GoogleFonts.poppins(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.5,
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.gold,
          side: const BorderSide(color: AppColors.gold, width: 1.3),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: GoogleFonts.poppins(
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.cream,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        labelStyle: GoogleFonts.poppins(
          color: AppColors.inkMuted,
          fontSize: 13.5,
        ),
        hintStyle: GoogleFonts.poppins(
          color: AppColors.inkMuted.withValues(alpha: 0.6),
          fontSize: 13.5,
        ),
        prefixIconColor: AppColors.emerald,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: AppColors.goldMuted.withValues(alpha: 0.6),
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(
            color: AppColors.goldMuted.withValues(alpha: 0.6),
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: AppColors.gold,
            width: 1.8,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.error),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.error, width: 1.6),
        ),
      ),
      cardTheme: CardThemeData(
        color: AppColors.cream,
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(
            color: AppColors.gold.withValues(alpha: 0.45),
            width: 1,
          ),
        ),
      ),
    );
  }
}
