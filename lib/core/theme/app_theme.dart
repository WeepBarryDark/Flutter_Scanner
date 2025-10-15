import 'package:flutter/material.dart';

class AppTheme {
  // ======== COLOR DEFINITIONS ========
  static const Color _primary     = Color(0xFF4F6DF5); // brand blue
  static const Color _surfaceTint = Color(0xFFEEF1F8); // page bg (lavender gray)
  static const Color _cardSurface = Colors.white;      // card bg
  static const Color _textMain    = Color(0xFF1F2937); // main text

  // Status colors (for charts/legend)
  static const Color success = Color(0xFF44B78B);
  static const Color warning = Color(0xFFF4A340);
  static const Color danger  = Color(0xFFCF5B4E);

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,

    // Color scheme
    colorScheme: ColorScheme.fromSeed(
      seedColor: _primary,
      brightness: Brightness.light,
      primary: _primary,
      secondary: const Color(0xFF6B7CFF),
      surface: _cardSurface,
      background: _surfaceTint,
      onBackground: _textMain,
    ),
    scaffoldBackgroundColor: _surfaceTint,

    // ======== CARD STYLE (CardThemeData in Flutter 3.22+) ========
    cardTheme: CardThemeData(
      color: _cardSurface,
      elevation: 1.5,
      // shadowColor isn't always exposed; elevation already gives soft shadow
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
    ),

    // ======== DIALOG STYLE (DialogThemeData) ========
    dialogTheme: DialogThemeData(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),

    // ======== BOTTOM SHEET STYLE (BottomSheetThemeData) ========
    bottomSheetTheme: BottomSheetThemeData(
      backgroundColor: _cardSurface,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    ),

    // ======== APP BAR ========
    appBarTheme: const AppBarTheme(
      backgroundColor: _surfaceTint,
      foregroundColor: _textMain,
      elevation: 0,
      scrolledUnderElevation: 0,
      centerTitle: false,
      titleTextStyle: TextStyle(
        fontSize: 20, fontWeight: FontWeight.w700, color: _textMain),
      toolbarTextStyle: TextStyle(color: _textMain),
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
        side: BorderSide(color: _primary.withOpacity(.28)),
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

    // ======== INPUTS ========
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.withOpacity(.3)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: Colors.grey.withOpacity(.35)),
      ),
      focusedBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(12)),
        borderSide: BorderSide(color: _primary, width: 1.6),
      ),
    ),

    // ======== LIST TILE / SIDEBAR ========
    listTileTheme: ListTileThemeData(
      iconColor: _textMain.withOpacity(.75),
      textColor: _textMain,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      selectedColor: _primary,
      selectedTileColor: Colors.white,
    ),

    // ======== NAVIGATION RAIL ========
    navigationRailTheme: NavigationRailThemeData(
      backgroundColor: const Color(0xFFF5F6FB),
      selectedIconTheme: const IconThemeData(color: _primary),
      selectedLabelTextStyle: const TextStyle(
        color: _primary, fontWeight: FontWeight.w700),
      unselectedIconTheme: IconThemeData(
        color: _textMain.withOpacity(.55)),
      unselectedLabelTextStyle: TextStyle(
        color: _textMain.withOpacity(.55)),
      indicatorColor: Colors.white,
    ),

    // ======== DIVIDERS ========
    dividerTheme: DividerThemeData(
      color: Colors.black.withOpacity(.06),
      thickness: 1,
      space: 24,
    ),

    // ======== TEXT STYLES ========
    textTheme: const TextTheme(
      headlineSmall: TextStyle(
        fontSize: 20, fontWeight: FontWeight.w700, color: _textMain),
      titleLarge: TextStyle(
        fontSize: 18, fontWeight: FontWeight.w700, color: _textMain),
      titleMedium: TextStyle(
        fontSize: 16, fontWeight: FontWeight.w600, color: _textMain),
      bodyLarge: TextStyle(
        fontSize: 14, fontWeight: FontWeight.w500, color: _textMain),
      bodyMedium: TextStyle(
        fontSize: 13.5, color: _textMain),
      labelLarge: TextStyle(
        fontSize: 13, fontWeight: FontWeight.w600, color: Colors.white),
    ),

    // ======== CHIPS / TAGS ========
    chipTheme: ChipThemeData(
      labelStyle: const TextStyle(fontWeight: FontWeight.w600),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      backgroundColor: Colors.white,
      selectedColor: _primary.withOpacity(.1),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      side: BorderSide(color: Colors.black.withOpacity(.08)),
    ),
  );
}
