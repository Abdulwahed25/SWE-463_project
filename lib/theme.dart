import 'package:flutter/material.dart';

class SouqColors {
  SouqColors._();

  static const Color teal = Color(0xFF2E5B61);
  static const Color green = Color(0xFF3D7349);
  static const Color text = Color(0xFF1F3337);
  static const Color subText = Color(0xFF5E6B6D);
  static const Color hint = Color(0xFF8E999B);
  static const Color background = Color(0xFFF1F4F4);
  static const Color field = Color(0xFFF6F8F8);
  static const Color border = Color(0xFFD3DADB);
  static const Color error = Color(0xFFC62828);
  static const Color errorBackground = Color(0xFFFDEDED);
  static const Color sold = Color(0xFF5E6B6D);
}

const double kSouqRadius = 14;

OutlineInputBorder _fieldBorder(Color color, [double width = 1]) {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(kSouqRadius),
    borderSide: BorderSide(color: color, width: width),
  );
}

final ThemeData souqTheme = ThemeData(
  useMaterial3: true,
  colorScheme: ColorScheme.fromSeed(
    seedColor: SouqColors.teal,
    primary: SouqColors.teal,
    onPrimary: Colors.white,
    secondary: SouqColors.green,
    onSecondary: Colors.white,
    error: SouqColors.error,
    surface: Colors.white,
    onSurface: SouqColors.text,
    onSurfaceVariant: SouqColors.subText,
    surfaceContainerLowest: Colors.white,
    surfaceContainerLow: SouqColors.field,
    outline: SouqColors.border,
  ),
  scaffoldBackgroundColor: SouqColors.background,
  appBarTheme: const AppBarTheme(
    backgroundColor: SouqColors.teal,
    foregroundColor: Colors.white,
    centerTitle: false,
    elevation: 0,
    scrolledUnderElevation: 0,
  ),
  textTheme: const TextTheme(
    headlineSmall: TextStyle(
      fontSize: 26,
      fontWeight: FontWeight.bold,
      color: SouqColors.text,
    ),
    titleLarge: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.bold,
      color: SouqColors.text,
    ),
    titleMedium: TextStyle(
      fontSize: 16,
      fontWeight: FontWeight.w600,
      color: SouqColors.text,
    ),
    bodyLarge: TextStyle(fontSize: 15, color: SouqColors.text),
    bodyMedium: TextStyle(fontSize: 14, color: SouqColors.subText),
    labelMedium: TextStyle(
      fontSize: 13,
      fontWeight: FontWeight.w500,
      color: SouqColors.text,
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: SouqColors.field,
    hintStyle: const TextStyle(color: SouqColors.hint),
    contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
    border: _fieldBorder(SouqColors.border),
    enabledBorder: _fieldBorder(SouqColors.border),
    focusedBorder: _fieldBorder(SouqColors.teal, 1.5),
    errorBorder: _fieldBorder(SouqColors.error, 1.5),
    focusedErrorBorder: _fieldBorder(SouqColors.error, 1.5),
    errorStyle: const TextStyle(color: SouqColors.error, fontSize: 13),
  ),
  filledButtonTheme: FilledButtonThemeData(
    style: FilledButton.styleFrom(
      backgroundColor: SouqColors.teal,
      foregroundColor: Colors.white,
      minimumSize: const Size.fromHeight(50),
      textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(kSouqRadius),
      ),
    ),
  ),
  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor: SouqColors.teal,
      minimumSize: const Size.fromHeight(50),
      side: const BorderSide(color: SouqColors.teal, width: 1.5),
      textStyle: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(kSouqRadius),
      ),
    ),
  ),
  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor: SouqColors.green,
      textStyle: const TextStyle(fontWeight: FontWeight.w600),
    ),
  ),
  chipTheme: const ChipThemeData(
    backgroundColor: Colors.white,
    selectedColor: SouqColors.teal,
    side: BorderSide(color: SouqColors.border),
    shape: StadiumBorder(),
    labelStyle: TextStyle(
      color: SouqColors.text,
      fontWeight: FontWeight.w500,
    ),
    secondaryLabelStyle: TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.w600,
    ),
    checkmarkColor: Colors.white,
  ),
  cardTheme: CardThemeData(
    color: Colors.white,
    elevation: 1,
    margin: EdgeInsets.zero,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(18),
      side: const BorderSide(color: SouqColors.border, width: 0.8),
    ),
    clipBehavior: Clip.antiAlias,
  ),
  navigationBarTheme: NavigationBarThemeData(
    backgroundColor: Colors.transparent,
    indicatorColor: const Color(0xFF2E5B61).withValues(alpha: 0.14),
    iconTheme: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return const IconThemeData(color: SouqColors.teal, size: 24);
      }
      return const IconThemeData(color: SouqColors.subText, size: 22);
    }),
    labelTextStyle: WidgetStateProperty.resolveWith((states) {
      if (states.contains(WidgetState.selected)) {
        return const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: SouqColors.teal,
        );
      }
      return const TextStyle(
        fontSize: 12,
        fontWeight: FontWeight.w500,
        color: SouqColors.subText,
      );
    }),
  ),
  snackBarTheme: const SnackBarThemeData(
    backgroundColor: SouqColors.text,
    behavior: SnackBarBehavior.floating,
  ),
);