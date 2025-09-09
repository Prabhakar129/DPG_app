import 'package:flutter/material.dart';

ThemeData darkMode = ThemeData(
  brightness: Brightness.dark,
  colorScheme: ColorScheme.dark(
    // Dark theme color scheme
    primary: const Color(0xFFFF7043),        // Same vibrant orange
    secondary: const Color(0xFFFFAB70),      // Light orange for accents
    tertiary: const Color(0xFFFF8A65),       // Medium orange
    surface: const Color(0xFF1E1E1E),        // Dark surface
    background: const Color(0xFF121212),     // True dark background
    error: const Color(0xFFFF5252),          // Bright red for dark mode
    onPrimary: Colors.white,
    onSecondary: const Color(0xFF121212),
    onSurface: const Color(0xFFE0E0E0),
    onBackground: const Color(0xFFFFFFFF),
    onError: Colors.white,
    inversePrimary: const Color(0xFFFF7043),
    outline: const Color(0xFF404040),
    shadow: const Color(0x40000000),
  ),
  
  // AppBar theme for dark mode
  appBarTheme: const AppBarTheme(
    backgroundColor: Color(0xFF1E1E1E),
    foregroundColor: Color(0xFFE0E0E0),
    elevation: 0,
    centerTitle: true,
    titleTextStyle: TextStyle(
      color: Color(0xFFE0E0E0),
      fontSize: 20,
      fontWeight: FontWeight.bold,
    ),
    iconTheme: IconThemeData(color: Color(0xFFE0E0E0)),
  ),
  
  // Card theme for dark mode
  cardTheme: CardTheme(
    color: const Color(0xFF2D2D2D),
    elevation: 4,
    shadowColor: const Color(0x40000000),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
  ),
  
  // Button themes for dark mode
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFFFF7043),
      foregroundColor: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      textStyle: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w600,
      ),
    ),
  ),
  
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: const Color(0xFFFF7043),
      side: const BorderSide(color: Color(0xFFFF7043)),
      backgroundColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8),
      ),
      textStyle: const TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.w500,
      ),
    ),
  ),
  
  // Input decoration theme for dark mode
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: const Color(0xFF2D2D2D),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: Color(0xFF404040)),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: Color(0xFF404040)),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: Color(0xFFFF7043)),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(8),
      borderSide: const BorderSide(color: Color(0xFFFF5252)),
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    hintStyle: const TextStyle(color: Color(0xFF757575)),
  ),
  
  // Bottom navigation bar theme for dark mode
  bottomNavigationBarTheme: const BottomNavigationBarThemeData(
    backgroundColor: Color(0xFF1E1E1E),
    selectedItemColor: Color(0xFFFF7043),
    unselectedItemColor: Color(0xFF757575),
    type: BottomNavigationBarType.fixed,
    elevation: 8,
  ),
  
  // Scaffold background for dark mode
  scaffoldBackgroundColor: const Color(0xFF121212),
  
  // Text theme for dark mode
  textTheme: const TextTheme(
    headlineLarge: TextStyle(
      color: Color(0xFFE0E0E0),
      fontSize: 32,
      fontWeight: FontWeight.bold,
    ),
    headlineMedium: TextStyle(
      color: Color(0xFFE0E0E0),
      fontSize: 28,
      fontWeight: FontWeight.bold,
    ),
    titleLarge: TextStyle(
      color: Color(0xFFE0E0E0),
      fontSize: 20,
      fontWeight: FontWeight.bold,
    ),
    bodyLarge: TextStyle(
      color: Color(0xFFE0E0E0),
      fontSize: 16,
    ),
    bodyMedium: TextStyle(
      color: Color(0xFFB0B0B0),
      fontSize: 14,
    ),
  ),
  
  // Divider theme
  dividerTheme: const DividerThemeData(
    color: Color(0xFF404040),
    thickness: 1,
  ),
  
  // Switch theme
  switchTheme: SwitchThemeData(
    thumbColor: MaterialStateProperty.resolveWith<Color>((states) {
      if (states.contains(MaterialState.selected)) {
        return const Color(0xFFFF7043);
      }
      return const Color(0xFF757575);
    }),
    trackColor: MaterialStateProperty.resolveWith<Color>((states) {
      if (states.contains(MaterialState.selected)) {
        return const Color(0xFFFF7043).withOpacity(0.3);
      }
      return const Color(0xFF404040);
    }),
  ),
);