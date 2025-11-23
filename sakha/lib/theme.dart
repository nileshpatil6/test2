import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // Premium Color Palette
  static const Color primaryOrange = Color(0xFFFF8C00);
  static const Color lightOrange = Color(0xFFFF9D00);
  static const Color bgColor = Color(0xFFF0F0F0);
  static const Color textColor = Color(0xFF333333);
  static const Color cardBg = Color(0xFFFAFAFA);
  static const Color shadowColor = Color(0x1A000000);
  static const Color lightShadow = Color(0xFFFFFFFF);

  // Neumorphic shadows
  static List<BoxShadow> neumorphicShadow = [
    BoxShadow(
      color: Color(0x26000000),
      offset: Offset(8, 8),
      blurRadius: 15,
    ),
    BoxShadow(
      color: Color(0xB3FFFFFF),
      offset: Offset(-8, -8),
      blurRadius: 15,
    ),
  ];

  static List<BoxShadow> neumorphicShadowInset = [
    BoxShadow(
      color: Color(0x1A000000),
      offset: Offset(3, 3),
      blurRadius: 5,
      spreadRadius: -2,
    ),
    BoxShadow(
      color: Color(0xB3FFFFFF),
      offset: Offset(-3, -3),
      blurRadius: 5,
      spreadRadius: -2,
    ),
  ];

  static List<BoxShadow> softShadow = [
    BoxShadow(
      color: Color(0x1A000000),
      offset: Offset(3, 3),
      blurRadius: 5,
    ),
    BoxShadow(
      color: Color(0xB3FFFFFF),
      offset: Offset(-3, -3),
      blurRadius: 5,
    ),
  ];

  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      primaryColor: primaryOrange,
      scaffoldBackgroundColor: bgColor,
      colorScheme: ColorScheme.light(
        primary: primaryOrange,
        secondary: lightOrange,
        surface: cardBg,
        background: bgColor,
      ),
      textTheme: GoogleFonts.poppinsTextTheme().apply(
        bodyColor: textColor,
        displayColor: textColor,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: primaryOrange),
        titleTextStyle: GoogleFonts.poppins(
          color: textColor,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: Colors.white,
        selectedItemColor: primaryOrange,
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600),
        unselectedLabelStyle: GoogleFonts.poppins(fontSize: 12),
        type: BottomNavigationBarType.fixed,
        elevation: 20,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryOrange,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          elevation: 0,
          textStyle: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  // Gradient for special cards
  static LinearGradient premiumGradient = LinearGradient(
    colors: [Color(0xFFFF5622), Color(0xFFFFC107)],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
}
