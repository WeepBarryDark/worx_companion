import 'package:flutter/material.dart';

class AppTheme {
  // ======== COLOR PALETTE (matching screenshot style) ========
  // Primary blue for links and main actions
  static const Color _primary = Color(0xFF2F80ED);
  // Light gray page background
  static const Color _pageBg = Color(0xFFF4F5F9);
  // White card background
  static const Color _cardBg = Colors.white;
  // Light gray border for tables, cards, and inputs
  static const Color _border = Color(0xFFE6E6E6);
  // Main text color
  static const Color _textMain = Color(0xFF1F2937);
  // Secondary text / icon color
  static const Color _textSub = Color(0xFF6B7280);

  // Status colors (used for pills)
  static const Color success = Color(0xFF34C38F);
  static const Color warning = Color(0xFFF4A540);
  static const Color danger  = Color(0xFFE45865);

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,

    // ======== COLOR SCHEME ========
    colorScheme: ColorScheme(
      brightness: Brightness.light,
      primary: _primary,
      onPrimary: Colors.white,
      secondary: const Color(0xFF6B7CFF),
      onSecondary: Colors.white,
      surface: _cardBg,
      onSurface: _textMain,
      background: _pageBg,
      onBackground: _textMain,
      error: danger,
      onError: Colors.white,
      primaryContainer: const Color(0xFFEAF2FF),
      onPrimaryContainer: _primary,
      secondaryContainer: const Color(0xFFEDEBFF),
      onSecondaryContainer: Color(0xFF2A2E55),
      surfaceContainerHighest: _cardBg,
      surfaceContainer: _cardBg,
      outline: _border,
      outlineVariant: _border,
      scrim: Colors.black54,
      inverseSurface: _textMain,
      inversePrimary: _primary,
      tertiary: _textSub,
      onTertiary: Colors.white,
      tertiaryContainer: _pageBg,
      onTertiaryContainer: _textMain,
    ),
    scaffoldBackgroundColor: _pageBg,

    // ======== TYPOGRAPHY (web-style clarity) ========
    textTheme: const TextTheme(
      headlineSmall: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: _textMain),
      titleLarge:    TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: _textMain),
      titleMedium:   TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: _textMain),
      titleSmall:   TextStyle(fontSize: 18, color: _textMain),
      bodyLarge:     TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: _textMain),
      bodyMedium:    TextStyle(fontSize: 13.5, color: _textMain),
      labelLarge:    TextStyle(fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white),
    ),

    // ======== APP BAR (flat, same color as page background) ========
    appBarTheme: const AppBarTheme(
      backgroundColor: _pageBg,
      foregroundColor: _textMain,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: _textMain),
      toolbarTextStyle: TextStyle(color: _textMain),
      iconTheme: IconThemeData(color: _textSub),
    ),

    // ======== CARD (white, subtle border, soft shadow) ========
    cardTheme: CardThemeData(
      color: _cardBg,
      elevation: 0.5,
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: _border),
      ),
    ),

    // ======== DIALOG & BOTTOM SHEET (rounded corners) ========
    dialogTheme: DialogThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      backgroundColor: _cardBg,
    ),
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: _cardBg,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),

    // ======== BUTTONS ========
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: _primary,
        elevation: 0,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: _primary,
        side: const BorderSide(color: _border),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: _primary,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    ),

    // ======== INPUTS (white background, gray border, blue focus) ========
    inputDecorationTheme: InputDecorationTheme(
      isDense: true,
      filled: true,
      fillColor: Colors.white,
      hintStyle: const TextStyle(color: _textSub),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      prefixIconColor: _textSub,
      suffixIconColor: _textSub,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: _border),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: _border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: _primary, width: 1.6),
      ),
    ),

    // ======== LIST TILE / SIDEBAR ========
    listTileTheme: ListTileThemeData(
      iconColor: _textSub,
      textColor: _textMain,
      dense: true,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      selectedColor: _primary,
      selectedTileColor: const Color(0xFFEFF4FF), // Light blue for selected tile
    ),

    // ======== NAVIGATION RAIL (if used) ========
    navigationRailTheme: NavigationRailThemeData(
      backgroundColor: const Color(0xFFF7F8FC),
      selectedIconTheme: const IconThemeData(color: _primary),
      selectedLabelTextStyle: const TextStyle(color: _primary, fontWeight: FontWeight.w700),
      unselectedIconTheme: const IconThemeData(color: _textSub),
      unselectedLabelTextStyle: const TextStyle(color: _textSub),
      indicatorColor: Colors.white,
    ),

    // ======== DIVIDER (very light and subtle) ========
    dividerTheme: const DividerThemeData(
      color: Color(0xFFEDEDED),
      thickness: 1,
      space: 20,
    ),

    // ======== CHIP / TAG (used for status pills) ========
    chipTheme: ChipThemeData(
      labelStyle: const TextStyle(fontWeight: FontWeight.w600, fontSize: 12, color: _textMain),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      backgroundColor: Colors.white,
      selectedColor: const Color(0xFFEFF4FF),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(999)),
      side: const BorderSide(color: _border),
    ),

    // ======== DATATABLE (web-like table with subtle borders) ========
    dataTableTheme: DataTableThemeData(
      headingRowColor: MaterialStateProperty.all(const Color(0xFFF9FAFB)),
      headingTextStyle: const TextStyle(
        fontWeight: FontWeight.w700, color: _textMain, fontSize: 13.5),
      dataTextStyle: const TextStyle(color: _textMain, fontSize: 13.5),
      dividerThickness: 1,
      decoration: BoxDecoration(
        color: _cardBg,
        border: Border.all(color: _border),
        borderRadius: BorderRadius.circular(14),
      ),
    ),

    // ======== ICONS ========
    iconTheme: const IconThemeData(color: _textSub),
  );
}
