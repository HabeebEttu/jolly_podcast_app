import 'package:flutter/material.dart';

class JollyTheme {
  // Primary Colors
  static const Color primaryGreen = Color(0xFF2CAA5F);
  static const Color darkGreen = Color(0xFF1A7A3F);
  static const Color lightGreen = Color(0xFF4BC970);
  
  // Secondary Colors
  static const Color darkTeal = Color(0xFF0D3D2F);
  static const Color accentYellow = Color(0xFFD4AF37);
  
  // Neutral Colors
  static const Color white = Color(0xFFFFFFFF);
  static const Color darkGrey = Color(0xFF2A2A2A);
  static const Color mediumGrey = Color(0xFF424242);
  static const Color lightGrey = Color(0xFF8E8E93);
  static const Color veryLightGrey = Color(0xFFF5F5F5);
  
  static const Color backgroundGreen = Color(0xFF1A9D4F);
  static const Color inputBackground = Color(0xFF3A3A3A);
  
  static const Color errorRed = Color(0xFFE53935);
  static const Color successGreen = Color(0xFF43A047);
  static const Color warningOrange = Color(0xFFFB8C00);

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    primaryColor: primaryGreen,
    scaffoldBackgroundColor: backgroundGreen,
    
    colorScheme: ColorScheme.light(
      primary: primaryGreen,
      secondary: accentYellow,
      tertiary: darkTeal,
      surface: white,
      error: errorRed,
      onPrimary: white,
      onSecondary: darkGrey,
      onSurface: darkGrey,
      onError: white,
    ),
    
    // Text Themes
    textTheme: TextTheme(
      displayLarge: TextStyle(
        fontSize: 32,
        fontWeight: FontWeight.bold,
        color: white,
      ),
      displayMedium: TextStyle(
        fontSize: 28,
        fontWeight: FontWeight.bold,
        color: white,
      ),
      headlineSmall: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.w600,
        color: white,
      ),
      titleLarge: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w600,
        color: white,
      ),
      titleMedium: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
        color: white,
      ),
      bodyLarge: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w400,
        color: white,
      ),
      bodyMedium: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w400,
        color: lightGrey,
      ),
      labelLarge: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
        color: white,
      ),
    ),
    
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: inputBackground,
      contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(26),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(26),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(26),
        borderSide: BorderSide(color: primaryGreen, width: 2),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(26),
        borderSide: BorderSide(color: errorRed, width: 1),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(20),
        borderSide: BorderSide(color: errorRed, width: 2),
      ),
      hintStyle: TextStyle(
        color: lightGrey,
        fontSize: 14,
        fontWeight: FontWeight.w400,
      ),
      labelStyle: TextStyle(
        color: lightGrey,
        fontSize: 12,
        fontWeight: FontWeight.w500,
      ),
    ),
    
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: darkTeal,
        foregroundColor: white,
        padding: EdgeInsets.symmetric(vertical: 16, horizontal: 24),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        elevation: 4,
        shadowColor: Colors.black.withOpacity(0.3),
        textStyle: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: primaryGreen,
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        textStyle: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: primaryGreen,
        side: BorderSide(color: primaryGreen, width: 2),
        padding: EdgeInsets.symmetric(vertical: 12, horizontal: 24),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        textStyle: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
    
    appBarTheme: AppBarTheme(
      backgroundColor: backgroundGreen,
      foregroundColor: white,
      elevation: 0,
      centerTitle: true,
      titleTextStyle: TextStyle(
        color: white,
        fontSize: 20,
        fontWeight: FontWeight.w600,
      ),
    ),
  );

  static Color getInputTextColor({bool isDarkMode = false}) {
    return isDarkMode ? white : darkGrey;
  }

  static LinearGradient get primaryGradient {
    return LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        backgroundGreen,
        darkGreen,
      ],
    );
  }

  static BoxShadow get shadowLight {
    return BoxShadow(
      color: Colors.black.withOpacity(0.1),
      blurRadius: 8,
      offset: Offset(0, 2),
    );
  }

  static BoxShadow get shadowMedium {
    return BoxShadow(
      color: Colors.black.withOpacity(0.2),
      blurRadius: 12,
      offset: Offset(0, 4),
    );
  }

  static BorderRadius get radiusSmall => BorderRadius.circular(8);
  static BorderRadius get radiusMedium => BorderRadius.circular(12);
  static BorderRadius get radiusLarge => BorderRadius.circular(16);
}